import Std

-- Finite codebook score. Real logarithm and entropy estimates are by hand.
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Codebook

section
variable {R : Type} [CommRing R]

-- z is the optimal contrast for likelihood l and t any trial contrast.
theorem regret (l z t : R) (hz : (1+l)*z = l-1) :
    (l-1)*z - (l*(2*t-t^2) - (2*t+t^2)) = (1+l)*(z-t)^2 := by
  grind

-- b is the trial squared amplitude.
theorem cross (l b z t : R) (hz : (1+l)*z = l-1) (ht : (1+b)*t = b-1) :
    (1+l)*(1+b)*(z-t) = 2*(l-b) := by
  grind

theorem distance (u v : R) :
    (1+u^2)*(1+v^2) - (u+v)^2 = (1-u*v)^2 := by
  grind

-- Numerator of derivative for log(1+t+t^2/2) - (t-t^2/2).
theorem derivative (t : R) :
    2*(1+t) - (1-t)*(2+2*t+t^2) = t*(2+t+t^2) := by
  grind

end

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- These are only sign and scalar implications. k is the number of shells.
theorem sign (t : R) (ht : -1 ≤ t) :
    0 < 2+t+t^2 ∧ 0 < 2+2*t+t^2 := by
  have h := mul_nonneg (show 0 ≤ 1+t by grind) (show 0 ≤ 1+t by grind)
  have h2 : 0 ≤ t*t := by
    by_cases hn : 0 ≤ t
    · exact mul_nonneg hn hn
    have neg : 0 ≤ -t := by grind
    have sq := mul_nonneg neg neg
    grind
  grind

theorem split (k J err cost : R) (hk : 0 < k)
    (h : k*(J-2*err) ≤ cost) (he : 24004*err ≤ 1) (hc : 12002*cost ≤ k) :
    6001*J ≤ 1 := by
  have p := mul_le_mul_of_nonneg_left he (show 0 ≤ k by grind)
  by_cases v : 6001*J ≤ 1
  · exact v
  have q := mul_lt_mul_of_pos_left (show 1 < 6001*J by grind) hk
  grind

#print axioms regret
#print axioms cross
#print axioms distance
#print axioms derivative
#print axioms sign
#print axioms split
end Codebook
