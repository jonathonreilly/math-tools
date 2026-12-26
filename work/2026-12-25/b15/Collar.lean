import Std
/- Rational margins for the asymptotic collar test. The analytic premises
   cos^2(pi/8) = (2+sqrt 2)/4, 3 < pi < 22/7 and the scaling limit
   are external to this certificate. All displayed inequalities are
   homogeneous clearings of scalar comparisons. -/
namespace Collar

theorem radicals : 7^2 < 2*5^2 ∧ 2*400^2 < 569^2 := by decide +kernel
theorem cosine :
    221^2*(4*5) < 240^2*(2*5+7) ∧
    40^2*(2*400+569) = 37^2*(4*400) := by decide +kernel
theorem exponent :
    54*40 = 48*37+48*8 ∧
    54*240 = 48*221+49*48 := by decide +kernel
theorem margins :
    71*5*3*22^2 < 20*48*11*7^2 ∧
    49*11 < 4*5*3*3^2 ∧
    20*7+2 = 2*71 := by decide +kernel
-- A retained overlap of at most 1/3002 above one plus a deleted mass
-- of at most 1/(3001*3002) meets the combined tolerance.
theorem headroom : 3001+1=3002 := by decide
#print axioms radicals
#print axioms cosine
#print axioms exponent
#print axioms margins
#print axioms headroom
end Collar
