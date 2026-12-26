import Std

/- Numeric inputs in the divisor construction. Integer modular powers
   are evaluated by the kernel. Trial division stops at the square root. -/
namespace Residues
theorem trials :
    39^2 > 1489 ∧ 54^2 > 2857 ∧
    ((List.range 37).all fun j => 1489 % (j+2) != 0) = true ∧
    ((List.range 52).all fun j => 2857 % (j+2) != 0) = true := by decide

set_option exponentiation.threshold 800 in
theorem powers :
    1488^744 % 1489 = 1 ∧ 2^744 % 1489 = 1 ∧
    3^744 % 1489 = 1 ∧ 5^744 % 1489 = 1 ∧
    2857^744 % 1489 = 1 ∧ 7^744 % 1489 = 1488 ∧
    1489^714 % 2857 = 2856 := by decide

theorem coefficients (e : Nat) :
    (1028520*e+399980) % 8 = 4 ∧
    (1028520*e+399980) % 9 = 2 ∧
    (1028520*e+399980) % 5 = 0 ∧
    (1028520*e+399980) % 2857 = 0 ∧
    1489 % 16 = 1 ∧ 1489 % 9 = 4 ∧ 1489 % 5 = 4 := by omega

#print axioms trials
#print axioms powers
#print axioms coefficients
end Residues
