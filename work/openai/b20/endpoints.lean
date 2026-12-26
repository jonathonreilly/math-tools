import Std
namespace Endpoint
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- Finite version of the exceptional pairing estimate from manuscript 293.
-- The index can include both the sample and the convolution mode.
-- Absorb the exceptional indicator into x.  The full-law conditioning step
-- giving the bound on the x energy is a separate hypothesis.
def pair {ι : Type} (xs : List ι) (w x y : ι → R) :=
  (xs.map fun i => w i * x i * y i).sum

theorem young {ι : Type} (xs : List ι) (w x y : ι → R) (hw : ∀ i, 0 ≤ w i)
    (a : R) :
    2 * a * pair xs w x y ≤ pair xs w x x + a^2 * pair xs w y y := by
  unfold pair
  induction xs with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons i xs ih =>
    have h := OrderedRing.mul_nonneg (hw i) (OrderedRing.sq_nonneg (a := x i - a*y i))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem maskedPair {ι : Type} (xs : List ι) (w x y : ι → R) (hw : ∀ i, 0 ≤ w i)
    (d : R) (hd : 0 ≤ d) (hx : pair xs w x x ≤ d^2) (hy : pair xs w y y ≤ 1) :
    pair xs w x y ≤ d := by
  let p := pair xs w x y
  have a := young xs w x y hw p
  have b := OrderedRing.mul_le_mul_of_nonneg_left hy (OrderedRing.sq_nonneg (a := p))
  change p ≤ d
  apply Classical.byContradiction
  intro h
  have h₁ : 0 < p - d := by grind
  have h₂ : 0 < p + d := by grind
  have c := OrderedRing.mul_pos h₁ h₂
  grind

-- A probability vector with largest atom q and purity P satisfies both
-- upper bounds below.  L is the common-superlevel test for 1 - P.
theorem neutral (q P L : R) (htop : P ≤ q) (hrest : P ≤ q^2 + (1-q)^2)
    (hchan : 1 - P ≤ 2 * L) (h : 9 * L ≤ 2) : 2 ≤ 3 * q := by
  apply Classical.byContradiction
  intro hn
  have hp : 0 < 3*q-1 := by grind
  have hn' : 0 < 2-3*q := by grind
  have hp' := OrderedRing.mul_pos hp hn'
  grind

-- s is squared table norm, e is conditional affinity loss.
theorem certify (s e q : R) (hl : s * (1-e)^2 ≤ q)
    (hs : 8 ≤ 9*s) (he : 8*e ≤ 1) : 2 ≤ 3*q := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_right hs
    (OrderedRing.sq_nonneg (a := 1-e))
  have hn : 0 ≤ 1 - 8*e := by grind
  have hp : 0 ≤ 15 - 8*e := by grind
  have h₂ := OrderedRing.mul_nonneg hn hp
  grind

-- r is absolute sign correlation, d its complementary square root.
theorem reject (r d q : R) (hu : 2*q ≤ 1+d) (hd : d^2 + r^2 = 1)
    (hr : 8 < 9*r^2) : 3*q < 2 := by
  apply Classical.byContradiction
  intro hn
  have h₁ : 0 ≤ 3*d - 1 := by grind
  have h₂ : 0 ≤ 3*d + 1 := by grind
  have h₃ := OrderedRing.mul_nonneg h₁ h₂
  grind

#print axioms young
#print axioms maskedPair
#print axioms neutral
#print axioms certify
#print axioms reject
end Endpoint
