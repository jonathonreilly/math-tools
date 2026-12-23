import Init

/- Arithmetic of the raw holonomy screen. All hypotheses coming
   from measures, transfer operators or logarithms are explicit. -/
open Std Lean.Grind
namespace Screen
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

theorem exceptional {c ε b : R} (hc : 16*c ≤ 1)
    (he : 1000*ε ≤ 1) (hb : b ≤ c+ε) : 15*b ≤ 1 := by
  grind

-- X is squared optimal error on all rows. Y is squared optimal
-- error on retained rows. w is the normalized leading eigenvalue squared.
theorem noGain {X Y c ε w : R}
    (hx : 0 ≤ X) (hc : 0 ≤ c) (hc' : 16*c ≤ 1)
    (he : 0 ≤ ε) (he' : 1000*ε ≤ 1)
    (hw : 0 ≤ w) (hw' : w ≤ 1)
    (hmin : (1-c-ε)^2*(X+w)-(1-c+ε)^2*w ≤ Y) (htest : 225*Y ≤ 1) :
    90*X ≤ 1 := by
  have hfac : 9 ≤ 10*(1-c-ε) := by grind
  have hs₁ := OrderedRing.mul_le_mul_of_nonneg_right hfac (by grind : (0:R) ≤ 9)
  have hs₂ := OrderedRing.mul_le_mul_of_nonneg_left hfac (by grind : 0 ≤ 10*(1-c-ε))
  have hs : 81 ≤ 100*(1-c-ε)^2 := by grind
  have hX := OrderedRing.mul_le_mul_of_nonneg_right hs hx
  have hε := OrderedRing.mul_le_mul_of_nonneg_left hw' he
  have hce := OrderedRing.mul_nonneg hc (OrderedRing.mul_nonneg he hw)
  grind

theorem tail {X d : R} (hx : 0 ≤ X) (h : 90*X ≤ 1) (hd : d ≤ X^2) :
    50625*d ≤ 16 := by
  have := OrderedRing.mul_le_mul_of_nonneg_left h hx
  grind

#print axioms exceptional
#print axioms noGain
#print axioms tail
end Screen
