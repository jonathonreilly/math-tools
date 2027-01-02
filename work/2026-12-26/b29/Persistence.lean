import Std

-- A rational proxy for the scalar implications of the spectral estimates.
-- R is purity, 1 - e is the largest normalized spectral weight.
namespace Persistence
theorem residual (R e eps : Rat) (h : 1 - eps ≤ R)
    (hl : R ≤ 1 - e) (hh : R ≤ (1 - e)^2 + e^2) (he : 0 ≤ e) :
    2 * (1 - eps) * e ≤ eps := by
  have bound : 0 ≤ (eps - e) * e := Rat.mul_nonneg (by grind) he
  grind

theorem observed (y p z d : Rat) (hy : y ≤ p + z)
    (hz : 0 ≤ z) (hd : d ≤ y - p) : max d 0 ≤ z := by
  grind

theorem uniformCap (e : Rat) (h : 2 * (1 - 1/100) * e ≤ 1/100) :
    e ≤ 1/198 := by grind

theorem copiedThree :
    (1/3 : Rat) < 1/2 - (1/8)/(1-1/100) ∧
    (1/198 : Rat) < 8 * (1/3)^3 ∧
    8 * (1/2 : Rat)^3 = 1 := by decide +kernel

theorem copiedFour :
    (2/5 : Rat) < 1/2 - (1/16)/(1-1/100) ∧
    (1/198 : Rat) < 16 * (2/5)^4 ∧
    16 * (1/2 : Rat)^4 = 1 := by decide +kernel

#print axioms residual
#print axioms observed
#print axioms uniformCap
#print axioms copiedThree
#print axioms copiedFour
end Persistence
