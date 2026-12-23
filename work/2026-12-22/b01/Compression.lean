import Init

/- Arithmetic for the codimension-one test.
   v is the l2 norm of the half-time eigenvalues, u their maximum,
   U their l1 norm. E is the unnormalized excited square mass.
   The spectral and logarithmic inequalities are hypotheses. -/
open Std Lean.Grind
namespace Batch
attribute [local instance] Semiring.natCast

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem excited (r C v u U E : R) (hr : 0 ≤ r) (hv : 0 ≤ v) (hU : 0 ≤ U)
    (peak : u ≤ v) (trace : U ≤ C*v) (tail : E ≤ r*u*U)
    (budget : 3001*r*C ≤ 1) : 3001*E ≤ v^2 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right
    (OrderedRing.mul_le_mul_of_nonneg_left peak hr) hU
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left trace (OrderedRing.mul_nonneg hr hv)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right budget
    (OrderedRing.sq_nonneg (a := v))
  grind

theorem compressedStep (E B d : R) (hb : 0 < B) (mass : 3001*E ≤ B)
    (logBound : (B-E)*d ≤ 2*E) : 1500*d ≤ 1 := by
  have h : 0 < B-E := by grind
  apply Classical.byContradiction
  intro bad
  have contra := OrderedRing.mul_lt_mul_of_pos_left (show 1 < 1500*d by grind) h
  grind

#print axioms excited
#print axioms compressedStep
end Batch
