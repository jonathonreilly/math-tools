import Init

/- In the spherical square completion, multiply the potential by
   40^2 sin^2(theta). z = cos(theta), X = r sin^2(theta), A = 40a,
   B = 40b. This checks polynomial identities, not the integration.
   The polynomial identities hold over Z and by substitution over Q
   after clearing denominators. -/
namespace Tilt

def residual (A B d z X : Int) : Int :=
  40*A - 40*B*z*X - (A*z+B*X)^2 - 40*(2*z-X)*(A*z+B*X) +
    3200 + 1600*d*z*X

theorem angular (z X : Int) :
    residual 20 5 0 z X = 2000*(1-z^2) + 2000 + 175*X^2 := by
  unfold residual
  grind

theorem radial (z X : Int) :
    residual 20 15 1 z X = 2000*(1-z^2) + 2000 + 375*X^2 := by
  unfold residual
  grind

theorem angularSmall (z X : Int) :
    residual 40 8 0 z X = 4800*(1-z^2) + 256*X^2 := by
  unfold residual
  grind

theorem radialSmall (z X : Int) :
    residual 40 16 1 z X = 4800*(1-z^2) + 384*X^2 := by
  unfold residual
  grind

#print axioms angular
#print axioms radial
#print axioms angularSmall
#print axioms radialSmall
end Tilt
