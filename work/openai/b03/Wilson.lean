import Init

/- Algebra in the opposite-slice test. Analytic inequalities are explicit
   hypotheses. The tail lemma works on every finite partial spectrum. -/
namespace Slab
open Lean.Grind Std
variable {R : Type} [CommRing R]

theorem telescope (a b c d e : R) :
    16*a - e = 8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) := by
  grind

theorem swapSquare (a b c d : R) :
    (a*d-b*c)^2 = a^2*d^2 + b^2*c^2 - 2*a*b*c*d := by
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Loss on one rectangle. p = -log (1-l), so p*(1-l) ≤ l.
theorem direct (p l : R) (hp : 0 ≤ p) (hs : p*(1-l) ≤ l)
    (h : 1501*l ≤ 1) : 1500*p ≤ 1 := by
  have hm := OrderedRing.mul_le_mul_of_nonneg_left h hp
  grind

theorem firstWeight (a q : R) (h₁ : q ≤ a)
    (h₂ : q ≤ a*a + (1-a)*(1-a)) (pass : 5 ≤ 9*q) : 2 ≤ 3*a := by
  by_cases h : 2 ≤ 3*a
  · exact h
  · have pos := OrderedRing.mul_pos (show 0 < 3*a-1 by grind)
        (show 0 < 2-3*a by grind)
    grind

theorem odds (a y : R) (ha : 2 ≤ 3*a) (hy : y*a ≤ 1-a) : 2*y ≤ 1 := by
  by_cases h : 2*y ≤ 1
  · exact h
  · have pos := OrderedRing.mul_pos (show 0 < 2*y-1 by grind)
        (show 0 < a by grind)
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
def moment (n : Nat) : List R → R
  | [] => 0
  | x :: xs => x ^ n + moment n xs

theorem nonnegPower {x : R} (h : 0 ≤ x) (k : Nat) : 0 ≤ x ^ k := by
  induction k with
  | zero => rw [Semiring.pow_zero]; grind
  | succ k ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih h

theorem nonnegMoment (xs : List R) (pos : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ moment 1 xs := by
  induction xs with
  | nil => simp [moment]
  | cons x xs ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at pos
    have ht := ih pos.2
    have hx := pos.1
    rw [moment, Semiring.pow_one]
    grind

-- Normalize each excited weight by the largest weight.
theorem step (xs : List R) (pos : ∀ x ∈ xs, 0 ≤ x)
    (small : 2 * moment 1 xs ≤ 1) (k : Nat) :
    2 * moment (k+1) xs ≤ moment k xs := by
  induction xs with
  | nil => simp [moment]; grind
  | cons x xs ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at pos
    rw [moment, Semiring.pow_one] at small
    have hx := pos.1
    have ht := nonnegMoment xs pos.2
    have hr := ih pos.2 (by grind)
    have hm := OrderedRing.mul_le_mul_of_nonneg_left
      (show 2*x ≤ 1 by grind) (nonnegPower hx k)
    rw [moment, moment, Semiring.pow_succ]
    grind

theorem amplify (xs : List R) (pos : ∀ x ∈ xs, 0 ≤ x)
    (small : 2 * moment 1 xs ≤ 1) (k : Nat) :
    (2:R) ^ (k+1) * moment (k+1) xs ≤ 1 := by
  induction k with
  | zero => rw [Semiring.pow_one]; exact small
  | succ k ih =>
    rw [Semiring.pow_succ (2:R) (k+1), Semiring.mul_assoc]
    exact le_trans (OrderedRing.mul_le_mul_of_nonneg_left
      (step xs pos small (k+1)) (nonnegPower (by grind) (k+1))) ih

theorem twelve (xs : List R) (pos : ∀ x ∈ xs, 0 ≤ x)
    (small : 2 * moment 1 xs ≤ 1) : 4096 * moment 12 xs ≤ 1 := by
  have h := amplify xs pos small 11
  have id : (2:R) ^ (11+1) = 4096 := by grind
  rw [id] at h
  exact h

theorem pressure (p y : R) (logBound : p ≤ 2*y)
    (tail : 4096*y ≤ 1) : 1500*p ≤ 1 := by
  grind

theorem box (a b c d e : R)
    (h₁ : 1500*(2*a-b) ≤ 1) (h₂ : 1500*(2*b-c) ≤ 1)
    (h₃ : 1500*(2*c-d) ≤ 1) (h₄ : 1500*(2*d-e) ≤ 1) :
    100*(16*a-e) ≤ 1 := by
  grind

#print axioms telescope
#print axioms swapSquare
#print axioms direct
#print axioms firstWeight
#print axioms odds
#print axioms twelve
#print axioms pressure
#print axioms box
end Slab
