import Std
open Std Lean.Grind
namespace GlobalPurity
variable {R : Type} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- p is the squared norm of a minimizing state H, b is the squared
-- norm of another state C, and s is their Hilbert-Schmidt inner product.
theorem normal (p b s : R)
    (opt : ∀ l t : R, 0 ≤ l → 0 < t →
      p*(l+t)^2 ≤ l^2*p+2*l*t*s+t^2*b) : p ≤ s := by
  have hb : p ≤ b := by
    have := opt 0 1 (by grind) (by grind)
    grind
  apply Classical.byContradiction
  intro hn
  have hpos : 0 < p-s := by grind
  have h1 := opt (b-p+1) (p-s) (by grind) hpos
  have h2 := OrderedRing.mul_pos (OrderedRing.mul_pos hpos hpos)
    (show 0 < b-p+2 by grind)
  grind

-- No exact minimizer is required to use a proposed witness H.
theorem certificate (a b s h Z : R) (hz : 0 < Z)
    (sqdist : 0 ≤ a+b-2*s) (score : 0 ≤ Z*(2*s-a-h)) : h ≤ b := by
  apply Classical.byContradiction
  intro hn
  have := OrderedRing.mul_pos hz (show 0 < a+h-2*s by grind)
  grind

-- If f,g are unnormalized moment vectors of masses A,B, using raw
-- coefficients u*B,v*A gives normalized coefficients u,v.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem mixture (f g A B u v x y : R) (hf : f = A*x) (hg : g = B*y) :
    (u*B*f+v*A*g)*(u+v) = (u*x+v*y)*(u*B*A+v*A*B) := by
  subst f
  subst g
  grind

-- Purity of two orthogonal columns, weights r and z. Witness = first projector.
theorem rare (r z : R) (hr : 4096 ≤ r) (hz : z ≤ 1) :
    1095 ≤ 2*1501*r-(1501+1500)*(r+z) := by grind

theorem interior (r : R) :
    2*(r^2+4)-(r+2)^2=(r-2)^2 ∧ 0 ≤ 2*(r^2+4)-(r+2)^2 := by
  have := OrderedRing.sq_nonneg (a:=r-2)
  grind

#print axioms normal
#print axioms certificate
#print axioms mixture
#print axioms rare
#print axioms interior
end GlobalPurity
