import Init

open Std Lean.Grind Lean.Grind.OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- Scalar conclusions. Hypotheses explicitly separate the integral inequalities from their algebraic consequences. -/
namespace Comparisons

theorem weightedRank (n r a b u v s : R)
    (hn : 0 ≤ n) (hr : 0 ≤ r) (hu : r ≤ 1)
    (ha : a^2 ≤ 1) (hb : b^2 ≤ 1)
    (hx : u^2 = n - a^2) (hy : v^2 = n - b^2)
    (h : s^2 ≤ n * (a*b + r*u*v)) :
    s^2 ≤ n * (1 + (n-1)*r) := by
  have hc := sq_nonneg (a := a-b)
  have hd := mul_nonneg hr (sq_nonneg (a := u-v))
  have he := mul_nonneg (show 0 ≤ 1-r by grind) (show 0 ≤ 2-a^2-b^2 by grind)
  have hx' := congrArg (fun z : R => r*z) hx
  have hy' := congrArg (fun z : R => r*z) hy
  have hf : a*b + r*u*v ≤ 1+(n-1)*r := by grind
  have := mul_le_mul_of_nonneg_left hf hn
  grind

/-- For m repeated excited weights x, total mass at least one forces purity at most half. -/
theorem flatTail (m x : R) (hx : x ≤ 1) (hm : 1 ≤ m*x) :
    2*(1+m*x^2) ≤ (1+m*x)^2 := by
  have h₁ := mul_nonneg (show 0 ≤ m*x by grind) (show 0 ≤ 1-x by grind)
  have h₂ := mul_nonneg (show 0 ≤ m*x-1 by grind) (show 0 ≤ m*x+1 by grind)
  grind

/-- Powers of the half-refresh transition have weight 1/2^k, with no multiplicity ceiling. -/
theorem multiplicity (m r : R) (k : Nat) (hr : 2*r = 1) :
    (m*2^k)*r^k = m := by
  induction k with
  | zero => simp [Semiring.pow_zero, Semiring.mul_one]
  | succ k ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    have hu := congrArg (fun z : R => (m*2^k)*r^k*z) hr
    grind

theorem hingeMoments (a b c : R) (ha : 18*a = 1)
    (hb : 30*(2*b + 6*a^2) = 1)
    (hc : 70*(2*c + 30*b*a) = 1) :
    225*c - 60*b + 4*a < 0 := by
  have h₁ := congrArg (fun z : R => a*z) ha
  have h₂ := congrArg (fun z : R => b*z) ha
  grind

theorem energyToLoss (A c E : R) (ha : 0 ≤ A) (hb : A ≤ 1)
    (hc : 0 ≤ c) (h : 2*c*(1-A^2) ≤ E) :
    2*c*(1-A) ≤ E := by
  have := mul_nonneg (mul_nonneg hc ha) (show 0 ≤ 1-A by grind)
  grind

theorem rectangleBudget (d₁ d₂ d₃ d₄ : R)
    (h₁ : 1599*d₁ ≤ 1) (h₂ : 1599*d₂ ≤ 1)
    (h₃ : 1599*d₃ ≤ 1) (h₄ : 1599*d₄ ≤ 1) :
    100*(8*d₁+4*d₂+2*d₃+d₄) < 1 := by grind

#print axioms weightedRank
#print axioms flatTail
#print axioms multiplicity
#print axioms hingeMoments
#print axioms energyToLoss
#print axioms rectangleBudget
end Comparisons
