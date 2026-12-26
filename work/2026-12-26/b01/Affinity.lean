import Std
namespace Affinity
open Std Lean.Grind
variable {T : Type} [CommRing T] [LE T] [LT T] [LawfulOrderLT T] [IsLinearOrder T] [OrderedRing T]

-- Ordered-ring form of the local Hellinger cutoff at a square-root ratio of 1/2.
theorem badPoint (x : T) (h : 2*x ≤ 1) : 1 ≤ 4*((1-x)*(1-x)) := by
  have : 0 ≤ (1-2*x)*(1-2*x) := OrderedRing.mul_nonneg (by grind) (by grind)
  grind

-- For a lag of two the summed exceptional cost is at most 16 B.
theorem absorb (B G F : T) (deficit : 64*B ≤ 64*G + F)
    (tail : F ≤ 16*B) (good : 5000*G ≤ 1) : 3750*B ≤ 1 := by
  grind

-- R denotes the doubled-period purity. Log loss is at most (1-R)/R.
theorem axis (B R L : T) (h : 3750*B ≤ 1) (purity : 1-R ≤ 2*B)
    (pos : 0 ≤ L) (logBound : L*R ≤ 1-R) : 1874*L ≤ 1 := by
  have : 0 ≤ (1875*R-1874)*L := OrderedRing.mul_nonneg (by grind) pos
  grind

theorem four (a b c d : T) (ha : 1874*a ≤ 1) (hb : 1874*b ≤ 1)
    (hc : 1874*c ≤ 1) (hd : 1874*d ≤ 1) :
    100*(8*a+4*b+2*c+d) < 1 := by
  grind

#print axioms badPoint
#print axioms absorb
#print axioms axis
#print axioms four
end Affinity
