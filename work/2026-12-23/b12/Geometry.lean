import Std
namespace PinGeometry

-- Coordinates in any commutative ring. For a real application all right-hand
-- squares are nonnegative. This file proves the identities, not Haar integration.
structure V (R : Type) where
  x : R
  y : R
  z : R

variable {R : Type} [Lean.Grind.CommRing R]
def dot (u v : V R) := u.x*v.x + u.y*v.y + u.z*v.z
def sq (u : V R) := dot u u
def cross (u v : V R) : V R :=
  ⟨u.y*v.z-u.z*v.y, u.z*v.x-u.x*v.z, u.x*v.y-u.y*v.x⟩
def lin (a b : R) (u v : V R) : V R :=
  ⟨a*u.x+b*v.x, a*u.y+b*v.y, a*u.z+b*v.z⟩
def diff (u v : V R) : V R := ⟨u.x-v.x, u.y-v.y, u.z-v.z⟩
def imul (a b : R) (u v : V R) : V R :=
  let w := cross u v
  ⟨a*v.x+b*u.x+w.x, a*v.y+b*u.y+w.y, a*v.z+b*u.z+w.z⟩

-- The norm and difference are those of quaternion products.
theorem normMul (a b : R) (u v : V R) :
    (a*b-dot u v)^2 + sq (imul a b u v) =
    (a^2+sq u)*(b^2+sq v) := by
  simp only [sq, dot, imul, cross]
  grind

theorem orderCost (a b : R) (u v : V R) :
    ((a*b-dot u v)-(b*a-dot v u))^2 +
      sq (diff (imul a b u v) (imul b a v u)) = 4*sq (cross u v) := by
  simp only [sq, dot, imul, diff, cross]
  grind

-- Set P = u × z and Q = v × z. The right side is a sum of ten squares.
-- If u and v are imaginary parts of unit quaternions, sq u + sq v ≤ 2.
set_option maxHeartbeats 1000000 in
theorem pinSquares (u v z : V R) :
    let P := cross u z
    let Q := cross v z
    (sq u + sq v)*(sq P + sq Q) - sq (cross u v)*sq z =
    sq (lin u.x v.x P Q) + sq (lin u.y v.y P Q) +
    sq (lin u.z v.z P Q) + (dot z (cross u v))^2 := by
  simp only [sq, dot, cross, lin]
  grind

-- Separate the only two random powers before taking their expectations.
theorem angular (a z : R) :
    15*(1-(1-2*a*(1-z^2))^2) =
      8*a + 32*a*(1-a) + (40*a^2-20*a)*(3*z^2-1) -
      12*a^2*(5*z^4-1) := by
  grind

-- RMS separation of a finite collection of real cross-product lengths.
-- Square deficit certificate for Cauchy on appending a value x to a list
-- of length n with sum s and sum of squares q.
theorem appendVariance (n s q x : R) :
    (n+1)*(q+x^2)-(s+x)^2 = (n*q-s^2)+(q-2*s*x+n*x^2) := by
  grind

#print axioms normMul
#print axioms orderCost
#print axioms pinSquares
#print axioms angular
#print axioms appendVariance
end PinGeometry
