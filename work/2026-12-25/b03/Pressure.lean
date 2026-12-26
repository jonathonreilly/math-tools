import Init

/- Algebra used after the analytic estimates for the SU(2) grid test.
   No integration, geometry, or claim about the mass gap is encoded here. -/
namespace Pressure
open Std Lean.Grind Lean.Grind.OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- y is E(1-X^2), w is Var(X), c is Cov(X,1-X^2).
theorem radial (x y w c : R) (hx : 0 ≤ x)
    (moment : 3 ≤ (4+x)*y) (deriv : 3*w = y + x*c) (cov : -2*w ≤ c) :
    3 ≤ (4+x)*(3+2*x)*w := by
  have h := mul_le_mul_of_nonneg_left cov hx
  have hy : y ≤ (3+2*x)*w := by grind
  have h4 : 0 ≤ 4+x := by grind
  have hz := mul_le_mul_of_nonneg_left hy h4
  grind

-- S is the sum of squared staple norms in expectation, V the volume,
-- W is beta squared times the variance of the total trace action.
theorem curvature (V S W : R) (hv : 0 ≤ V)
    (staples : 4*V ≤ 6561*S) (classes : 3*S ≤ 19*150*W) :
    V ≤ 1600000*W := by
  grind

-- For a cell of length h let dg, dh be increments of the two
-- convex functions and g, j their respective left and right slopes.
theorem cell (A V h dg dh g j : R)
    (lower : V*h^2 ≤ 2*A*(dg-h*g))
    (upper : V*h^2 ≤ 2*A*(h*j-dh)) :
    V*h^2 ≤ A*((dg-dh) - h*(g-j)) := by
  grind

-- Arbitrary positive widths can be used. The proof only needs the
-- one-cell estimate. n, length, error accumulate over the partition.
inductive Ledger (A V : R) : R → R → R → Prop where
  | empty : Ledger A V 0 0 0
  | step {n l e h r : R} : Ledger A V n l e →
      V*h^2 ≤ A*r → Ledger A V (n+1) (l+h) (e+r)

theorem supporting {A V n l e : R} (p : Ledger A V n l e)
    (hv : 0 ≤ V) (z : R) : V*(2*z*l-n*z^2) ≤ A*e := by
  induction p with
  | empty => grind
  | @step n l e h r _ cellbound ih =>
    have hs := mul_nonneg hv (sq_nonneg (a := h-z))
    grind

theorem grid {A V n l e : R} (p : Ledger A V n l e)
    (hv : 0 ≤ V) (hn : 0 ≤ n) (z : R) (mean : n*z = l) :
    V*l^2 ≤ n*A*e := by
  have hs := mul_le_mul_of_nonneg_left (supporting p hv z) hn
  subst l
  grind

#print axioms radial
#print axioms curvature
#print axioms cell
#print axioms supporting
#print axioms grid
end Pressure
