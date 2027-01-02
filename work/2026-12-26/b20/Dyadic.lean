import Std
open Std Lean.Grind

namespace PurityDrop
variable {R : Type} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- Unnormalized power sums. Each added eigenvalue contributes one row
-- of new unordered pairs, and the difference is an explicit positive sum.
def powerSum (k : Nat) (xs : List R) : R :=
  xs.foldr (fun x z => x^k + z) 0

theorem pairs (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ powerSum 1 xs ∧ powerSum 2 xs ≤ (powerSum 1 xs)^2 ∧
    2*((powerSum 2 xs)^2-powerSum 4 xs) ≤
      ((powerSum 1 xs)^2-powerSum 2 xs)^2 := by
  induction xs with
  | nil => simp [powerSum]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    obtain ⟨hs,he,hd⟩ := ih (fun y hy => h y (by simp [hy]))
    have hp := OrderedRing.mul_nonneg hx hs
    have hc := OrderedRing.mul_nonneg
      (show 0 ≤ x*powerSum 1 xs+x^2 by
        have := OrderedRing.sq_nonneg (a:=x)
        grind)
      (show 0 ≤ (powerSum 1 xs)^2-powerSum 2 xs by grind)
    unfold powerSum at *
    simp only [List.foldr_cons]
    grind

-- y is the current impurity, z its successor, c the target, u an
-- upper bound for the successor at c. This proves the sharp step.
theorem barrier (y z c u : R) (hy : 0 ≤ y) (hc : 0 ≤ c) (hu : 0 ≤ u)
    (hsmall : 100*c ≤ 1)
    (hpair : 2*z*(1-y)^2 ≤ y^2)
    (hsharp : c^2 ≤ 2*u*(1-c)^2)
    (hdrop : y-z ≤ c-u) (hlate : z ≤ c) : y ≤ c := by
  apply Classical.byContradiction
  intro hn
  have hyc : 0 < y-c := by grind
  have hy2 := OrderedRing.sq_nonneg (a:=y)
  have hs : 1 ≤ 2*(1-y)^2 := by grind
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ z-u-(y-c) by grind)
    (show 0 ≤ 2*(1-y)^2 by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ y-c by grind)
    (show 0 ≤ 2*(1-y)^2-1 by grind)
  have h3 := OrderedRing.mul_nonneg hu (show 0 ≤ y+c by grind)
  have h4 := OrderedRing.mul_pos hyc (show 0 < 1-(y+c+2*u*(2-y-c)) by grind)
  grind

-- Apply the step downwards from any certified late scale.
theorem backwards (a : Nat → R) (c u : R) (hc : 0 ≤ c) (hu : 0 ≤ u)
    (hsmall : 100*c ≤ 1) (hsharp : c^2 ≤ 2*u*(1-c)^2)
    (hpos : ∀ k, 0 ≤ a k)
    (hp : ∀ k, 2*a (k+1)*(1-a k)^2 ≤ (a k)^2)
    (hd : ∀ k, a k-a (k+1) ≤ c-u)
    (n : Nat) (hn : a n ≤ c) : a 0 ≤ c := by
  induction n with
  | zero => exact hn
  | succ k ih =>
    exact ih (barrier _ _ _ _ (hpos k) hc hu hsmall (hp k) hsharp (hd k) hn)

-- An easy rational certificate. Logarithmic conversion is by hand.
theorem rationalStep (y z : R) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (hp : 2*z*(1-y)^2 ≤ y^2) (hd : 104*(y-z) ≤ 1)
    (hl : 101*z ≤ 1) : 101*y ≤ 1 := by
  have hc : 50*y ≤ 1 := by grind
  have h1 : 3 ≤ 4*(1-y)^2 := by
    have := OrderedRing.sq_nonneg (a:=y)
    grind
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left h1 hz
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hc hy
  grind

#print axioms pairs
#print axioms barrier
#print axioms backwards
#print axioms rationalStep
end PurityDrop
