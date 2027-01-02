import Init

namespace Surgery

-- A parent-first tree traversal. A new leaf is multiplied on the right
-- by an arbitrary function of the previous vertex variables.
structure Change (X Y : Type) where
  f : X → Y
  g : Y → X
  undo : ∀ x, g (f x) = x
  redo : ∀ y, f (g y) = y

def base : Change Unit Unit := ⟨id, id, fun _ => rfl, fun _ => rfl⟩

def leaf {X Y G : Type} (c : Change X Y) (prod : G → G → G) (inv : G → G)
    (cancel : ∀ z r, prod (prod z r) (inv r) = z)
    (restore : ∀ z r, prod (prod z (inv r)) r = z)
    (right : X → G) : Change (X × G) (Y × G) where
  f x := (c.f x.1, prod x.2 (right x.1))
  g y := (c.g y.1, prod y.2 (inv (right (c.g y.1))))
  undo := by
    rintro ⟨x, z⟩
    simp only [c.undo, cancel]
  redo := by
    rintro ⟨y, z⟩
    simp only [c.redo, restore]

-- Weighted Cauchy with natural-valued entries. Squared overlap components
-- have opposite exponential tilts on their two budgets after clearing units.
structure Term where
  s : Nat
  p : Nat
  q : Nat
  good : s*s ≤ p*q

theorem square (x y : Nat) : 4*(x*y) ≤ (x+y)*(x+y) := by
  rcases Nat.le_total x y with h | h
  · obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le h
    have e : (x+(x+z))*(x+(x+z)) = 4*(x*(x+z)) + z*z := by grind
    rw [e]
    omega
  · obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le h
    have e : (y+z+y)*(y+z+y) = 4*((y+z)*y) + z*z := by grind
    rw [e]
    omega

theorem combine (s p q t u v : Nat) (h : s*s ≤ p*q) (k : t*t ≤ u*v) :
    (s+t)*(s+t) ≤ (p+u)*(q+v) := by
  have cross : 2*(s*t) ≤ p*v+q*u := by
    apply Nat.mul_self_le_mul_self_iff.mp
    calc
      _ = 4*((s*s)*(t*t)) := by grind
      _ ≤ 4*((p*q)*(u*v)) := Nat.mul_le_mul_left 4 (Nat.mul_le_mul h k)
      _ = 4*((p*v)*(q*u)) := by grind
      _ ≤ _ := square _ _
  calc
    _ = s*s + t*t + 2*(s*t) := by grind
    _ ≤ p*q + u*v + (p*v + q*u) := Nat.add_le_add (Nat.add_le_add h k) cross
    _ = _ := by grind

theorem aggregate (l : List Term) :
    (l.map Term.s).sum * (l.map Term.s).sum ≤ (l.map Term.p).sum * (l.map Term.q).sum := by
  induction l with
  | nil => decide
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact combine _ _ _ _ _ _ a.good ih

-- A submass dominated by both laws meets the hypothesis for any reciprocal
-- weights represented as f/g and g/f. Scale all three columns by f*g.
def tilted (s p q f g : Nat) (hp : s ≤ p) (hq : s ≤ q) : Term where
  s := s*f*g
  p := p*f*f
  q := q*g*g
  good := by
    calc
      _ = (s*s)*((f*f)*(g*g)) := by grind
      _ ≤ (p*q)*((f*f)*(g*g)) := Nat.mul_le_mul_right _ (Nat.mul_le_mul hp hq)
      _ = _ := by grind

#print axioms leaf
#print axioms tilted
#print axioms aggregate
end Surgery
