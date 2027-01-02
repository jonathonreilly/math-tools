import Std
open Std Lean.Grind

section
variable {R : Type} [Ring R]

-- X and Y are inverses/adjoints of U and V. No commutations are made.
theorem skew_factor (U V X Y : R) :
    U*V*X*Y - V*U*Y*X =
    (U*V-1)*(X*Y-1) - (V*U-1)*(Y*X-1)
    + ((U-1)*(V-1)-(V-1)*(U-1))
    + ((X-1)*(Y-1)-(Y-1)*(X-1)) := by grind

-- t = (trace P) I is central and P* = t-P.
theorem trace_split (P t Z : R) (ht : P*t = t*P) (hz : Z*t = t*Z) :
    P*Z*(t-P) - (t-P)*Z*P = t*(P*Z-Z*P) := by
  have h : P*Z*t = t*P*Z := by
    calc
      _ = P*(Z*t) := by grind
      _ = P*(t*Z) := by rw [hz]
      _ = P*t*Z := by grind
      _ = _ := by rw [ht]
  calc
    _ = P*Z*t - t*Z*P := by grind
    _ = t*P*Z - t*Z*P := by rw [h]
    _ = _ := by grind
end

-- Cleared Cauchy inequality for a pair of directions.
theorem pair_squares {R : Type} [CommRing R] (a b c d : R) :
    (a*a+b*b)*(c*c+d*d) = (a*d+b*c)*(a*d+b*c) + (a*c-b*d)*(a*c-b*d) ∧
    2*(a*a+b*b) = (a+b)*(a+b)+(a-b)*(a-b) := by
  constructor <;> grind

#print axioms skew_factor
#print axioms trace_split
#print axioms pair_squares
