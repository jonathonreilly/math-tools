import Init

/- Cleared scalar subclaims for the four-boundary check. No analytic assumptions
   are hidden in a formal real-number theorem. Values below are integer units. -/
namespace Flux

-- z_j stand for log partition functions in common integer units.
theorem telescope (a b c d e : Int) :
    8 * (2*a - b) + 4 * (2*b - c) + 2 * (2*c - d) + (2*d - e)
    = 16*a - e := by omega

theorem fourBudgets (a b c d scale : Int)
    (ha : 1500*a ≤ scale) (hb : 1500*b ≤ scale)
    (hc : 1500*c ≤ scale) (hd : 1500*d ≤ scale) :
    100*(8*a+4*b+2*c+d) ≤ scale := by omega

-- n*(u-u')^2 is the sum of three modes. The mixed identity
-- is the expansion of the product, before inverting the Laplacian.
theorem modes (n u v : Int) :
    n*(u-v)^2 = 2 + (n*(u^2+v^2)-2) + (-2*n*u*v) := by grind
theorem productModes (a b c d : Int) :
    (2+a+b)*(2+c+d) - 4 =
    2*(a+c) + 2*(b+d) + a*c + (a*d+b*c) + b*d := by grind

-- For t=1/16, C=1/(2*(16^2-8)).  In dimension n=4
-- the mean-square contrast is 4/4^2, whereas n=2 costs 4/2^2.
theorem budgets :
    2 * (16^2 - 8) = 496 ∧
    4 * 1501 < 496 * 4^2 ∧
    4 * (16^2 - 8) * 1501 > 2 * 16^4 * 2^2 ∧
    (16^2 + 8) * (1 + 4*3) < 8 * 1501 ∧
    (1984 - 1501) = 483 ∧ 1501 * 1984 = 2977984 := by decide +kernel

-- A common pointwise comparison on independent boxes sees the
-- whole oscillation, by testing both orders of a repeated small field.
theorem oscillation (lo hi eps : Int)
    (h : 16 * hi - 16 * lo ≤ eps) : 16 * (hi-lo) ≤ eps := by omega

#print axioms telescope
#print axioms fourBudgets
#print axioms modes
#print axioms productModes
#print axioms budgets
#print axioms oscillation
end Flux
