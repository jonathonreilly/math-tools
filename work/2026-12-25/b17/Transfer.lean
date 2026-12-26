import Std

/- Finite checks. No continuum, entropy or gauge theory conclusions are assumed. -/
namespace Transfer

/-- Scaled values of |f| in a list. Multiplicities allow rational weights. -/
def overlap (m : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => m * (x - m) + overlap m xs

def budget (m : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (2*x - m) * x + budget m xs

def squares : List Nat → Nat
  | [] => 0
  | x :: xs => x * x + squares xs

theorem point (x m : Nat) :
    m * (x - m) + (2*x - 2*m) * x ≤ (2*x - m) * x := by
  by_cases h : m < x
  · refine Nat.le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left m (Nat.sub_le x m)) _) ?_
    rw [← Nat.add_mul]
    apply Nat.mul_le_mul_right
    omega
  · rw [Nat.sub_eq_zero_of_le (by omega : x ≤ m), Nat.mul_zero, Nat.zero_add]
    apply Nat.mul_le_mul_right
    omega

theorem step (m : Nat) (xs : List Nat) :
    overlap m xs + budget (2*m) xs ≤ budget m xs := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    simp only [overlap, budget]
    have h := point x m
    omega

theorem initial (m : Nat) (xs : List Nat) : budget m xs ≤ 2*squares xs := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    simp only [budget, squares, Nat.mul_add]
    apply Nat.add_le_add _ ih
    rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul_right x (Nat.sub_le _ _)

theorem consume (xs : List Nat) (n cost k m : Nat)
    (h : ∀ i < k, cost ≤ n * overlap (m * 2^i) xs) :
    k * cost ≤ n * budget m xs := by
  induction k generalizing m with
  | zero => simp
  | succ k ih =>
    have first := h 0 (by omega)
    simp only [Nat.pow_zero, Nat.mul_one] at first
    have rest := ih (2*m) (by
      intro i hi
      have h' := h (i+1) (by omega)
      rw [Nat.pow_succ', ← Nat.mul_assoc, Nat.mul_comm m 2] at h'
      exact h')
    rw [Nat.succ_mul, Nat.add_comm]
    exact Nat.le_trans (Nat.add_le_add first rest)
      (by rw [← Nat.mul_add]; exact Nat.mul_le_mul_left n (step m xs))

/-- At least one of any k consecutive dyadic clips has small overlap. -/
theorem goodClip (xs : List Nat) (m k : Nat) (hk : 0 < k) :
    ∃ i < k, k * overlap (m * 2^i) xs ≤ 2*squares xs := by
  apply Classical.byContradiction
  intro h
  have hbad : ∀ i < k, 2*squares xs + 1 ≤ k * overlap (m * 2^i) xs := by
    intro i hi
    exact Nat.lt_of_not_ge (fun hle => h ⟨i, hi, hle⟩)
  have large := Nat.le_trans (consume xs k _ k m hbad)
    (Nat.mul_le_mul_left k (initial m xs))
  rw [Nat.mul_add, Nat.mul_one] at large
  omega

/-- For signed scaled values, the two increments always have the same sign. -/
def clip (m x : Int) := max (-m) (min x m)
theorem clipOrder (m x y : Int) (h : x ≤ y) :
    clip m x ≤ clip m y ∧ x - clip m x ≤ y - clip m y := by
  unfold clip
  omega

theorem edge (m x y : Int) :
    (clip m x - clip m y)^2 + ((x - clip m x) - (y - clip m y))^2 ≤ (x-y)^2 := by
  let a := clip m x - clip m y
  let b := (x - clip m x) - (y - clip m y)
  have hab : 0 ≤ a*b := by
    cases Int.le_total x y with
    | inl h =>
      have hs := clipOrder m x y h
      exact Int.mul_nonneg_of_nonpos_of_nonpos (by unfold a; omega) (by unfold b; omega)
    | inr h =>
      have hs := clipOrder m y x h
      exact Int.mul_nonneg (by unfold a; omega) (by unfold b; omega)
  change a^2 + b^2 ≤ (x-y)^2
  have hxy : x-y = a+b := by unfold a b; omega
  have sq (x : Int) : x^2 = x*x := by rw [Int.pow_succ, Int.pow_one]
  rw [hxy, sq, sq, sq, Int.add_mul,
      Int.mul_add, Int.mul_add, Int.mul_comm b a]
  omega

/-- Fixed fluxes of a cyclic permutation after the first centre projection. -/
abbrev Flux := Bool × Bool × Bool
def rot (v : Flux) : Flux := (v.2.1, v.2.2, v.1)
theorem survives (v : Flux) :
    (rot v = v ∧ v.1 = false) ↔ v = (false, false, false) := by
  rcases v with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> decide

/-- Scaled trace identity. v is the unit, a the invariant mass, b the rest.
    z is twice the real twisted trace and d is the squared difference norm. -/
theorem correction (v a b z d : Int) (hz : z = 2*a-b) (hd : d = 3*b) :
    2*(a+b-v) = z-2*v+d ∧
    (4*(z-2*v) ≤ v → 4*d ≤ 3*v → 2*(a+b-v) ≤ v) := by
  omega

/-- For a four-state example in units of one quarter. -/
theorem cancellation : (2*(5:Int) - 2 = 2*4) ∧ (2*(5+2-4 : Int) > 4) := by decide

end Transfer

namespace ThreeProbes
def marked (x y z : Int) : Prop :=
  0 < x ∧ 0 < y ∧ 0 < z ∧
    ((x = y ∧ y = z) ∨ y + z < x ∨ x + z < y ∨ x + y < z)

/-- Dominance step from arXiv 2612.41401, section 3.2. -/
theorem force (a b c : Int) (h : marked a b c) (hne : ¬(a = b ∧ b = c))
    (hr : marked (2*a-b) (2*b-c) (3*c+b-a))
    (hs : marked (2*a-c) (3*b+c-a) (a+2*c-2*b)) :
    b+c < a ∧ (2*b-c)+(3*c+b-a) < 2*a-b ∧ (3*b+c-a)+(a+2*c-2*b) < 2*a-c := by
  unfold marked at *
  have ha : b+c < a := by
    obtain ⟨_,_,_,hx⟩ := h
    have hh := hs.2.2.1
    have hi := hs.1
    have hj := hr.2.1
    omega
  have h1 : (2*b-c)+(3*c+b-a) < 2*a-b := by
    have hb := h.2.1
    have hc := hs.2.2.1
    rcases hr.2.2.2 with ht|ht|ht|ht <;> omega
  refine ⟨ha,h1,?_⟩
  have hb := h.2.1
  have hc := h.2.2.1
  have hd := hr.2.1
  rcases hs.2.2.2 with ht|ht|ht|ht <;> omega
end ThreeProbes

#print axioms Transfer.goodClip
#print axioms Transfer.edge
#print axioms Transfer.survives
#print axioms Transfer.correction
#print axioms Transfer.cancellation
#print axioms ThreeProbes.force
