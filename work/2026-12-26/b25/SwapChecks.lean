import Std
open Std Lean.Grind
namespace SwapChecks
variable {R : Type} [CommRing R]

theorem hellingerSquare (a b : R) :
    (a*a-b*b)^2 - (a-b)^2*(a*a+b*b) = 2*a*b*(a-b)^2 := by
  grind

theorem equalRows (x u y v : R) :
    (x*y)*(u*v) - (x*v)*(u*y) = 0 := by
  grind

theorem twoLevels (e : R) :
    (1+e*e)^2 - (1+e^4) = 2*e^2 := by
  grind

theorem invisible (e x y : R) (hx : x*x=1) (hy : y*y=1) :
    (1+e*x*y)^2 + (1-e*x*y)^2 = 2*(1+e*e) := by
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem projectionBound (d chi lost kept delta : R)
    (hh : d ≤ chi) (hp : chi = lost + kept) (hs : 2*kept ≤ delta) :
    2*d ≤ 2*lost + delta := by
  grind

theorem pairUnion (a b : R) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    1 - (1-a)*(1-b) ≤ a+b := by
  have h := OrderedRing.mul_nonneg ha hb
  grind

theorem costBudget (d0 d1 d2 d3 p : R)
    (hp : 1-p ≤ 8*d0+4*d1+2*d2+d3)
    (hc : 101*(8*d0+4*d1+2*d2+d3) ≤ 1) :
    100 ≤ 101*p := by
  grind

theorem veto : 100 * (2 * 10^2) > (101: Nat)^2 := by decide

#print axioms hellingerSquare
#print axioms equalRows
#print axioms twoLevels
#print axioms invisible
#print axioms projectionBound
#print axioms pairUnion
#print axioms costBudget
#print axioms veto
end SwapChecks
