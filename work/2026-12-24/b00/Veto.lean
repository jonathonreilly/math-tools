import Init
open Std Lean.Grind
namespace WilsonTests
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Denominator-cleared deficit of the SU(2) kernel with eigenvalues 1, 1/8 (four times).
theorem residual : ((8^2+4)^2 - (8^4+4) : Nat) * 1156 = 131*(8^2+4)^2 := by decide

-- At m = t/(t+2), multiply the Riccati derivative difference by (t+2)^2.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem riccati (t : R) : (t+2)^2-(t+2)-t^2-2 = 3*t := by grind

theorem numeric :
    (8^5 > 128*3^5 : Prop) ∧ (8*100 < 128^2 : Prop) ∧
    (8 < 3^2 : Prop) ∧ (162*100 ≤ 164*99 : Prop) := by decide

-- On the core, pair mass ≥ 1/162 and total mass ≥ 99/100.
-- Off the core more than 1/4 of the axes are bad and the conditional tail is ≤ 1/64.
theorem random_axis (M B E : R) (he : 0 ≤ E)
    (core : 99*M ≤ 162*100*E) (tail : 8*B ≤ 64*E+(M+B)) :
    M+B ≤ 200*E := by grind

-- Witness: if b ≤ p ≤ 1-b, the two-block lower bound is monotone from b.
theorem witness (b p : R) (h1 : b ≤ p) (h2 : p ≤ 1-b) :
    2*b*(1-b) ≤ 2*p*(1-p) := by
  have h3 : 0 ≤ p-b := by grind
  have h4 : 0 ≤ 1-b-p := by grind
  have := OrderedRing.mul_nonneg h3 h4
  grind

#print axioms residual
#print axioms riccati
#print axioms numeric
#print axioms random_axis
#print axioms witness
end WilsonTests
