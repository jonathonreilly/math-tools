import Std

/- r and d are square roots of the total excited mass relative to
   the top at times s and 2s. The last crossing has r ≥ 81/256 ≥ d.
   The squared-sum inequality supplies d ≤ r². -/
open Std Lean.Grind
namespace Affinity
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem tangent (r d : R) (hr : 81 ≤ 256 * r) (hd : 256 * d ≤ 81)
    (hs : d ≤ r * r) :
    73 * (1 + r*d) < 350 * (r - d) := by
  by_cases h : 144 ≤ 256 * r
  · have := OrderedRing.mul_nonneg (show 0 ≤ 81 - 256*d by grind)
      (show 0 ≤ 350 + 73*r by grind)
    grind
  · have hm := OrderedRing.mul_nonneg (show 0 ≤ 256*r-81 by grind)
      (show 0 ≤ 144-256*r by grind)
    have hpos := OrderedRing.mul_nonneg hm
      (show 0 ≤ 89600+73*(256*r+225) by grind)
    have hx := OrderedRing.mul_nonneg (show 0 ≤ r*r-d by grind)
      (show 0 ≤ 350 + 73*r by grind)
    grind

theorem crossing (r d : R) (hr : 81 ≤ 256 * r) (hd : 256 * d ≤ 81)
    (hd0 : 0 ≤ d) (hs : d ≤ r * r) :
    24 * ((1+r*d)*(1+r*d)) < 23 * ((1+r*r)*(1+d*d)) := by
  have ht := tangent r d hr hd hs
  have hprod := OrderedRing.mul_nonneg (show 0 ≤ r by grind) hd0
  have hp : 0 < 1+r*d := by grind
  have hsq := OrderedRing.mul_pos hp hp
  have hdiff := OrderedRing.mul_nonneg
    (show 0 ≤ 350*(r-d)-73*(1+r*d) by grind)
    (show 0 ≤ 350*(r-d)+73*(1+r*d) by grind)
  grind

theorem descend (r : Nat → R) (h0 : ∀ i, 0 ≤ r i)
    (hs : ∀ i, r (i+1) ≤ r i * r i)
    (n : Nat) (endpt : 256 * r n < 81)
    (test : ∀ i, i < n → 23*((1+r i*r i)*(1+r (i+1)*r (i+1))) ≤
      24*((1+r i*r (i+1))*(1+r i*r (i+1)))) :
    256 * r 0 < 81 := by
  induction n with
  | zero => exact endpt
  | succ n ih =>
    apply ih _ (fun i hi => test i (by omega))
    by_cases he : 81 ≤ 256 * r n
    · have hx := crossing _ _ he (Preorder.le_of_lt endpt) (h0 (n+1)) (hs n)
      have ht := test n (by omega)
      grind
    · grind

theorem small (r : R) (hr : 0 ≤ r) (hc : 256*r < 81) :
    8*(r*r) < 1 := by
  have := OrderedRing.mul_nonneg hr (show 0 ≤ 81-256*r by grind)
  grind

#print axioms tangent
#print axioms crossing
#print axioms descend
#print axioms small
end Affinity
