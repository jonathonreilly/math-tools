import Std

/- Scalar check for the trace estimate in tools/slice-persistence.md.
   X = p_i / P, with expectation under the weights p_i.
   The transfer and analytic inequalities are proved separately on paper. -/
open Lean.Grind
section
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

theorem defectBound {A M d : R} (hpos : 0 < M - A) (hi : 4096*A ≤ M)
    (hlog : d * (M - A) ≤ 2*A) : 4095*d ≤ 2 := by
  apply Classical.byContradiction
  intro h
  have hlt : 2 < 4095*d := by grind
  have hbad := OrderedRing.mul_lt_mul_of_pos_right hlt hpos
  grind

theorem budget (a b c d : R) (ha : 4095*a ≤ 2) (hb : 4095*b ≤ 2)
    (hc : 4095*c ≤ 2) (hd : 4095*d ≤ 2) :
    100 * (8*a + 4*b + 2*c + d) < 1 := by grind
end
/- Two-state kernels with second eigenvalues 1/4 and 1/2. -/
theorem twoStateChecks :
    (4+1)^2 * (4^2+1) < 2*(4^4+1) ∧ 2*(2^4+1) < (2+1)^2 * (2^2+1) := by
  decide +kernel

#print axioms defectBound
#print axioms budget
#print axioms twoStateChecks
