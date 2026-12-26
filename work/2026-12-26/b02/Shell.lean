import Std

-- Only ordered scalar arithmetic after the information inequalities.
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Shell
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- Scale each information by its remaining power of k before adding.
theorem four_layers (a b c d e g h i j : R)
    (h0 : a ≤ b + g) (h1 : b ≤ c + h) (h2 : c ≤ d + i) (h3 : d ≤ e + j) :
    a ≤ e + g + h + i + j := by grind

-- Inputs satisfy k I_j ≤ I_(j+1) + charge_j.
theorem iteration (k a b c d e g h i j : R) (hk : 0 ≤ k)
    (h0 : k*a ≤ b + g) (h1 : k*b ≤ c + h) (h2 : k*c ≤ d + i) (h3 : k*d ≤ e + j) :
    k^4 * a ≤ e + k^3*g + k^2*h + k*i + j := by
  have hk2 := mul_nonneg hk hk
  have hk3 := mul_nonneg hk2 hk
  have p := mul_le_mul_of_nonneg_left h0 hk3
  have q := mul_le_mul_of_nonneg_left h1 hk2
  have r := mul_le_mul_of_nonneg_left h2 hk
  grind

-- With K = k^4, e is the terminal cost, z the total scaled charge.
theorem small_info (K a e z : R) (hk : 0 < K)
    (h : K*a ≤ e+z) (he : 6000*e ≤ K) (hz : 6000*z ≤ K) :
    3000*a ≤ 1 := by
  by_cases p : 3000*a ≤ 1
  · exact p
  have q := mul_lt_mul_of_pos_left (show 1 < 3000*a by grind) hk
  grind

theorem four_axes (p a b c d : R) (hp : p ≤ 8*a+4*b+2*c+d)
    (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1) (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*p ≤ 1 := by grind

#print axioms iteration
#print axioms small_info
#print axioms four_axes
end Shell
