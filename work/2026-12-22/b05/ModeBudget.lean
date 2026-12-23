import Std

-- Scaled arithmetic only. All analytic estimates are separate.
-- The omitted part of the squared trace is bounded by 2r-r^2:
-- if the two block traces have sizes b,r, their total is b+r.
theorem offBlock (b r u v : Nat) (hu : u ≤ b*r) (hv : v ≤ r*r) :
    2*u+v + b*b ≤ (b+r)^2 := by
  have he : (b+r)^2 = b*b + 2*(b*r) + r*r := by grind
  omega

-- With lost mass r/t ≤ 1/30001, a single axis costs at most
-- 2*r/(t-r). Weights sum to 15.
theorem addLogLoss (r t : Nat) (h : 30001*r ≤ t) :
    1000*(15*(2*r)) ≤ t-r := by omega

-- Base amplitudes 1 and 1/8 have normalized squared weights 64/65
-- and 1/65. The second mode is invisible to separate class projection.
theorem angularLoss : 100*(65^2-(64^2+1)) > (65^2 : Nat) := by decide +kernel

#print axioms offBlock
#print axioms addLogLoss
#print axioms angularLoss
