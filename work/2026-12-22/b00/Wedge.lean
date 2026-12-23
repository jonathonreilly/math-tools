-- Finite scalar steps for the rank-cost screen. No trace or integral is computed.
import Init
open Lean.Grind
namespace Wedge
variable {R : Type} [CommRing R]

theorem telescope (a b c d e : R) :
    8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) = 16*a-e := by grind

theorem minor (x y z w : R) :
    (x*w-y*z)^2 = (x^2+y^2)*(z^2+w^2) - (x*z+y*w)^2 := by grind

variable [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

-- The log-purity cost l satisfies (1-x)*l <= x for x in [0,1).
-- x <= 2*tail and tail <= 1/3002 also work.
theorem single (x l : R) (h : 1501*x ≤ 1) (hl : 0 ≤ l)
    (hc : (1-x)*l ≤ x) : 1500*l ≤ 1 := by
  have := OrderedRing.mul_nonneg (show 0 ≤ 1-1501*x by grind) hl
  grind

theorem budget (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

-- Normalized row splitting, loss on the exceptional pairs plus (2*2/400)^2.
theorem rare (x bad small : R) (hu : x ≤ bad+small)
    (hb : 2000*bad ≤ 1) (hs : 10000*small ≤ 1) : 1501*x ≤ 1 := by grind

-- Scalar part of the cap projection estimate, with all quantities squared
-- except the two norms a,b. The interface h is a triangle bound.
theorem split (a b w : R) (h : w ≤ (a+b)^2) : w ≤ 2*a^2+2*b^2 := by
  have hn : 0 ≤ (a-b)*(a-b) := by
    by_cases h : a ≤ b
    · have := OrderedRing.mul_nonneg (show 0 ≤ b-a by grind) (show 0 ≤ b-a by grind)
      grind
    · exact OrderedRing.mul_nonneg (by grind) (by grind)
  grind

#print axioms telescope
#print axioms minor
#print axioms single
#print axioms budget
#print axioms rare
#print axioms split
end Wedge
