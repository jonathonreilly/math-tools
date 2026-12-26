import Init

namespace Sectors
/- Numerators in common integer units. pos and neg sum the unsigned
   traces with character +1 and -1, four terms each. The equations
   below are Fourier inversion, and every twist lies between three
   quarters and one times the untwisted trace. -/
theorem twoCaps (leader trial neutral charged pos neg total : Nat)
    (lower : 6 * neutral ≤ 7 * trial)
    (rayleigh : trial ≤ leader)
    (neutral_eq : 8 * neutral = pos + neg)
    (charged_eq : 8 * charged + neg = pos)
    (pos_cap : pos ≤ 4 * total)
    (neg_floor : 3 * total ≤ neg) :
    6 * (neutral - leader) ≤ leader ∧ 6 * charged ≤ leader := by
  omega

theorem oneList :
    100 * (4^6 + 1)^30 < 101 * (4^6)^30 := by
  decide +kernel

-- First power, sixth power and twelfth power of the neutral example.
theorem indistinguishable :
    2 = (1:Nat) + 1 ∧
    ((2:Nat)^6)^2 = 2^12 ∧
    ((1:Nat)^6 + 1^6)^2 = 2 * (1^12 + 1^12) := by
  decide +kernel

#print axioms twoCaps
#print axioms oneList
#print axioms indistinguishable
end Sectors
