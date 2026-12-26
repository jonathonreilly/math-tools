import Init

/- Finite algebra for the joined flux test. All complex products below are
   written in real coordinates. Haar disintegration is a hand argument. -/
open Std Lean.Grind
namespace Flux
variable {R : Type} [CommRing R]

-- With E=e12, F=e21, (g F adj(g))21 = d^2 and the full alternating
-- trace is the product of two such entries. This is its real part.
theorem joined (a x c y : R) :
    (a^2-x^2)*(c^2-y^2)-(2*a*x)*(2*c*y) =
    a^2*c^2-a^2*y^2-c^2*x^2-4*a*c*x*y+x^2*y^2 := by grind

-- For a uniform direction on S^2 let u = E n3^2, v = E n3^4,
-- w = E n1^2 n3^2. Use |n|=1 and invariance under a 45 degree rotation.
theorem moments (u v w : R) (h1 : 3*u=1) (h2 : v+2*w=u)
    (h3 : 4*v=2*v+6*w) : 2*(5*v-1)=0 ∧ 2*(15*w-1)=0 := by
  constructor <;> grind

-- The two trace numerators are -(u-w)/4 and w/2, respectively.
-- Supply the moment equations in characteristic zero after cancellation.
theorem twoSigns (u w m p : R) (hu : 3*u=1) (hw : 15*w=1)
    (hm : 4*m=w-u) (hp : 2*p=w) :
    4*(15*m+1)=0 ∧ 30*p=1 := by
  constructor <;> grind

-- h = inverse(g). Set z = a^2, so the vector part has squared norm 1-z.
theorem paired (z : R) :
    15*z^2+10*z*(1-z)+3*(1-z)^2 = 3+4*z+8*z^2 := by grind

#print axioms joined
#print axioms moments
#print axioms twoSigns
#print axioms paired
end Flux
