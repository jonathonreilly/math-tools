import Init
import Std.Tactic

/- Rational scalar calibration for adjoint-trace-test. These theorems check
   the integer inequalities after clearing denominators. They do not assert
   any transfer, trace-class, or Wilson hypotheses. -/
theorem endpoints :
    4 + 9^2 ≤ 3*32 ∧ 4 + (1+4)^2 < 32 ∧ 4 + (1+4)^2 < 96 := by
  decide +kernel

/- Suppose x = u/d belongs to the closed interval [1/2,3/2] and
   x ≤ 1/16 + (1/8 + |1-x|)^2. Use Δ for |d-u|. -/
theorem excludesInterval (u d Δ : Nat) (pos : 0 < d)
    (lo : d ≤ 2*u) (hi : 2*u ≤ 3*d) (diff : d+Δ = u ∨ u+Δ = d)
    (bad : 64*(u*d) ≤ 4*(d*d)+(d+8*Δ)*(d+8*Δ)) : False := by
  have cmp : d+8*Δ ≤ 5*d := by omega
  have upper := Nat.mul_le_mul cmp cmp
  rw [Nat.mul_mul_mul_comm 5 d 5 d] at upper
  have lower := Nat.mul_le_mul_right d lo
  rw [Nat.mul_assoc 2 u d] at lower
  have nz := Nat.mul_pos pos pos
  omega

/- At n=16+k, replace 16/2^n by its upper bound 16/65536,
   add 16^8 / 16^(12+k), and check the sum against 17/65536. -/
theorem traceCalibration (k : Nat) :
    16*(65536*16^8*16^k) + 16^8*65536 ≤ 17*(65536*16^8*16^k) := by
  have pos : 1 ≤ 16^k := Nat.pow_pos (by decide)
  have h := Nat.mul_le_mul_left (65536*16^8) pos
  omega

theorem calibration :
    2^16 = 65536 ∧ 16^4 = 65536 ∧
    2*(8+4+2+1)*17*100 < 65536 := by decide +kernel

theorem diagonalExample :
    3*(16+9^2) > 256 ∧ 9*32*3 = 16*27*2 ∧
    9 = 8+1 ∧ 9^2 > 64 := by decide +kernel

#print axioms endpoints
#print axioms excludesInterval
#print axioms traceCalibration
#print axioms calibration
#print axioms diagonalExample
