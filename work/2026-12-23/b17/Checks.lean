import Init
set_option Elab.async false

/- Algebra only. The score has first been scaled by r, then translated
   into [0, r+x] with x the absolute axial coordinate. F and S denote
   its first and second moments. The support gives S ≤ (r+x)F. -/
open Std Lean.Grind

namespace Batch17
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem varianceBound {D F S : R} (hs : S ≤ D*F) :
    4*(S-F^2) ≤ D^2 := by
  have h := OrderedRing.sq_nonneg (a := D-2*F)
  grind

theorem cellCurvature {r x F S H : R}
    (hc : r^2+x^2 = 1) (hs : S ≤ (r+x)*F)
    (hh : 1+x^2-r^2*(S-F^2) ≤ r^4*H) :
    1+3*x^2 ≤ 2*r^4*H := by
  have hv := varianceBound hs
  have h := OrderedRing.sq_nonneg (a := r-x)
  have hd : 4*(S-F^2) ≤ 2 := by grind
  have hb := OrderedRing.mul_le_mul_of_nonneg_left hd
    (OrderedRing.sq_nonneg (a := r))
  grind

/- The scalar contrast is h and b = sqrt (1 - h^2). -/
theorem contrast {h b : R} (hb : 0 ≤ b) (hb' : b ≤ 1)
    (hc : b^2+h^2 = 1) : h^2 ≤ 2*(1-b) ∧ 1-b ≤ h^2 := by
  have h₁ := OrderedRing.sq_nonneg (a := 1-b)
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_left hb' hb
  grind

/- With the analytic variance estimate as input, both the rejection
   test and the sufficient test survive recombination. -/
theorem localBounds {loss angular scalar between within energy : R}
    (ha : loss = angular + scalar)
    (hv : between + within ≤ 2*scalar)
    (hu : scalar ≤ between + within)
    (hw : 0 ≤ within) (he : within ≤ energy) :
    2*angular + between ≤ 2*loss ∧ loss ≤ angular + between + energy := by
  grind

/- For a point added to a spectral measure, each pair contains one
   polynomial coefficient and the value of that basis vector at the atom. -/
def gram : List (R × R) → R × R × R
  | [] => (0, 0, 0)
  | (u,v) :: xs =>
    let g := gram xs
    (g.1 + u^2, g.2.1 + v^2, g.2.2 + u*v)

theorem linearSquare (xs : List (R × R)) (a b : R) :
    0 ≤ a^2 * (gram xs).2.1 + b^2 * (gram xs).1 - 2*a*b*(gram xs).2.2 := by
  induction xs with
  | nil => simp only [gram]; grind
  | cons pair xs ih =>
    obtain ⟨u, v⟩ := pair
    have h := OrderedRing.sq_nonneg (a := a*v - b*u)
    simp only [gram]
    grind

theorem finiteGram (xs : List (R × R)) :
    (gram xs).2.2 ^ 2 ≤ (gram xs).1 * (gram xs).2.1 := by
  induction xs with
  | nil => simp only [gram]; grind
  | cons pair xs ih =>
    obtain ⟨u, v⟩ := pair
    have h := linearSquare xs u v
    simp only [gram]
    grind

/- The cleared concentration bound is attained for coefficients equal
   to evaluations, when all three sums are the same. -/
theorem pointBound {η U V W : R} (hη : 0 ≤ η) (hη' : η ≤ 1)
    (h : W^2 ≤ U*V) :
    (η*W^2)*((1-η)+η*V) ≤ (η*V)*((1-η)*U+η*W^2) := by
  have hp : 0 ≤ 1-η := by grind
  have hc := OrderedRing.mul_le_mul_of_nonneg_left h
    (OrderedRing.mul_nonneg hη hp)
  grind

/- L is the upper estimate on -log R. -/
theorem oneStep {B A L : R} (h : 3002*B ≤ 1)
    (ha : 1-A ≤ 2*B) (hl : L*A ≤ 1-A) :
    1500*L ≤ 1 := by
  by_cases hn : L ≤ 0
  · grind
  have hr : 1500 ≤ 1501*A := by grind
  have hL : 0 ≤ L := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hr hL
  grind

theorem fourSteps {a b c d : R}
    (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem telescope (w x y z u : R) :
    8*(2*w-x)+4*(2*x-y)+2*(2*y-z)+(2*z-u) = 16*w-u := by grind

#print axioms varianceBound
#print axioms cellCurvature
#print axioms contrast
#print axioms localBounds
#print axioms linearSquare
#print axioms finiteGram
#print axioms pointBound
#print axioms oneStep
#print axioms fourSteps
#print axioms telescope
end Batch17
