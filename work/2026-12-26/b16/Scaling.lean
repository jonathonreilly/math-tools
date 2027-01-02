import Std
-- PDF p. 8, (11). Check the point, bad projective image,
-- and corrected image on this example with nu=2, rho=1/2.
def quadrics (c x y z u v w : Int) : List Int :=
  [x*y + c*(u*v-z*w), x*u-z*z+c*v*w, x*v+z*u-c*w*w,
   y*z-c*(v*v+u*w), y*w-(u*u+z*v)]
def zeros5 : List Int := [0,0,0,0,0]

theorem scalingExample :
    (32:Int)*2^5 = 32^2 ∧ (32:Int)^3 = 2^(8+4+2+1) ∧
    quadrics 32 1 32 1 1 (-1) 0 = zeros5 ∧
    (quadrics 1 32 1024 8 4 (-2) 0)[1]? = some 64 ∧
    quadrics 1 1 32 2 4 (-8) 0 = zeros5 := by decide +kernel

-- The three monomials in each Q_i have the same total exponent
-- after subtracting 5 for a coefficient c in the original form.
theorem rescalingWeights :
    ([(0+0,2+3-5,1+4-5),(0+2,1+1,3+4-5),(0+3,1+2,4+4-5),
      (0+1,3+3-5,2+4-5),(0+4,2+2,1+3)] : List (Int × Int × Int)) =
     [(0,0,0),(2,2,2),(3,3,3),(1,1,1),(4,4,4)] := by decide +kernel

#print axioms scalingExample
#print axioms rescalingWeights
