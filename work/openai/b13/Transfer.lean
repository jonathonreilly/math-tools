import Std

/- Algebraic certificates for the Gaussian entropy test.
   No analytic estimates or lattice identities are built into these declarations. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Transfer
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- The square roots of two affine endpoints are x and y, the interior value z.
-- This is strict convexity of the reciprocal square root, denominators cleared.
theorem chord {x y z t : R} (hx : 0 < x) (hxy : x < y) (hz : 0 < z)
    (ht : 0 < t) (ht' : t < 1)
    (h : z^2 = t * x^2 + (1-t) * y^2) :
    x*y < z * (t*y + (1-t)*x) := by
  have h₁ := mul_pos (mul_pos ht (show 0 < 1-t by grind))
    (sq_pos (show y-x ≠ 0 by grind))
  have h₂ : (t*x + (1-t)*y)^2 < z^2 := by grind
  have h₃ : t*x + (1-t)*y < z := by
    apply Classical.byContradiction
    intro hn
    have a := mul_le_mul_of_nonneg_right (show z ≤ t*x+(1-t)*y by grind)
      (show 0 ≤ z by grind)
    have b := mul_le_mul_of_nonneg_left (show z ≤ t*x+(1-t)*y by grind)
      (show 0 ≤ t*x+(1-t)*y by grind)
    grind
  have hy : 0 < y := by grind
  have h₄ := mul_pos ht hy
  have h₅ := mul_pos (show 0 < 1-t by grind) hx
  have h₆ := mul_lt_mul_of_pos_right h₃ (show 0 < t*y+(1-t)*x by grind)
  grind

-- y = sqrt(1+u). This bounds the entropy increment for one merge.
theorem merge {y u : R} (hy : 0 < y) (h : y^2 = 1 + u) :
    2*(y-1) ≤ u*y := by
  have h₁ := mul_nonneg (sq_nonneg (a := y-1)) (show 0 ≤ y+2 by grind)
  have h₂ : y^2*y = (1+u)*y := congrArg (· * y) h
  grind

-- l = log 2 and m = log 3. Premises are elementary series enclosures.
theorem constants {l m c : R} (hl : 81*l ≥ 56) (hu : 36*l ≤ 25)
    (hm : 240*m ≥ 263) (hc : c = 2*(1-l)) :
    11 ≤ 18*c ∧ 3*c ≤ 2 ∧ 2*c ≤ 3*m-2 := by
  grind

-- Uniform ranks n and n+2. J,K are the two information values.
theorem rankStep {n c J K : R} (hn : 2 ≤ n) (hc : 3*c ≤ 2)
    (base : (n-1)*c ≤ n*J) (inc : 2 ≤ (n+1)*(n+2)*(K-J)) :
    (n+1)*c ≤ (n+2)*K := by
  have h₁ := mul_le_mul_of_nonneg_left base
    (mul_nonneg (show 0 ≤ n+1 by grind) (show 0 ≤ n+2 by grind))
  have h₂ := mul_le_mul_of_nonneg_left inc (show 0 ≤ n by grind)
  have h₃ := mul_le_mul_of_nonneg_left hc (show 0 ≤ n+1 by grind)
  apply Classical.byContradiction
  intro hn'
  have h₄ := mul_lt_mul_of_pos_left (show (n+2)*K < (n+1)*c by grind)
    (mul_pos (show 0 < n by grind) (show 0 < n+1 by grind))
  grind

-- At each binary split a,b the scaled cost d is paid by the loss in mass squared.
-- A leaf must include all remaining information.
inductive Budget (R : Type) [CommRing R] [LE R] : R → R → Prop
  | leaf (m r : R) (h : r ≤ m^2) : Budget R m r
  | split {a b x y d : R} (left : Budget R a x) (right : Budget R b y)
      (h : d ≤ 2*a*b) : Budget R (a+b) (x+y+d)

theorem account {m r : R} (h : Budget R m r) : r ≤ m^2 := by
  induction h with
  | leaf _ _ h => exact h
  | split _ _ _ ih₁ ih₂ => grind

theorem column {I c d h : R} (hc : 11 ≤ 18*c) (hd : 0 ≤ d)
    (ent : c*d ≤ I) (cost : 2500*I ≤ 1)
    (hh : 0 ≤ h) (logBound : (1-d)*h ≤ d) :
    1501*d ≤ 1 ∧ 1500*h ≤ 1 := by
  have h₁ := mul_le_mul_of_nonneg_right hc hd
  have h₂ : 1501*d ≤ 1 := by grind
  have h₃ := mul_le_mul_of_nonneg_right h₂ hh
  grind

theorem box {a b c d : R} (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a + 4*b + 2*c + d) ≤ 1 := by
  grind

#print axioms chord
#print axioms merge
#print axioms constants
#print axioms rankStep
#print axioms account
#print axioms column
#print axioms box
end Transfer
