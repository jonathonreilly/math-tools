import Std
-- Polynomial identities, valid componentwise in an orthonormal frame.
theorem split_flux {R : Type} [Lean.Grind.CommRing R] (v b u w : R) :
    2 * v * (u*u + w*w) + 4 * b * u * w =
    (v+b)*(u+w)*(u+w) + (v-b)*(u-w)*(u-w) := by
  grind

-- Normal motion on the model collar rho=1-r, rho'=c*rho.
-- Test the two choices of sign on a positive-speed front.
theorem speed_sign (c r : Int) (hc : 0 < c) (hr : 0 < r) :
    ∀ v : Int, -v = c*r → v < 0 ∧ v ≠ -(-(c*r)) := by
  intro v h
  have := Int.mul_pos hc hr
  omega
#print axioms split_flux
#print axioms speed_sign
