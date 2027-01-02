import Init

namespace ProbeProjection

/- L is the Rayleigh quotient at the normalized mean, q the squared norm
   of the off-diagonal block, h the squared norm of the compression, and
   N the operator norm. The spectral and trace identities are hypotheses. -/
theorem projectionSlack (L q h N A : Rat)
    (hq : 0 ≤ q) (hh : 0 ≤ h) (hL : 0 ≤ L)
    (hs : L^2 + q ≤ N*L) (ha : A = L^2 + 2*q + h) :
    A ≤ N^2 + h ∧ A * L^2 ≤ N^2 * (L^2 + h) := by
  have hsq : 0 ≤ (N-L)^2 := by
    by_cases he : L ≤ N
    · have hd : 0 ≤ N-L := by grind
      have := Rat.mul_nonneg hd hd
      grind
    · have hd : 0 ≤ L-N := by grind
      have := Rat.mul_nonneg hd hd
      grind
  have hgap : 0 ≤ N^2-L^2-2*q := by
    have e : N^2-L^2-2*q = (N-L)^2 + 2*(N*L-(L^2+q)) := by grind
    grind
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg hL hL) hgap
  have h2 := Rat.mul_nonneg hh (show 0 ≤ N^2-L^2 by grind)
  have heq : N^2*(L^2+h)-A*L^2 =
      L*L*(N^2-L^2-2*q) + h*(N^2-L^2) := by grind
  grind

#print axioms projectionSlack
end ProbeProjection
