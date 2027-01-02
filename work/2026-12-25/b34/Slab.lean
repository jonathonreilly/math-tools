import Std
open Std Lean.Grind
namespace Slab
variable {S : Type} [CommRing S] [LE S] [LT S]
  [LawfulOrderLT S] [IsLinearOrder S] [OrderedRing S]

/-- Compare the normalized Rayleigh quotient with 1/3 using the next
    trial's normalization d/b. The positive denominators are checked
    separately by the spectral argument. -/
theorem normalized (s a b d : S) (hs : 0 ≤ s) (ha : 0 ≤ a)
    (hb : 0 ≤ b) (hd : 0 ≤ d) (h : 3*b^2 ≤ 2*a*d) :
    a*d*(s*b-a^2) ≤ 3*s*b*(a*d-b^2) := by
  have p := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hs hb)
    (show 0 ≤ 2*a*d-3*b^2 by grind)
  have k := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ha hd)
    (OrderedRing.mul_nonneg ha ha)
  grind

/-- The two ends of the Gram factorization give the same tilt
    denominator. No smoothness assumption enters this comparison. -/
theorem ratio (s a b d : S) (hs : 0 ≤ s) (hb : 0 ≤ b)
    (h : b^2 ≤ a*d) : (s*b-a^2)*(a*d-b^2) ≤ s*b*(a*d-b^2) := by
  have z := OrderedRing.mul_nonneg hs hb
  have p := OrderedRing.mul_nonneg (show 0 ≤ a*d-b^2 by grind) (show 0 ≤ a^2 by
    by_cases ha : 0 ≤ a
    · have t := OrderedRing.mul_nonneg ha ha
      grind
    · have hn : 0 ≤ -a := by grind
      have t := OrderedRing.mul_nonneg hn hn
      rw [Ring.neg_mul, Ring.mul_neg] at t
      grind)
  grind

theorem rejection : 3^4 < 200 := by decide +kernel

/-- 1 and 10^12 copies at denominator 10^4, one extra mode at 1/10.
    Clear the denominators of the tree test and the old two-norm test. -/
theorem separation :
    3000 * 3 * (1000^4 + 10^12) < 2 * 10000^4 ∧
    3000 * (1000^2 + 10^12) * 1000^2 > 10000^4 := by decide +kernel

#print axioms normalized
#print axioms ratio
#print axioms rejection
#print axioms separation
end Slab
