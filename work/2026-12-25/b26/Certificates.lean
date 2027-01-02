import Std
set_option autoImplicit false

-- 06703, section 2. Write r for sqrt 2, q = r - 1. Clear denominators.
theorem smallMultiplier {R : Type} [Lean.Grind.CommRing R]
    (r t : R) (hr : r*r = 2) :
    (1+(r-1)*t+t^2)^2 - t^2*(r+1)^2 - (1-t)^2 =
    t*(1-t)^2*(2*r+t) := by
  grind

theorem largeMultiplier {R : Type} [Lean.Grind.CommRing R]
    (r t : R) (hr : r*r = 2) :
    (r-1)*(2*t+(r-1))*(1+(r-1)*t+t^2)^2 -
      (r*(1+(r-1)*t+t^2)-1)^2 =
    t*(1-t)^2*((6*r-8)+(9-6*r)*t+(2*r-2)*t^2) := by
  grind

#print axioms smallMultiplier
#print axioms largeMultiplier
