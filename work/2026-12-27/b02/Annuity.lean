import Std
namespace Annuity
-- Price ratio n r / (1 - (1+r)^(-n)), at n=31 and r=12141/100000.
def num : Nat := 31 * 12141 * 112141^31
def den : Nat := 100000 * (112141^31 - 100000^31)
theorem rationalWitness :
    0 < den ∧ 10^10 * den^17 < num^17 ∧ num < 10*den ∧
    1122^20 < 10 * 1000^20 ∧ 24000*(12200-12141) > 3*100000 := by
  decide +kernel
#print axioms rationalWitness
end Annuity
