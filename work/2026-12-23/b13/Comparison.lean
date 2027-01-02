import Init

open Std Lean.Grind
namespace Comparison

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- For X=K, Y the orthogonal projection onto H, and a unit direction u,
-- x=<X,u>, y=<Y,u> and Z=||X||². Bessel on X-2Y gives hproj.
theorem reflected (x y Z : R) (hproj : (x-2*y)^2 ≤ Z) :
    2*y^2-Z ≤ x^2 := by
  have hn := OrderedRing.sq_nonneg (a := x-y)
  grind

-- Pure scalar implication. Lower bounding the fourth trace by x^4
-- and constructing the projection are separate analytic hypotheses.
theorem budget (x y Z B : R) (hz : 0 ≤ Z) (hproj : (x-2*y)^2 ≤ Z)
    (hprice : 6001*Z ≤ 6002*y^2) (hfour : x^2*x^2 ≤ B) :
    3000^2 * Z^2 ≤ 3001^2 * B := by
  have hr := reflected x y Z hproj
  have hb : 3000*Z ≤ 3001*x^2 := by grind
  have hn : 0 ≤ 3000*Z := by grind
  have hl := OrderedRing.mul_le_mul_of_nonneg_left hb hn
  have hh : 0 ≤ 3001*x^2 := by grind
  have hu := OrderedRing.mul_le_mul_of_nonneg_right hb hh
  grind

-- One oriented swap. Integration against the product reference
-- measure identifies the two square terms and the two clipped terms.
def clip [DecidableLE R] (a b : R) : R := if b ≤ a then (a-b)^2 else 0

theorem swap [DecidableLE R] (a b : R) :
    clip a b + clip b a + 2*a*b = a^2 + b^2 := by
  unfold clip
  split <;> split <;> grind

theorem axes (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

#print axioms reflected
#print axioms budget
#print axioms swap
#print axioms axes
end Comparison
