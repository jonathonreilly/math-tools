import Std
open Std Lean.Grind Lean.Grind.OrderedRing

/- Scalar part of the two-copy trace test. No spectral assumptions are hidden
   here. The hypothesis 'step' is the finite-prefix comparison. -/
namespace TraceTest
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem barrier (x : Nat → R) (r b e : R) (hb : 0 ≤ b) (he : 0 ≤ e)
    (limit : r + b * ((1+e)*(1+e)) ≤ e)
    (zero : x 0 = 0) (pos : ∀ n, 0 ≤ x n)
    (step : ∀ n, x (n+1) ≤ r + b * ((1+x n)*(1+x n))) :
    ∀ n, x n ≤ e := by
  intro n
  induction n with
  | zero => rw [zero]; exact he
  | succ n ih =>
    have h : 1+x n ≤ 1+e := by grind
    have p := pos n
    have h1 := mul_le_mul_of_nonneg_left h (show 0 ≤ 1+x n by grind)
    have h2 := mul_le_mul_of_nonneg_right h (show 0 ≤ 1+e by grind)
    have sq : (1+x n)*(1+x n) ≤ (1+e)*(1+e) := by grind
    have h3 := mul_le_mul_of_nonneg_left sq hb
    have hs := step n
    grind

theorem cost (r b e : R) (hr : 0 ≤ r) (hb : 0 ≤ b)
    (small : 3003 * (r+b) ≤ 1) (unit : 3000 * e = 1) :
    r + b * ((1+e)*(1+e)) ≤ e := by
  have he : 0 ≤ e := by grind
  have h1 := mul_le_mul_of_nonneg_left (show 3000*e ≤ 1 by grind) he
  have h2 : 3000 * ((1+e)*(1+e)) ≤ 3003 := by grind
  have h3 := mul_le_mul_of_nonneg_left h2 hb
  grind

theorem four (a b c d : R) (ha : 3000*a ≤ 2) (hb : 3000*b ≤ 2)
    (hc : 3000*c ≤ 2) (hd : 3000*d ≤ 2) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

#print axioms barrier
#print axioms cost
#print axioms four
end TraceTest
