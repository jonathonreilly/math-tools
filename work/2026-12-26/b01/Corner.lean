import Std
open Lean.Grind
namespace Corner
variable {R : Type} [CommRing R]

-- The first identity applies to either side by exchanging variables.
theorem side (a k A u v : R) :
    (A-a)*((1+k*a)*u-k*v) - (1+k*a-k*A)*(v-a*u) = A*u-v := by
  grind -linarith

theorem first (P Q k l A u v : R) :
    (A*Q-l)*(P*u-k*v) =
      (P-k*A)*(Q*v-l*u) +
      (P*Q-k*l)*(A*u-v) := by
  grind -linarith

theorem second (Q l A B u v : R) :
    (A*Q-l)*(B*v-u) =
      (A*B-1)*(Q*v-l*u) - (Q-l*B)*(A*u-v) := by
  grind -linarith

-- Keep the two supports symbolic to avoid a large polynomial expansion.
theorem assemble (h f d e z q w t p r x y : R)
    (one : p*h-d*x=w) (two : r*f-e*y=t)
    (left : z*h=d*f+q*w)
    (c : R) (cross : z*t=c*f-e*w) :
    p*h*h*e*z + r*f*f*d*z - (h*x + f*y)*d*e*z =
      q*w*w*e + c*f*f*d := by
  calc
    _ = (p*h-d*x)*e*(z*h)+(r*f-e*y)*d*f*z := by clear one two left cross; grind -linarith
    _ = w*e*(d*f+q*w)+d*f*(z*t) := by rw [one,two,left]; clear one two left cross; grind -linarith
    _ = _ := by rw [cross]; clear one two left cross; grind -linarith

#print axioms side
#print axioms first
#print axioms second
#print axioms assemble
end Corner
