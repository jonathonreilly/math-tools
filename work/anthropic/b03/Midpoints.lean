import Init
open Std Lean.Grind

/- All quantities are scalars. The probability model and the transfer operator
   are hypotheses in the written argument. No floating point or native decisions. -/
namespace Midpoints
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- x is the squared eigenvalue, c the sum of the six pair covariances.
    cs is Cauchy-Schwarz against the centred terminal value. -/
theorem four (x c ρ : R) (hx : 0 ≤ x) (lt : x < 1)
    (cs : 16 * x * (1-x)^2 ≤ (4 * (1-x) + 2*c) * (1-x^2))
    (cross : c ≤ 6*ρ*(1-x)) :
    4*x ≤ (1+3*ρ)*(1+x) := by
  have pos : 0 < 1-x := by grind
  have sq : 0 < (1-x)^2 := OrderedRing.sq_pos (by grind)
  have n : 0 ≤ 1-x^2 := by
    have := OrderedRing.mul_nonneg (a:=1-x) (b:=1+x) (by grind) (by grind)
    grind
  have step := OrderedRing.mul_le_mul_of_nonneg_right cross n
  apply Classical.byContradiction
  intro h
  have := OrderedRing.mul_pos (a:=4*x-(1+3*ρ)*(1+x)) (b:=(1-x)^2) (by grind) sq
  grind

theorem exactCase (x : R) (h : 4*x ≤ (1+3*0)*(1+x)) : 3*x ≤ 1 := by grind

theorem noisyCase (x ρ : R) (hx : 0 ≤ x) (hρ : 9*ρ ≤ 1)
    (h : 4*x ≤ (1+3*ρ)*(1+x)) : 2*x ≤ 1 := by
  have := OrderedRing.mul_le_mul_of_nonneg_right hρ (show 0 ≤ 1+x by grind)
  grind

/- If A is the starting conditional variance, B the two-end conditional
   variance, jensen expresses projection of the sum onto the endpoints. -/
theorem bridgeNecessary (A B c : R)
    (jensen : 16*(A-B) ≤ 4*A+2*c) (h : 9*c ≤ 6*A) :
    2*A ≤ 3*B := by grind

/-- Projecting onto the terminal value gives A ≥ (1+x)B.
    Here the inequality is expressed as the nonnegative squared residual
    E[((1+x)W - λ V)^2], with x = λ² and E[V²] = A(1+x). -/
theorem projection (x A B : R) (hx : 0 ≤ x)
    (res : 0 ≤ (1+x)^2*(A-B) - 2*(1+x)*x*A + x*A*(1+x)) :
    (1+x)*B ≤ A := by
  apply Classical.byContradiction
  intro h
  have := OrderedRing.mul_pos (a:=1+x) (b:=(1+x)*B-A) (by grind) (by grind)
  grind

theorem bridgeSufficient (x A B : R) (hx : 0 ≤ x) (pos : 0 < A)
    (pr : (1+x)*B ≤ A) (b : 2*A ≤ 3*B) : 2*x ≤ 1 := by
  have mul := OrderedRing.mul_le_mul_of_nonneg_left b (show 0 ≤ 1+x by grind)
  apply Classical.byContradiction
  intro h
  have := OrderedRing.mul_pos (a:=2*x-1) (b:=A) (by grind) pos
  grind

/- For the polarity example, an upper bound on B is 4*(1 - h/d)
   with h/d the probability of two pure transitions and unequal endpoints.
   These are exact natural-number comparisons after clearing denominators. -/
theorem polarityConstants :
    let q : Nat := 4096
    let n := q*q+q+1
    let d := q+1
    let den := (d+128)^2*d
    64^2 = q ∧ 20*192 < d+128 ∧
      16*(den-q^3) < den ∧
      10*399*(n-1) > 9*400*n := by decide

theorem polarityObstruction (A B : R) (a : 9 < 10*A) (b : 4*B < 1) :
    2*B < A := by grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem rectangular (z0 z1 z2 z3 z4 : R) :
    16*z0-z4 = 8*(2*z0-z1)+4*(2*z1-z2)+2*(2*z2-z3)+(2*z3-z4) := by grind

theorem cost (y0 y1 y2 y3 : R)
    (a : 1500*y0 ≤ 1) (b : 1500*y1 ≤ 1)
    (c : 1500*y2 ≤ 1) (d : 1500*y3 ≤ 1) :
    100*(8*y0+4*y1+2*y2+y3) ≤ 1 := by grind

theorem margins : 3000 * 2 ≤ (3:Nat)^8 ∧ 3000 * 2 ≤ (2:Nat)^13 := by decide

#print axioms four
#print axioms exactCase
#print axioms noisyCase
#print axioms bridgeNecessary
#print axioms projection
#print axioms bridgeSufficient
#print axioms polarityConstants
#print axioms polarityObstruction
#print axioms rectangular
#print axioms cost
#print axioms margins
end Midpoints
