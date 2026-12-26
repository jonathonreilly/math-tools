import Init

/- Polynomial checks for the conditional axis test. Integer coordinates allow
   any common scaling. No probability or Wilson-law assumptions enter here. -/
namespace Axis

-- Norm product minus <q r, r q> = twice squared area.
-- q=(a,x,y,z), r=(b,u,v,w). The two vector parts differ by twice the cross product.
theorem commutatorCost (a x y z b u v w : Int) :
    (a^2+x^2+y^2+z^2)*(b^2+u^2+v^2+w^2)
    - ((a*b-x*u-y*v-z*w)^2
      + (a*u+b*x+(y*w-z*v))*(a*u+b*x-(y*w-z*v))
      + (a*v+b*y+(z*u-x*w))*(a*v+b*y-(z*u-x*w))
      + (a*w+b*z+(x*v-y*u))*(a*w+b*z-(x*v-y*u))) =
    2*((x^2+y^2+z^2)*(u^2+v^2+w^2) - (x*u+y*v+z*w)^2) := by
  grind

-- A is a refined conditional second moment, B its conditional parent.
-- Subtract twice the parent pairing with A-B before averaging.
theorem conditionalSquare (a b c d e f g h i j k l : Int)
    (tr : a+b+c = g+h+i) :
    ((g+h+i)^2-(g^2+h^2+i^2+2*(j^2+k^2+l^2)))
    - ((a+b+c)^2-(a^2+b^2+c^2+2*(d^2+e^2+f^2)))
    - 2*(g*(a-g)+h*(b-h)+i*(c-i)+2*(j*(d-j)+k*(e-k)+l*(f-l))) =
    (a-g)^2+(b-h)^2+(c-i)^2+2*((d-j)^2+(e-k)^2+(f-l)^2) := by
  rw [tr]
  grind

-- Cost goes to zero for a genuine commuting pair, including opposite axes.
theorem parallel (x y z t : Int) :
    (x^2+y^2+z^2)*((t*x)^2+(t*y)^2+(t*z)^2) -
    (x*(t*x)+y*(t*y)+z*(t*z))^2 = 0 := by
  grind

-- Two-state calibration, with common denominator N. Endpoints have
-- amplitudes a/N and b/N, normalized by a^2+b^2 = 2 N^2.
-- rho=(a^2-b^2)/(2 N^2), t=1-((a+b)/(2 N))^2.
-- 4t-rho^2=(1-ab/N^2)^2, so the factor 4 is approached at small bias.
theorem twoState (a b N : Int) (h : a^2+b^2 = 2*N^2) :
    4*N^2*(4*N^2-(a+b)^2) - (a^2-b^2)^2 = 4*(N^2-a*b)^2 := by
  grind

#print axioms commutatorCost
#print axioms conditionalSquare
#print axioms parallel
#print axioms twoState
end Axis
