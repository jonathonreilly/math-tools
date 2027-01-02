import Std
open Std Lean.Grind

/- These algebraic checks are deliberately independent of probability and calculus.
   The heat derivatives, common mean, and analytic cost inequality are inputs. -/

section Algebra
variable {R : Type} [CommRing R]

-- Twice the common drift cancellation, component by component.
theorem cancelDrift (u v a b : R) :
    2 * (-a*u + b*v) + (a-b)*(u+v) = -(a+b)*(u-v) := by grind

-- Eight times the local derivative of the square-root likelihood product,
-- after clearing the two log-likelihood normalizers.
theorem geometricDrift (u v : R) :
    - (2*(u*u+v*v)) + (u+v)*(u+v) = -(u-v)*(u-v) := by grind

-- Scalar Gaussian check. With r=1+a*t and s=1+b*t, the difference of
-- posterior variances has the constant numerator a-b.
theorem scalarHessian (a b t : R) :
    a*(1+b*t) - b*(1+a*t) = a-b := by grind

-- Gram rotation/conjugate product in the arithmetic descent.
theorem descentProduct (a b c u v w r s t : R)
    (hr : r*r = a*b+u) (hs : s*s = a*c+v) (ht : t*t = b*c+w) :
    let k := w*a+v*b+u*c
    let e := 2*a*b*c + k
    (e - 2*r*s*t)*(e + 2*r*s*t)
       = k*k - 4*(a*b*v*w + a*c*u*w + b*c*u*v + u*v*w) := by
  dsimp
  have h : (r*r)*(s*s)*(t*t) = (a*b+u)*(a*c+v)*(b*c+w) := by rw [hr, hs, ht]
  grind

-- The two updated square predicates, without a positivity assumption on twists.
theorem descentSquares (a b c u v w r s t : R)
    (hr : r*r = a*b+u) (hs : s*s = a*c+v) (ht : t*t = b*c+w) :
    let e := 2*a*b*c + w*a+v*b+u*c - 2*r*s*t
    (r*s-a*t)*(r*s-a*t) = a*e+u*v ∧
    (r*t-b*s)*(r*t-b*s) = b*e+u*w := by
  dsimp
  have h : (r*r)*(s*s) = (a*b+u)*(a*c+v) := by rw [hr, hs]
  have k : (r*r)*(t*t) = (a*b+u)*(b*c+w) := by rw [hr, ht]
  grind
end Algebra

section Budget
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
         [IsLinearOrder R] [OrderedRing R]

-- Scaled conditions: loss = 1 - ratio. No division in the statements.
theorem ratioThreshold (loss cost ratio : R) (h : loss = 1-ratio)
    (he : 4*loss ≤ cost) (hc : 1501*cost ≤ 4) :
    1501*ratio ≥ 1500 := by grind

theorem pressureSum (z0 z1 z2 z3 z4 : R)
    (a : 1500*(2*z0-z1) ≤ 1) (b : 1500*(2*z1-z2) ≤ 1)
    (c : 1500*(2*z2-z3) ≤ 1) (d : 1500*(2*z3-z4) ≤ 1) :
    100*(16*z0-z4) ≤ 1 := by grind
end Budget

#print axioms cancelDrift
#print axioms geometricDrift
#print axioms scalarHessian
#print axioms descentProduct
#print axioms descentSquares
#print axioms ratioThreshold
#print axioms pressureSum
