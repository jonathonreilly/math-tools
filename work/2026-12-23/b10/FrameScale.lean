import Init

/- Coordinate determinants, counts and scalar cost comparisons only.
   The Haar changes of variables and the trace argument are by hand. -/
namespace FrameScale

def det3 (x y z u v w a b c : Int) :=
  x*(v*c-w*b) - y*(u*c-w*a) + z*(u*b-v*a)

theorem frame (x y z u v w s t : Int) :
    det3 x y z u v w (s*u+t*x+y*w-z*v) (s*v+t*y+z*u-x*w) (s*w+t*z+x*v-y*u)
    = (y*w-z*v)^2 + (z*u-x*w)^2 + (x*v-y*u)^2 := by
  simp only [det3]
  grind

theorem tree (d : Int) :
    (d-1)*(d^3+d^2+d+1) = d^4 - 1 := by grind

theorem pivots (d : Int) :
    4*(d-1)*d^3-(d^4-1)+4*(d^3-1) = 3*d^4-3 := by grind

theorem logCount (v : Int) :
    (3*v+1) - (3*v-3) = 4 := by grind

theorem convexTerm (x y a : Int) (ha : 0 ≤ a) :
    0 ≤ a*x^2 + a*y^2 - 2*a*x*y := by
  have h := Int.mul_nonneg ha (Int.sq_nonneg (x-y))
  grind

theorem seamCount (d : Int) :
    6*((2*d)^4-4*(d-1)^2*(2*d)^2) = 96*d^2*(2*d-1) := by grind

theorem dyadic (a b c d e : Int) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by grind

#print axioms frame
#print axioms tree
#print axioms pivots
#print axioms logCount
#print axioms convexTerm
#print axioms seamCount
#print axioms dyadic
end FrameScale
