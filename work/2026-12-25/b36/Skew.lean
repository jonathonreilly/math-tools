import Std

/- Finite algebra for the two-square transfer test.
   All unqualified products and inner-product coordinates are real-type
   commutative ring operations. The operator and measure arguments are by hand. -/
namespace Skew
open Lean.Grind
variable {R : Type} [CommRing R]

structure V (R : Type) where
  x : R
  y : R
  z : R

def dot (a b : V R) := a.x*b.x + a.y*b.y + a.z*b.z

def cross (a b : V R) : V R :=
  ⟨a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x⟩

def score (a b c d : V R) := dot a (cross c d) - dot (cross a b) c

theorem antisymmetry (a b c d : V R) :
    score c d a b = -score a b c d := by
  unfold score dot
  grind

theorem vanishes (a b c d : V R)
    (h : cross a b = ⟨0,0,0⟩) (k : cross c d = ⟨0,0,0⟩) :
    score a b c d = 0 := by
  simp [score,h,k,dot] <;> grind

theorem detected :
    score (R := Int) ⟨1,0,0⟩ ⟨0,0,0⟩ ⟨0,1,0⟩ ⟨0,0,1⟩ = 1 := by decide

theorem planeNorm (x y t : R) :
    (x+t*y)^2 + (y-t*x)^2 = (1+t^2)*(x^2+y^2) := by grind

/- Each quaternion basis product has one signed output coordinate.
   For the first three axes fixed, varying the last permutes the four
   coordinates. The number of terms for each output is therefore 4^3. -/
theorem normBudget : (4^3)*(2*(4^3)^2)*(2^8)^2 < (5^8)^2 := by decide

def mass : List R → R
  | [] => 0
  | x :: l => x + mass l

def sqmass : List R → R
  | [] => 0
  | x :: l => x^2 + sqmass l

def unordered : List R → R
  | [] => 0
  | x :: l => x * mass l + unordered l

theorem tracePairs (l : List R) :
    mass l ^ 2 = sqmass l + 2 * unordered l := by
  induction l with
  | nil => simp [mass,sqmass,unordered] <;> grind
  | cons x xs ih =>
    simp only [mass,sqmass,unordered]
    grind

theorem fourAxes (a b c d e : R) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by grind

#print axioms antisymmetry
#print axioms vanishes
#print axioms detected
#print axioms planeNorm
#print axioms normBudget
#print axioms tracePairs
#print axioms fourAxes
end Skew
