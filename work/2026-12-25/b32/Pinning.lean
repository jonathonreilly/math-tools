/-
Algebraic implications for the block estimate. The geometry, conditioning
and path Poincare inequality are inputs, as specified in the tool entry.
-/
open Std Lean.Grind
namespace Pinning
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- x,y are displacements at the witness, w is the displacement at the
-- stronger rotation's axis by the other rotation.
theorem axis (x y w a : R) (hw : 0 ≤ w) (h : w ≤ x+y)
    (bad : x*x+y*y < a) : w*w < 2*a := by
  have first := OrderedRing.mul_le_mul_of_nonneg_left h hw
  have p : 0 ≤ x+y := by grind
  have second := OrderedRing.mul_le_mul_of_nonneg_right h p
  have last := OrderedRing.sq_nonneg (a := x-y)
  grind

-- The average-to-good-set inequality is applied pointwise, then summed.
theorem comparison (mean value : R) :
    mean*mean ≤ 2*(value*value + (value-mean)*(value-mean)) := by
  have := OrderedRing.sq_nonneg (a := mean-2*value)
  grind

-- M is full squared mass, A its constant component, V its variance,
-- H the good-site squared mass. F is 16*K*t and L the squared block scale.
theorem block (M A V H F L E : R) (split : M = V + A)
    (quarter : A ≤ 8*(H+V)) (control : H ≤ 8*F*E)
    (poincare : V ≤ L*E) : M ≤ (64*F + 9*L)*E := by
  grind

-- For a parity subset of n sites and a union over its bad subfamilies,
-- t >= 1 and k >= n/2 imply 2^n/(16*t)^k <= 2^(-n)/t^k.
theorem subsetCost (n k : Nat) (h : n ≤ 2*k) : 2^n * 2^n ≤ (16:Nat)^k := by
  rw [← Nat.pow_add, show (16:Nat) = 2^4 by decide, ← Nat.pow_mul]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem finiteMargin : 200 * 72 < 16^4 := by decide

#print axioms axis
#print axioms comparison
#print axioms block
#print axioms subsetCost
#print axioms finiteMargin
end Pinning
