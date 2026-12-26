import Init

/-!
Scalar part of the observation test, in exact rational arithmetic.
N counts observed links across all four walls.
r is an upper bound on the oscillation of the posterior at each step.
The analytic derivation of these inputs is in rectangle-test.md.
-/
namespace Budget

-- Popoviciu's bound from a first moment and the chord bound on a second moment.
theorem variance (lo hi m s : Rat) (h : s ≤ (lo+hi)*m - lo*hi) :
    4*(s-m^2) ≤ (hi-lo)^2 := by
  have hs : 0 ≤ (2*m-lo-hi)^2 := Lean.Grind.OrderedRing.sq_nonneg
  have he : (hi-lo)^2 - 4*(s-m^2) =
      (2*m-lo-hi)^2 + 4*((lo+hi)*m-lo*hi-s) := by grind
  grind

-- The precondition is the local variance estimate at each reveal.
theorem refinement (v : Nat → Rat) (r : Rat)
    (h : ∀ i, 4*(v (i+1)-v i) ≤ r^2) (n : Nat) :
    4*(v n-v 0) ≤ (n : Rat)*r^2 := by
  induction n with
  | zero => grind
  | succ n ih =>
    have hi := h n
    have he : ((n+1 : Nat) : Rat)*r^2 = (n : Rat)*r^2 + r^2 := by grind
    grind

-- Coarse test plus residual allowance. Input 4*(vN-v0) ≤ N*(6βh)^2
-- and a chosen mesh with 10000*N*(6βh)^2 ≤ 12.
theorem one_shape (coarse full loss w : Rat)
    (hc : 3002*coarse ≤ 1) (hm : 4*(full-coarse) ≤ w)
    (hw : 10000*w ≤ 12) (hl : loss ≤ full) : 1501*loss ≤ 1 := by
  grind

-- If J ≤ loss/(1-loss), the uniform threshold gives J ≤ 1/1500.
theorem log_budget (loss J : Rat)
    (h : 1501*loss ≤ 1) (hg : J*(1-loss) ≤ loss) :
    1500*J ≤ 1 := by
  apply Classical.byContradiction
  intro hbad
  have h1 : 0 < 1500*J-1 := by grind
  have h2 : 0 < 1-loss := by grind
  have h3 := Lean.Grind.OrderedRing.mul_pos h1 h2
  have he : (1500*J-1)*(1-loss) = 1500*(J*(1-loss)) - 1 + loss := by grind
  grind

theorem four_shapes (a b c d : Rat)
    (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1) (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

-- For a geometric transfer spectrum with ratio 1/1024 over one period,
-- the first rectangle by itself is already too expensive.
theorem geometric_mode (purity : Rat) (h : 1025*purity = 1023) :
    1 < 100 * 8 * (1 - purity) := by grind

#print axioms variance
#print axioms refinement
#print axioms one_shape
#print axioms log_budget
#print axioms four_shapes
#print axioms geometric_mode
end Budget
