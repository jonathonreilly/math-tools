import Init

/- Scalar part of the five-matching comparison. Multiplication by
   denominators is explicit. No analytic or Wilson hypotheses are hidden. -/
open Std Lean.Grind
namespace Matching
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem tangent (a x : R) :
    1280*a^3*x ≤ 625*x^4 + 768*a^4 := by
  have hs : 0 ≤ (5*x+4*a)^2 + 32*a^2 := by
    have : 0 ≤ (5*x+4*a)^2 := OrderedRing.sq_nonneg
    have : 0 ≤ a^2 := OrderedRing.sq_nonneg
    grind
  have h := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := 5*x-4*a)) hs
  have e : (5*x-4*a)^2 * ((5*x+4*a)^2 + 32*a^2) =
        625*x^4 + 768*a^4 - 1280*a^3*x := by grind
  rw [e] at h
  exact OrderedAdd.sub_nonneg_iff.mp h

theorem frame (a x y z u v : R) (ha : 0 ≤ a)
    (cover : 4*a ≤ x+y+z+u+v) :
    256*a^4 ≤ 125*(x^4+y^4+z^4+u^4+v^4) := by
  have h1 := tangent a x
  have h2 := tangent a y
  have h3 := tangent a z
  have h4 := tangent a u
  have h5 := tangent a v
  have hc : 0 ≤ a^3 := by
    have h := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := a)) ha
    rw [show a^2*a = a^3 by grind] at h
    exact h
  have h := OrderedRing.mul_le_mul_of_nonneg_left cover hc
  grind

theorem budget (B N S V : R)
    (frameBound : 256*N ≤ 125*B)
    (identity : S = V+2*N)
    (test : 187625*B ≤ 128*S) : 1500*S ≤ 1501*V := by
  grind

theorem four (a b c d : R)
    (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

#print axioms tangent
#print axioms frame
#print axioms budget
#print axioms four
end Matching

namespace Matching
def flip (i x : Fin 5) : Fin 5 := i+i-x

-- Starting from i, alternate the two involutions. The last point
-- is the singleton of j. The five vertices have no repetitions.
def pathOK (i j : Fin 5) : Prop :=
  let a := flip j i
  let b := flip i a
  let c := flip j b
  let d := flip i c
  flip i i = i ∧ flip j j = j ∧ d = j ∧
  i ≠ a ∧ i ≠ b ∧ i ≠ c ∧ i ≠ d ∧
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

set_option maxRecDepth 4000 in
theorem paths : ∀ i j : Fin 5, i ≠ j → pathOK i j := by
  unfold pathOK
  decide

theorem symmetric : ∀ i x : Fin 5, flip i (flip i x) = x := by decide
#print axioms paths
#print axioms symmetric
end Matching
