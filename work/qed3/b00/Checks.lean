import Init

/- Standalone polynomial checks, independent of the projects. -/
open Lean.Grind

namespace Checks
variable {R : Type} [CommRing R]

/-- Compare site potentials after multiplying their difference by eight.
    g is the squared fine charge times the squared scalar mass.
    r and z are squared radii. d is the shifted model's counterterm. -/
theorem retuning (x g r z d : R) :
    g*(x-r)^2 + (4*d + 2*g*(r-z))*x - (g*(x-z)^2 + 4*d*x)
      = g*(r^2-z^2) := by grind

/-- Two integrations by parts. The variables a,b,c,d are the successive
    derivatives of V, h the Gaussian variance, u the transverse score,
    w its derivative, and r the mixed third derivative. -/
theorem fourth (x h a b c d q u w r s : R) :
    let p := x^3 + (3*h-6*q)*x - (x^2+5*h-6*q)*a - x*b - c
              + 3*a*b + x*a^2 - a^3
    let dp := h*(3*x^2+3*h-6*q-2*x*a-b+a^2)
              + b*(-(x^2+5*h-6*q)+3*b+2*x*a-3*a^2)
              + c*(-x+3*a) - d
    let t := b+q-h-s
    let rem := 6*(q-h)*(s-a^2)+6*s*b-3*s^2+4*a*c-6*a^2*b
    x^4-6*q*x^2+3*q^2 =
      p*(x+a)-dp + (-12*(t+u))*u + 12*(r+w)
      + 3*(t+2*u)^2 + a^4 - 12*r - 12*w - d + rem := by
  dsimp
  grind

/-- Exact comparison of a field-cost budget on D and 2D. -/
theorem volumeCancellation (n b e f : R) :
    16*(n^4*b + e) - ((2*n)^4*b + f) = 16*e - f := by grind

#print axioms retuning
#print axioms fourth
#print axioms volumeCancellation
end Checks
