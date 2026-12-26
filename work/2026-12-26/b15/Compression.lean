import Init

/- Rational/algebraic checks only. Use a common positive denominator N.
a and b represent the conditional amplitude mean and RMS times N.
This file makes no claim about existence of any Wilson estimate. -/
namespace Compression

theorem cellIdentity (a b N : Int) :
    6 * (7 * ((N-b)^2 + 2*(b^2-a^2)) - 4 * ((N-b)^2 + 2*N*(b-a))) =
    2 * ((3*(N-b)-4*(b-a))^2 + 2*(b-a)^2 + 60*(a*(b-a))) := by
  grind

theorem cellBound (a b N : Int) (ha : 0 ≤ a) (hab : a ≤ b) :
    4 * ((N-b)^2 + 2*N*(b-a)) ≤ 7 * ((N-b)^2 + 2*(b^2-a^2)) := by
  have he := cellIdentity a b N
  have hd : 0 ≤ b-a := by omega
  have h1 : 0 ≤ (3*(N-b)-4*(b-a))^2 := Int.sq_nonneg _
  have h2 : 0 ≤ (b-a)^2 := Int.sq_nonneg _
  have h3 := Int.mul_nonneg ha hd
  omega

-- If d/N <= 7/10507, then 100*15*d/(N-d) <= 1.
theorem pressureCost (d N : Nat) (h : 10507*d ≤ 7*N) :
    100*(8+4+2+1)*d + d ≤ N := by omega

-- Product oscillator control. exp(1) > 2 suffices for the lattice sum,
-- exp(1) > 5/2 for the zero-mode prefactor. exp(pi) < 3^4.
theorem massive : 4 * 3^3 * 2^20 * 10507 < 5^20 := by decide
theorem massless : 100 * 2 > 3^4 + 1 := by decide

#print axioms cellIdentity
#print axioms cellBound
#print axioms pressureCost
#print axioms massive
#print axioms massless
end Compression
