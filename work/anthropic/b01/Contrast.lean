import Std
open Lean.Grind
namespace Contrast
variable {R : Type} [CommRing R]

-- One term of the normalized square of a row overlap.
theorem rowFactor (a b c d x y z w : R) :
    (a*c*x)*(b*c*y)*(a*d*z)*(b*d*w) =
    a^2*b^2*c^2*d^2*(x*y)*(z*w) := by grind only

-- A two-by-two minor expansion, with entries from two rows and two columns.
theorem squareMinor (x y z w : R) :
    (x*w-y*z)^2 = x^2*w^2 + y^2*z^2 - 2*(x*z)*(y*w) := by grind only

-- The weighted exact telescoping step for a pair of rows.
theorem prefixLoss (a b : R) :
    (1-b^2) - (1-a^2) = (a+b)*(a-b) := by grind only

-- For densities p,q and directional derivatives v,w of log p, log q:
-- the numerator of derivative of (p-q)/(p+q).
theorem scoreNumerator (p q v w : R) :
    (p*v-q*w)*(p+q)-(p-q)*(p*v+q*w) = 2*p*q*(v-w) := by grind only

theorem scoreMultiplier (p q : R) :
    (p+q)^2 - (p-q)^2 = 4*p*q := by grind only

-- 2(1-A) versus twice the contrast energy. x,y are the square roots.
theorem contrastSandwich (x y : R) :
    2*(x^2-y^2)^2-2*(x-y)^2*(x^2+y^2) = 4*x*y*(x-y)^2 ∧
    2*(x-y)^2*(x^2+y^2)-(x^2-y^2)^2 = (x-y)^4 := by
  constructor <;> grind only

-- Two independent arithmetic checks for the one-link examples.
theorem twoGroups :
    (258:Rat)/18^2 = 43/54 ∧ (261:Rat)/21^2 = 29/49 := by decide +kernel

#print axioms rowFactor
#print axioms squareMinor
#print axioms prefixLoss
#print axioms scoreNumerator
#print axioms scoreMultiplier
#print axioms contrastSandwich
#print axioms twoGroups
end Contrast
