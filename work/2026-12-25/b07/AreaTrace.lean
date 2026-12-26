import Init

-- Algebra over the rationals after clearing a common positive denominator D.
-- The analytic expansion and representation theory are separate hand arguments.
namespace AreaTrace

theorem energySlack (d e : Int) :
    5*d*e - 2*e*e - 2*d*d = (2*e-d)*(2*d-e) := by grind

theorem component (d e a z : Int) (hd : 0 < d) (lo : d ≤ 2*e) (hi : e ≤ d)
    (area : e ≤ 8*a) (tail : 20*d*(a-z) ≤ e*e) : d ≤ 20*z := by
  have h := Int.mul_nonneg (show 0 ≤ 2*e-d by omega) (show 0 ≤ 2*d-e by omega)
  rw [← energySlack] at h
  have l := Int.mul_le_mul_of_nonneg_left area (show 0 ≤ d by omega)
  have k : d*d ≤ d*(20*z) := by grind
  exact Int.le_of_mul_le_mul_left k hd

-- Pair 2s terms of a d-dimensional character, leaving r singletons.
-- Here d = 2s+r, r = 0 or 1, and x / D stands for the absolute cosine.
theorem pairBudget (s r D x : Int) (hs : 1 ≤ s) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (hx : 0 ≤ x) (hD : x ≤ D) :
    3 * D * (2*s*x + r*D) + (2*s+r)*(D*D-x*x) ≤ 3*(2*s+r)*D*D := by
  have p := Int.mul_nonneg (show 0 ≤ 2*s-2*r by omega) (show 0 ≤ D by omega)
  have q := Int.mul_nonneg (show 0 ≤ 2*s+r by omega) (show 0 ≤ D-x by omega)
  have a := Int.mul_nonneg (show 0 ≤ D-x by omega) (Int.add_nonneg p q)
  grind

-- Denominators cleared in 1/d² ≤ 1/(d-1) - 1/d for d ≥ 2.
theorem summand (d : Int) (hd : 2 ≤ d) : d*(d-1) ≤ d*d := by grind

-- 1/24 divided by 1 - 1/30 is strictly below 1/20.
theorem tailConstant : (30 : Nat) * 20 < 24 * 29 := by decide

#print axioms component
#print axioms pairBudget
#print axioms summand
#print axioms tailConstant
end AreaTrace
