import Std

open Std Lean.Grind
namespace Amplitude

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- The coarse-cell cost is (1-b)²/2. All factors of two are cleared.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem cellIdentity (s a b : R) (h : s*s = 2) :
    (2+s)*((1-b)^2+2*(b^2-a^2)) - 2*((1-b)^2+2*(b-a)) =
      s*((1-b)-s*(b-a))^2 + 4*(1+s)*a*(b-a) := by
  grind

theorem cellBound (s a b : R) (hs : 0 ≤ s) (h : s*s = 2) (ha : 0 ≤ a) (hb : a ≤ b) :
    2*((1-b)^2+2*(b-a)) ≤ (2+s)*((1-b)^2+2*(b^2-a^2)) := by
  have h1 := OrderedRing.mul_nonneg hs (OrderedRing.sq_nonneg (a := (1-b)-s*(b-a)))
  have hd : 0 ≤ b-a := by grind
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ 4*(1+s) by grind) (OrderedRing.mul_nonneg ha hd)
  have hi := cellIdentity s a b h
  grind

theorem coefficient (s : R) (_hs : 0 ≤ s) (h : s*s = 2) :
    1501*(4+2*s) ≤ 10250 := by
  apply Classical.byContradiction
  intro bad
  have hp : 0 < 3002*s - 4246 := by grind
  have hq : 0 < 3002*s + 4246 := by grind
  have := OrderedRing.mul_pos hp hq
  grind

theorem budget (s size loss : R) (hs : 0 ≤ s) (h : s*s = 2) (hn : 0 ≤ size)
    (ht : 10250*size ≤ 1) (hl : loss ≤ (4+2*s)*size) : 1500*loss ≤ 1-loss := by
  have hx := OrderedRing.mul_nonneg (show 0 ≤ 10250-1501*(4+2*s) by
    have hh := coefficient s hs h
    grind) hn
  grind

-- Equality of the limiting numerator and coefficient times the limiting denominator.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem sharpLimit (s : R) (h : s*s = 2) :
    4*(1+(s-1)^2) = (4+2*s)*((2-s)^2+2*(s-1)^2) := by
  grind

-- A variance derivative bound in two nonnegative costs.
-- x = 1-b and d = b-a. This is the equality before Cauchy-Schwarz.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem residual (a b : R) :
    b-a = (b^2-a^2) - a*(b-a) + (1-b)*(b-a) := by grind

theorem lossOfAffinity (h r : R) (hr : (1-h)^4 ≤ r) : 1-r ≤ 4*h := by
  have h1 := OrderedRing.sq_nonneg (a := h*(h-2))
  have h2 := OrderedRing.sq_nonneg (a := h)
  have h3 : (1-h)^4 - (1-4*h) = (h*(h-2))^2 + 2*h^2 := by grind
  grind

-- One oscillator with exp(2π)<1200 fails both the axis and refined budgets.
theorem photonArithmetic :
    13 * 8 < 15 * 7 ∧ 87 * 4 < 11 * 32 ∧ 11^7 < 1200 * 4^7 ∧
    8 * 2 * 100 > 1201 ∧ 2 * 10250 > 7 * 1201 ∧ 2 * 1501 ≤ 4000 := by decide
-- Massive lattice control, at most six copies, t = twice the log loss.
theorem massiveArithmetic : 4001 * 2 * 3 * 7^3 * 6 < 2^28 := by decide
theorem massiveThreshold (t S : R) (hS : 0 ≤ S) (ha : S ≤ t*(1+S))
    (ht : 4001*t ≤ 1) : 4000*S ≤ 1 := by
  have hp := OrderedRing.mul_nonneg (show 0 ≤ 1-4001*t by grind) (show 0 ≤ 1+S by grind)
  grind

#print axioms residual
#print axioms lossOfAffinity
#print axioms photonArithmetic
#print axioms massiveArithmetic
#print axioms massiveThreshold
#print axioms cellIdentity
#print axioms cellBound
#print axioms coefficient
#print axioms budget
#print axioms sharpLimit
end Amplitude
