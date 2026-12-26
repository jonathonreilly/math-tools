import Std
/- Algebraic pieces of the product-constrained cube test. -/
namespace Cube
open Lean.Grind

def score {R : Type} [CommRing R] (x y : R) := x*x + y*y + 10*x*y

-- Summed over three scalar coordinates this gives the invariant pair identity.
theorem pairTotal {R : Type} [CommRing R] (a b c d e f : R) :
    score a b + score a c + score a d + score a e + score a f +
    score b c + score b d + score b e + score b f +
    score c d + score c e + score c f +
    score d e + score d f + score e f =
    5 * ((a+b+c+d+e+f)*(a+b+c+d+e+f)) := by
  unfold score
  grind

-- Ordered-product estimate uses no commutation.
theorem increment {R : Type} [Ring R] (x y : R) :
    (x-1)+(y-1) = (x*y-1)+(1-x)*(y-1) := by
  rw [Ring.sub_eq_add_neg 1 x, Semiring.right_distrib, Semiring.one_mul,
      Ring.neg_mul, Ring.sub_eq_add_neg y 1, Semiring.left_distrib,
      Ring.mul_neg, Semiring.mul_one]
  grind

theorem extendPrefix {R : Type} [Ring R] (x y r : R) :
    (r + (x-1)) + (y-1) = (r + (1-x)*(y-1)) + (x*y-1) := by
  rw [Semiring.add_assoc, increment, Semiring.add_comm (x*y-1), Semiring.add_assoc]

-- Accumulated one-link deviations linearized inside an ordered product.
theorem productError {R : Type} [Ring R] (a b c d e f : R)
    (closed : a*b*c*d*e*f = 1) :
    (a-1)+(b-1)+(c-1)+(d-1)+(e-1)+(f-1) =
    (1-a)*(b-1)+(1-a*b)*(c-1)+(1-a*b*c)*(d-1)+
    (1-a*b*c*d)*(e-1)+(1-a*b*c*d*e)*(f-1) := by
  rw [increment a b, Semiring.add_comm (a*b-1), extendPrefix (a*b) c,
      extendPrefix (a*b*c) d, extendPrefix (a*b*c*d) e, extendPrefix (a*b*c*d*e) f, closed, Ring.sub_eq_add_neg (1 : R) 1,
      Semiring.add_comm (1 : R) (-1), Ring.neg_add_cancel, Semiring.add_zero]

#print axioms pairTotal
#print axioms productError
end Cube
