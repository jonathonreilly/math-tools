import Std

/- Scalar steps for compressed-trace. Analytic hypotheses enter explicitly. -/
open Lean.Grind Std
namespace Contact
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

theorem squared (x : R) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · have hh := OrderedRing.mul_nonneg h h
    grind
  · have hh := OrderedRing.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -x by grind)
    grind

-- z = squared norm in a retained sign set, y = integral of the diagonal there.
theorem signMass (x z y : R) (hx : 7 ≤ 8*x) (hz : 1 ≤ 3*z)
    (dom : x^2*z ≤ y) : 1 ≤ 4*y := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 8*x-7 by grind)
    (show 0 ≤ 8*x+7 by grind)
  have h' := OrderedRing.mul_le_mul_of_nonneg_left hz
    (show 0 ≤ x^2 by grind)
  grind

-- p,q = masses of sign supports. w = product of the two thresholds.
theorem thresholdProduct (p q w : R) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hw : 0 ≤ w) (budget : p+q ≤ 1) (eq : 9*w^2*p*q = 4) :
    4 ≤ 3*w := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 1-p-q by grind)
    (show 0 ≤ 1+p+q by grind)
  have sq := squared (p-q)
  have h' := OrderedRing.mul_le_mul_of_nonneg_left
    (show 4*p*q ≤ 1 by grind) (squared w)
  apply Classical.byContradiction
  intro hn
  have bad := OrderedRing.mul_pos (show 0 < 4-3*w by grind)
    (show 0 < 4+3*w by grind)
  grind

-- a,d are the two Rayleigh quotients. c is the cross term.
theorem nodeGap (a d c x u v : R) (hu : 0 < u) (hv : 0 < v) (hc : 0 ≤ c)
    (hf : (a-x)*u = c*v) (hg : (d-x)*v = c*u) (top : a+d+2*c ≤ 2) :
    x+2*c ≤ 1 := by
  have one := congrArg (fun t => t*v) hf
  have two := congrArg (fun t => t*u) hg
  have sq := OrderedRing.mul_nonneg hc (squared (u-v))
  have uv := OrderedRing.mul_pos hu hv
  have b := OrderedRing.mul_le_mul_of_nonneg_right top (show 0 ≤ u*v by grind)
  apply Classical.byContradiction
  intro hn
  have bad := OrderedRing.mul_pos (show 0 < x+2*c-1 by grind) uv
  grind

theorem contactCost (R0 c x h : R) (hr : 0 ≤ R0) (hg : x+2*c ≤ 1)
    (contact : 4*h ≤ 3*R0*c) : 8*h ≤ 3*R0*(1-x) := by
  have hh := OrderedRing.mul_le_mul_of_nonneg_left hg hr
  grind

-- B=2, h=1/128, R0=3/2 and p=0. Even the old q misses this calibration.
theorem newR : 3000*143^1200 ≤ 144^1200 := by decide +kernel
theorem oldQ : 2048^1200 < 3000*2047^1200 := by decide +kernel
theorem newPacking : 3000*62^501 ≤ 63^501 := by decide +kernel
theorem newPackingPrevious : 63^500 < 3000*62^500 := by decide +kernel

#print axioms squared
#print axioms signMass
#print axioms thresholdProduct
#print axioms nodeGap
#print axioms contactCost
#print axioms newR
#print axioms oldQ
#print axioms newPacking
#print axioms newPackingPrevious
end Contact
