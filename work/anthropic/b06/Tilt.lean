import Std
open Std Lean.Grind

/- In the frame with axis i, write the quaternion as (s,z,p,q).
   The two coordinates of the trial are s*p+z*q and s*q-z*p. -/
section
variable {R : Type} [CommRing R]

theorem leftCircle (s z p q c d : R) (h : c*c + d*d = 1) :
    (c*s-d*z)*(c*p-d*q) + (d*s+c*z)*(d*p+c*q) = s*p+z*q ∧
    (c*s-d*z)*(d*p+c*q) - (d*s+c*z)*(c*p-d*q) = s*q-z*p ∧
    (c*s-d*z)^2 + (d*s+c*z)^2 = s^2+z^2 := by
  grind

theorem otherComponent (s z p q : R) (h : s^2+z^2+p^2+q^2=1) :
    (-p)^2 + q^2 = 1-(s^2+z^2) := by
  grind

theorem trialNorm (s z p q : R) :
    (s*p+z*q)^2 + (s*q-z*p)^2 = (s^2+z^2)*(p^2+q^2) := by
  grind

theorem trialLoss (s z p q : R) (h : s^2+z^2+p^2+q^2=1) :
    z^2 + (p-(s*p+z*q))^2 + (q-(s*q-z*p))^2 =
    z^2 + 2*(1-s)*(p^2+q^2) - (p^2+q^2)^2 := by
  grind

end

#print axioms leftCircle
#print axioms otherComponent
#print axioms trialNorm
#print axioms trialLoss
