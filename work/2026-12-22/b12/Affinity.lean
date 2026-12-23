import Init
/- Finite nonnegative matrices. Clear all common denominators to use
   natural numbers. The upper bound uses only row/column norm ceilings,
   which need not be exact square roots. No measure-theory imports. -/
namespace Affinity

set_option maxHeartbeats 900000

def S {α : Type} (xs : List α) (f : α → Nat) : Nat :=
  xs.foldr (fun i r => f i + r) 0

variable {α β : Type}

theorem add (xs : List α) (f g : α → Nat) :
    S xs (fun i => f i + g i) = S xs f + S xs g := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    change f i + g i + S xs _ = f i + S xs f + (g i + S xs g)
    rw [ih]
    ac_rfl

theorem lm (xs : List α) (c : Nat) (f : α → Nat) :
    S xs (fun i => c * f i) = c * S xs f := by
  induction xs with
  | nil => simp [S]
  | cons i xs ih =>
    change c * f i + S xs _ = c * (f i + S xs f)
    rw [ih, Nat.left_distrib]

theorem rm (xs : List α) (c : Nat) (f : α → Nat) :
    S xs (fun i => f i * c) = S xs f * c := by
  simp only [Nat.mul_comm _ c, lm]

theorem mono (xs : List α) {f g : α → Nat} (h : ∀ i, f i ≤ g i) :
    S xs f ≤ S xs g := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons i xs ih => exact Nat.add_le_add (h i) ih

theorem swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    S xs (fun i => S ys (f i)) = S ys (fun j => S xs (fun i => f i j)) := by
  induction xs with
  | nil =>
    change 0 = S ys (fun _ => 0)
    induction ys with
    | nil => rfl
    | cons _ ys ih => exact ih.trans (Nat.zero_add _).symm
  | cons i xs ih =>
    change S ys (f i) + S xs _ = S ys (fun j => f i j + S xs (fun k => f k j))
    rw [ih, add]

theorem sq (xs : List α) (f : α → Nat) :
    (S xs f)^2 = S xs (fun i => S xs (fun j => f i * f j)) := by
  simp only [lm, rm, Nat.pow_two]

theorem am (a b : Nat) : a*b+b*a ≤ a^2+b^2 := by
  have le (x y : Nat) (h : x ≤ y) : x*y+y*x ≤ x^2+y^2 := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.pow_two, Nat.left_distrib, Nat.mul_comm]
    omega
  rcases Nat.le_total a b with h|h
  · exact le a b h
  · rw [Nat.add_comm, Nat.add_comm (a^2)]
    exact le b a h

theorem cs (xs : List α) (f g : α → Nat) :
    (S xs (fun i => f i * g i))^2 ≤ S xs (fun i => (f i)^2) * S xs (fun i => (g i)^2) := by
  have h (i j : α) :
      f i * g i * (f j * g j) + f i * g i * (f j * g j) ≤
      (f i)^2 * (g j)^2 + (g i)^2 * (f j)^2 := by
    have t := am (f i * g j) (g i * f j)
    simp only [Nat.mul_pow, Nat.mul_comm, Nat.mul_left_comm] at t ⊢
    exact t
  have hb := mono xs fun i => mono xs fun j => h i j
  simp only [add, lm, rm] at hb
  rw [Nat.pow_two]
  rw [Nat.mul_comm (S xs (fun i => (g i)^2))] at hb
  omega

def grid (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap fun i => ys.map fun j => (i,j)

theorem split (xs : List α) (ys : List β) (f : α × β → Nat) :
    S (grid xs ys) f = S xs (fun i => S ys (fun j => f (i,j))) := by
  have app (u v : List (α × β)) : S (u ++ v) f = S u f + S v f := by
    induction u with
    | nil => exact (Nat.zero_add _).symm
    | cons a u ih =>
      change f a + S (u ++ v) f = f a + S u f + S v f
      rw [ih, Nat.add_assoc]
  have row (i : α) : S (ys.map (fun j => (i,j))) f = S ys (fun j => f (i,j)) := by
    induction ys with
    | nil => rfl
    | cons _ _ ih => exact congrArg (fun t => f _ + t) ih
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    change S ((ys.map (fun j => (i,j))) ++ grid xs ys) f = S ys _ + S xs _
    rw [app, row, ih]

variable (xs ys : List Nat) (A : Nat → Nat → Nat)

def n2 (xs : List Nat) (u : Nat → Nat) := S xs fun i => (u i)^2
def G (i k : Nat) := S ys fun j => A i j * A k j
def P := S xs fun i => S xs fun k => (G ys A i k)^2
def B (u v : Nat → Nat) := S ys fun j => (S xs fun i => A i j * u i) * v j

theorem low (u v : Nat → Nat) :
    (B xs ys A u v)^4 ≤ P xs ys A * ((n2 xs u * n2 ys v)^2) := by
  let q := fun j => S xs fun i => A i j * u i
  have expand : n2 ys q = S xs (fun i => S xs (fun k => G ys A i k * (u i * u k))) := by
    unfold n2 q
    simp only [sq]
    rw [swap]
    apply congrArg (S xs)
    funext i
    rw [swap]
    apply congrArg (S xs)
    funext k
    unfold G
    rw [← rm]
    apply congrArg (S ys)
    funext j
    ac_rfl
  have h := cs (grid xs xs) (fun z => G ys A z.1 z.2) (fun z => u z.1 * u z.2)
  simp only [split, Nat.mul_pow] at h
  have hu : (n2 ys q)^2 ≤ P xs ys A * (n2 xs u)^2 := by
    rw [expand]
    unfold P n2
    rw [sq xs (fun i => (u i)^2)]
    exact h
  have hq : (B xs ys A u v)^2 ≤ n2 ys q * n2 ys v := cs ys q v
  calc
    _ = ((B xs ys A u v)^2)^2 := by rw [← Nat.pow_mul]
    _ ≤ (n2 ys q * n2 ys v)^2 := Nat.pow_le_pow_left hq 2
    _ = (n2 ys q)^2 * (n2 ys v)^2 := Nat.mul_pow _ _ _
    _ ≤ (P xs ys A * (n2 xs u)^2) * (n2 ys v)^2 := Nat.mul_le_mul_right _ hu
    _ = _ := by rw [Nat.mul_pow, Nat.mul_assoc]


/- Pass through a sum without introducing fourth roots. -/
theorem add4 {a b c d m : Nat} (ha : a^4 ≤ m*c^4) (hb : b^4 ≤ m*d^4) :
    (a+b)^4 ≤ m*(c+d)^4 := by
  have left {x y r t : Nat} (h : x^4 ≤ m*r^4) (hr : 0 < r) (hxy : y*r ≤ x*t) :
      (x+y)^4 ≤ m*(r+t)^4 := by
    have h1 : (x+y)*r ≤ x*(r+t) := by
      rw [Nat.right_distrib, Nat.left_distrib]
      exact Nat.add_le_add_left hxy _
    apply Nat.le_of_mul_le_mul_right (c := r^4) _ (Nat.pow_pos hr)
    calc
      _ = ((x+y)*r)^4 := (Nat.mul_pow _ _ _).symm
      _ ≤ (x*(r+t))^4 := Nat.pow_le_pow_left h1 4
      _ = x^4*(r+t)^4 := Nat.mul_pow _ _ _
      _ ≤ m*r^4*(r+t)^4 := Nat.mul_le_mul_right _ h
      _ = _ := by ac_rfl
  by_cases hc : c = 0
  · subst c
    have h : a^4 ≤ 0^4 := by simpa using ha
    have hz := (Nat.pow_le_pow_iff_left (by decide : 4 ≠ 0)).mp h
    have : a = 0 := by omega
    simpa [this] using hb
  by_cases hd : d = 0
  · subst d
    have h : b^4 ≤ 0^4 := by simpa using hb
    have hz := (Nat.pow_le_pow_iff_left (by decide : 4 ≠ 0)).mp h
    have : b = 0 := by omega
    simpa [this] using ha
  rcases Nat.le_total (b*c) (a*d) with h|h
  · exact left ha (Nat.pos_of_ne_zero hc) h
  · rw [Nat.add_comm a b, Nat.add_comm c d]
    exact left hb (Nat.pos_of_ne_zero hd) h

theorem sum4 (zs : List α) {m : Nat} {f g : α → Nat} (h : ∀ i, (f i)^4 ≤ m*(g i)^4) :
    (S zs f)^4 ≤ m*(S zs g)^4 := by
  induction zs with
  | nil => exact Nat.zero_le _
  | cons i _ ih => exact add4 (h i) ih

def C (i j : Nat) := B xs ys A (fun k => A k j) (fun l => A i l)

theorem trace : P xs ys A = S xs (fun i => S ys fun j => C xs ys A i j * A i j) := by
  have entry (i j : Nat) : C xs ys A i j = S xs (fun k => G ys A i k * A k j) := by
    unfold C B G
    simp only [← rm]
    rw [swap]
    apply congrArg (S xs)
    funext k
    apply congrArg (S ys)
    funext l
    ac_rfl
  unfold P
  apply congrArg (S xs)
  funext i
  simp only [entry, ← rm]
  rw [swap ys xs]
  apply congrArg (S xs)
  funext k
  rw [Nat.pow_two]
  conv =>
    lhs
    rhs
    unfold G
  rw [← lm]
  apply congrArg (S ys)
  funext j
  ac_rfl

theorem high (u v : Nat → Nat) (hr : ∀ i, n2 ys (A i) ≤ (u i)^2)
    (hc : ∀ j, n2 xs (fun k => A k j) ≤ (v j)^2) :
    (P xs ys A)^3 ≤ (B xs ys A u v)^4 := by
  have point (i j : Nat) : (C xs ys A i j * A i j)^4 ≤
      P xs ys A * (A i j * u i * v j)^4 := by
    have h : (C xs ys A i j)^4 ≤ P xs ys A * ((v j)^2 * (u i)^2)^2 :=
      Nat.le_trans (low xs ys A (fun k => A k j) (fun l => A i l))
        (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.mul_le_mul (hc j) (hr i)) 2))
    rw [Nat.mul_pow]
    apply Nat.le_trans (Nat.mul_le_mul_right _ h)
    apply Nat.le_of_eq
    simp only [Nat.mul_pow, ← Nat.pow_mul]
    ac_rfl
  have all := sum4 xs fun i => sum4 ys fun j => point i j
  rw [← trace xs ys A, swap xs ys (fun i j => A i j * u i * v j)] at all
  simp only [rm] at all
  by_cases h : P xs ys A = 0
  · simp [h]
  apply Nat.le_of_mul_le_mul_left (c := P xs ys A) _ (Nat.pos_of_ne_zero h)
  rw [Nat.mul_comm (P xs ys A) ((P xs ys A)^3), ← Nat.pow_succ]
  exact all

#print axioms low
#print axioms high
end Affinity
