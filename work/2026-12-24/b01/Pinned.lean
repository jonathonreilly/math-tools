import Std
namespace Pinned
open Lean.Grind
section
variable {R : Type} [CommRing R]
-- u and v stand for first and second moment in one coordinate fibre.
theorem variance_identity (m M u v : R) :
    (m+M)^2*u^2 - 4*m*M*v =
    ((m+M)*u - 2*m*M)^2 + 4*m*M*((m+M)*u-m*M-v) := by
  grind

theorem range_identity (m M : R) :
    (m+M)^2 - (M-m)^2 = 4*m*M := by
  grind

-- Contributions from the successive rectangles before each doubling.
theorem telescope (a b c d e : R) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by
  grind

-- A product of four lower factors 1-c is conservative for error 1-(1-c)^4.
theorem four_factors (x y z w s : R) :
    x*y*z*w-s^4 =
      (x-s)*y*z*w+s*(y-s)*z*w+s^2*(z-s)*w+s^3*(w-s) := by
  grind
end
-- After clearing denominators:
-- 1/1699 + 36/999982 + 16/999999 < 1/1500.
theorem cost :
    1500 * (999982*999999 + 36*1699*999999 + 16*1699*999982) <
      (1699:Nat)*999982*999999 ∧
    2*6^2 = (4:Nat)*18 ∧
    (8+4+2+1)*100 = (1500:Nat) := by decide +kernel
#print axioms variance_identity
#print axioms range_identity
#print axioms telescope
#print axioms four_factors
#print axioms cost
end Pinned
