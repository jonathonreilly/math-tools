import Std

open Std Lean.Grind
namespace Patch
variable {R : Type} [CommRing R]

-- Rows are the imaginary parts of two unit quaternions and their product.
def det3 (a b c x y z p q r : R) : R :=
  a*(y*r-z*q) - b*(x*r-z*p) + c*(x*q-y*p)

theorem frame (s t a b c x y z : R) :
    det3 a b c x y z
      (s*x+t*a+(b*z-c*y))
      (s*y+t*b+(c*x-a*z))
      (s*z+t*c+(a*y-b*x)) =
    (b*z-c*y)^2 + (c*x-a*z)^2 + (a*y-b*x)^2 := by
  unfold det3
  grind

-- The scalar part of (a b)c for purely imaginary quaternions.
theorem scalarPart (a b c x y z p q r : R) :
    -((b*z-c*y)*p + (c*x-a*z)*q + (a*y-b*x)*r) =
    -det3 a b c x y z p q r := by
  unfold det3
  grind

-- Coordinate one. Cyclic substitution covers the other two.
theorem vectorPart (a b c x y z p q r : R) :
    -(a*x+b*y+c*z)*p + ((c*x-a*z)*r - (a*y-b*x)*q) =
    -(a*x+b*y+c*z)*p + (a*p+b*q+c*r)*x - (x*p+y*q+z*r)*a := by
  grind

-- Count cells touching the 2^4 interior. Each varying axis has three
-- possible initial coordinates. Each fixed axis has two choices.
def edges := 4 * 3 * 2^3
def squares := 6 * 3^2 * 2^2
theorem counts : edges = 96 ∧ squares = 216 ∧
    3 * (edges - 2^4) = squares + 24 := by
  exact ⟨rfl,rfl,rfl⟩

-- If each of four variables has variance v and the sum of the six
-- unordered covariances is s, their average has variance (4*v+2*s)/16.
open Lean.Grind.OrderedRing
variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem varianceTest (v s : R) : 4*v+2*s ≤ 8*v ↔ s ≤ 2*v := by
  constructor <;> intro h <;> grind

theorem commonBoundary (v b : R) : 4*v+2*(6*b) ≤ 8*v ↔ 3*b ≤ v := by
  constructor <;> intro h <;> grind

#print axioms frame
#print axioms scalarPart
#print axioms vectorPart
#print axioms counts
#print axioms varianceTest
#print axioms commonBoundary
end Patch
