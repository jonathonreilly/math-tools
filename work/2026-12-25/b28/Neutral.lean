import Std

/- The neutral moments use the trace normalized within the neutral sector.
   Spectral and projection facts are assumptions. No finite-dimension constant. -/
open Lean.Grind Std
namespace Neutral
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem normalize (z l p : R) (hz : 0 < z) (hp : p*z=l) :
    2*z ≤ 3*l ↔ 2 ≤ 3*p := by
  constructor
  · intro h
    by_cases c : 2 ≤ 3*p
    · exact c
    · have h1 := OrderedRing.mul_lt_mul_of_pos_right (show 3*p < 2 by grind) hz
      grind
  · intro h
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ z by grind)
    grind

theorem moments (p m : R) (upper : m ≤ p) (lower : p*p ≤ m)
    (tail : m ≤ p*p+(1-p)*(1-p)) :
    (5 ≤ 9*m → 2 ≤ 3*p) ∧ (2 ≤ 3*p → 4 ≤ 9*m) := by
  constructor
  · intro h
    by_cases c : 2 ≤ 3*p
    · exact c
    · have h0 := OrderedRing.mul_pos (show 0 < 3*p-1 by grind) (show 0 < 2-3*p by grind)
      have h1 : 5-9*(p*p+(1-p)*(1-p))=2*((3*p-1)*(2-3*p)) := by grind
      grind
  · intro h
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ 3*p by grind)
    grind
end Neutral
#print axioms Neutral.normalize
#print axioms Neutral.moments
