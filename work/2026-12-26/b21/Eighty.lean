import Init

/- Revised charge bound, conditional on the normalized inequalities.
   These are ordered-ring implications. No analytic input is axiomatized. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Eighty
-- Small-charge split, thresholds, radius and IMS errors.
theorem scales :
    5193*37^2 + 94807 < 80*94807 ∧
    5*5193*2 + 34*94807 < 80*5*94807 ∧
    34 < 5*8 ∧ 2^7 > 64 ∧
    3^3 < 37 ∧ 180^3 ≤ 37^4*3^2 ∧ 500 ≤ 3^14 ∧
    20 ≤ 4*9*3^9 ∧ 2*21 ≤ 3^8 := by decide +kernel

-- u/r in (1.01,1.11) along the long axis. Each edge direction
-- has two coordinates of magnitude > .30 r, by the second inequality.
theorem boxes :
    111^2 + 2*30^2 < 120^2 ∧ 2*30^2 < (101-30)^2 ∧
    18*36*59^3 ≥ 500^3 ∧ (59+1)*25 = 3*500 ∧
    15*(10*3)^2 ≤ 22*25^2 := by decide +kernel

-- Near: 10a K and the two estimates of the kinetic error.
-- Near and far: square the localization field bounds.
-- Far: the constant term of the recurrence at radius (3/10)x^-5.
theorem costs :
    80*5*9 = 180*20 ∧ 14400 ≤ 130*3*37 ∧ 3600 ≤ 3^13 ∧
    14^2*8*5*9 ≤ 60^2*20 ∧ 14^2*8 ≤ 40^2 ∧
    14^2*8*9 ≤ 27^2*20 ∧
    2*(16*3^3*3^25 + 50000*3*100) ≤ 10^3*3^25 ∧
    4*9^2*100 = 3*27*20^2 := by decide +kernel

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

theorem near (y v : R)
    (h : (3*v^2 ≤ 3*210 + 5*y ∧ 2*y ≤ 2*v+81) ∨
         (3*v^2 ≤ 3*181 + 5*y ∧ 2*y ≤ 2*v+121)) :
    y ≤ 80 := by
  have sq : 0 ≤ (v-19)^2 := sq_nonneg
  grind

-- X = w u^3 / x^62, Y = D(u) u / x^31. If X >= 20, Y^2 must
-- exceed (151/50) X. Tangency of Y^2 at 39/5 suffices.
theorem force (a b : R) (h : 20 ≤ a)
    (cost : 222*a ≤ 111+264*b+37*b^2) :
    151*a < 50*b^2 := by
  have sq : 0 ≤ (5*b-39)^2 := sq_nonneg
  grind

theorem tower (X Y : Nat → R)
    (cost : ∀ j, 222*X j ≤ 111+264*Y j+37*(Y j)^2)
    (step : ∀ j, 1000^3*X (j+1) = 999^3*X j+999^2*(Y j)^2)
    (cap : ∃ j, (Y j)^2 ≤ 60) :
    X 0 < 20 := by
  apply Classical.byContradiction
  intro bad
  have carry : ∀ j, 20 ≤ X j := by
    intro j
    induction j with
    | zero => grind
    | succ j ih =>
      have f := force (X j) (Y j) ih (cost j)
      have s := step j
      grind
  obtain ⟨j,hj⟩ := cap
  have g := carry j
  have f := force (X j) (Y j) g (cost j)
  grind

theorem far (y d : R) (X Y : Nat → R)
    (cost : ∀ j, 222*X j ≤ 111+264*Y j+37*(Y j)^2)
    (step : ∀ j, 1000^3*X (j+1) = 999^3*X j+999^2*(Y j)^2)
    (cap : ∃ j, (Y j)^2 ≤ 60)
    (start : 3*d^2 = 100*X 0) (ext : 2*y ≤ 4*d+55) :
    y ≤ 80 := by
  have t := tower X Y cost step cap
  have sq : 0 ≤ (d-26)^2 := sq_nonneg
  grind
#print axioms scales
#print axioms boxes
#print axioms costs
#print axioms near
#print axioms force
#print axioms tower
#print axioms far
end Eighty
