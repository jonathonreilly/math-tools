import Std

/- A finite record z has masses a and b on the two sides.  w is a lower
   approximation to sqrt(a*b).  u/d, v/d are conditional witness fractions.
   The integer form allows common denominators and arbitrary rational scales. -/
namespace SheetAffinity
structure Row (d : Nat) where
  a : Nat
  b : Nat
  w : Nat
  u : Nat
  v : Nat
  hw : w*w ≤ a*b
  hu : u ≤ d
  hv : v ≤ d

variable {d : Nat}

def left (r : Row d) := r.a*r.u*d
def right (r : Row d) := r.b*r.v*d
def liftMass (r : Row d) := r.w*r.u*r.v

theorem square (r : Row d) : liftMass r * liftMass r ≤ left r * right r := by
  unfold liftMass left right
  calc
    _ = (r.w*r.w)*(r.u*r.v)*(r.u*r.v) := by ac_rfl
    _ ≤ (r.a*r.b)*(d*d)*(r.u*r.v) :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul r.hw (Nat.mul_le_mul r.hu r.hv))
    _ = _ := by ac_rfl

theorem two_sides (x y z : Nat) (h : z*z ≤ x*y) : 2*z ≤ x+y := by
  have nonneg : 2*x*y ≤ x*x+y*y := by
    rcases Nat.le_total x y with hxy | hyx
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hxy
      grind
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hyx
      grind
  by_cases bad : x+y < 2*z
  · have lt := Nat.mul_self_lt_mul_self bad
    grind
  · omega

def total (f : Row d → Nat) (xs : List (Row d)) := (xs.map f).sum

theorem scaled (x y : Nat) (rs : List (Row d)) :
    2*(x*y)*total liftMass rs ≤ x*x*total left rs + y*y*total right rs := by
  induction rs with
  | nil => simp [total]
  | cons r rs ih =>
    have hx : x*y*liftMass r * (x*y*liftMass r) ≤ x*x*left r * (y*y*right r) := by
      calc
        _ = (x*x*(y*y))*(liftMass r * liftMass r) := by ac_rfl
        _ ≤ (x*x*(y*y))*(left r * right r) := Nat.mul_le_mul_left _ (square r)
        _ = _ := by ac_rfl
    have step := two_sides _ _ _ hx
    simp only [total, List.map_cons, List.sum_cons, Nat.mul_add] at ih ⊢
    rw [← Nat.mul_assoc] at step
    omega

theorem splitBound (l r common : Nat) (rs : List (Row d))
    (hl : 2^(50*l) * total left rs ≤ common)
    (hr : 2^(50*r) * total right rs ≤ common) :
    2^(25*(l+r)) * total liftMass rs ≤ common := by
  have h := scaled (2^(25*l)) (2^(25*r)) rs
  rw [← Nat.pow_add, ← Nat.pow_add, ← Nat.pow_add,
      show 25*l+25*r = 25*(l+r) by omega, show 25*l+25*l = 50*l by omega,
      show 25*r+25*r = 50*r by omega, Nat.mul_assoc] at h
  omega

theorem n_le_two (n : Nat) : n ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    have hp : 0 < 2^n := Nat.pow_pos (by decide)
    omega

theorem allSheets (n h m : Nat) (hm : n*h ≤ 4*m) :
    4^(n*h) * ((n*8^n)^h * 2^m) ≤ 2^(25*m) := by
  calc
    _ ≤ 4^(n*h) * ((2^n*8^n)^h * 2^m) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _
        (Nat.pow_le_pow_left (Nat.mul_le_mul_right _ (n_le_two n)) h))
    _ = 2^(2*(n*h)+(4*(n*h)+m)) := by
      rw [← Nat.mul_pow, ← Nat.pow_mul (2*8) n h, Nat.pow_add, Nat.pow_add,
          Nat.pow_mul 2 2 (n*h), Nat.pow_mul 2 4 (n*h)]
    _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)

#print axioms square
#print axioms scaled
#print axioms splitBound
#print axioms allSheets
end SheetAffinity
