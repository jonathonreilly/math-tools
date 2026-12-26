import Std

/- Algebra for the proposed transfer test. All analytic inputs remain hypotheses. -/
open Std Lean.Grind
namespace TransferChecks
variable {R : Type} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- Squared separation at a fixed threshold controls both distances on a crossing.
theorem crossing (x y b : R) (h : (x-b)*(y-b) ≤ 0) :
    (x-b)^2 + (y-b)^2 ≤ (x-y)^2 := by
  have e : (x-y)^2 + (x-b)*(y-b) + (x-b)*(y-b) =
      (x-b)^2 + (y-b)^2 := by grind
  rw [← e]
  grind

-- With no crossing the zero contribution is valid.
theorem noncrossing (x y : R) : 0 ≤ (x-y)^2 := OrderedRing.sq_nonneg

-- Lateral displacement squared chosen to add one time step.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem chord (s h a : R) (ha : a^2 = 2*s*h + h^2) :
    s^2 + a^2 = (s+h)^2 := by grind

-- Both marginals have second moment A, so E[(X-Y)^2] = 2(A-lateral).
-- 'rotated' is an input for a scalar channel or after the index rotation.
theorem scoreBound {Ω : Type} (E : (Ω → R) → R) (X Y score : Ω → R) (b : R)
    (monotone : ∀ f g, (∀ w, f w ≤ g w) → E f ≤ E g)
    (hit : ∀ w, (X w-b)*(Y w-b) ≤ 0 →
        score w = (X w-b)^2 + (Y w-b)^2)
    (miss : ∀ w, 0 < (X w-b)*(Y w-b) → score w = 0) :
    E score ≤ E (fun w => (X w - Y w)^2) := by
  apply monotone
  intro w
  by_cases h : (X w-b)*(Y w-b) ≤ 0
  · rw [hit w h]
    exact crossing _ _ _ h
  · have h' : 0 < (X w-b)*(Y w-b) := by grind
    rw [miss w h']
    exact noncrossing _ _

theorem goodMass (A B c b S : R) (hc : 0 ≤ c) (tail : B ≤ b*A)
    (covered : c*(A-B) ≤ S) : c*(1-b)*A ≤ S := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left tail hc
  have eq : c*(1-b)*A + c*(b*A) = c*(A-B) + c*B := by grind
  grind

-- w is x squared on a fractional loss and zero otherwise. t = x-y.
theorem lossWindow (x t η w : R) (hη : 0 ≤ η)
    (hit : η*x^2 ≤ x*t → w = x^2)
    (miss : x*t < η*x^2 → w = 0) :
    η^2*w ≤ t^2 ∧ 4*(x*t) ≤ 4*η*x^2 + 4*w + t^2 := by
  have hx : 0 ≤ x^2 := OrderedRing.sq_nonneg
  have ht : 0 ≤ t^2 := OrderedRing.sq_nonneg
  have hp := OrderedRing.mul_nonneg hη hx
  by_cases h : η*x^2 ≤ x*t
  · rw [hit h]
    have hu := OrderedRing.mul_le_mul_of_nonneg_left h hη
    have hv : 0 ≤ (t-η*x)^2 := OrderedRing.sq_nonneg
    have hz : 0 ≤ (t-2*x)^2 := OrderedRing.sq_nonneg
    have p : t^2 + η*(η*x^2) + η*(η*x^2) =
        (t-η*x)^2 + η*(x*t) + η*(x*t) + η^2*x^2 := by grind
    have q : 4*(x*t) + (t-2*x)^2 = t^2 + 4*x^2 := by grind
    have r : 4*η*x^2 = 4*(η*x^2) := by grind
    grind
  · have h' : x*t < η*x^2 := by grind
    rw [miss h']
    have r : 4*η*x^2 = 4*(η*x^2) := by grind
    grind

-- Integrated version. D = E[sum x*t], E[sum t^2] = 2*D.
theorem lossForcesDrop (A W D η k : R) (mass : k*A ≤ W)
    (window : η^2*W ≤ 2*D) : (η^2*k)*A ≤ 2*D := by
  have hη : 0 ≤ η^2 := OrderedRing.sq_nonneg
  have h := OrderedRing.mul_le_mul_of_nonneg_left mass hη
  have e : (η^2*k)*A = η^2*(k*A) := by grind
  grind

theorem dropForcesLoss (A W D η : R) (drop : 4*η*A ≤ D)
    (window : 4*D ≤ 4*η*A + 4*W + 2*D) : η*A ≤ W := by
  have e : 4*η*A = 4*(η*A) := by grind
  grind

-- A test vector of norm squared G with pairing B, using only positivity
-- of ||G * (X-Y) - B * w||^2 and ||X-Y||^2 = 2*D.
theorem probe (A D B G k : R) (hg : 0 < G)
    (positive : 0 ≤ G^2*(2*D) - 2*G*B*B + B^2*G)
    (detected : (k*A)*G ≤ B^2) : k*A ≤ 2*D := by
  have eq : G^2*(2*D) - 2*G*B*B + B^2*G = ((2*D)*G - B^2)*G := by grind
  rw [eq] at positive
  by_cases h : k*A ≤ 2*D
  · exact h
  · have h' : 2*D < k*A := by grind
    have h₁ := OrderedRing.mul_lt_mul_of_pos_right h' hg
    have h₂ : (2*D)*G - B^2 < 0 := by grind
    have h₃ := OrderedRing.mul_lt_mul_of_pos_right h₂ hg
    grind

-- The integrated score lower bound implies one time contraction.
theorem oneStep (A B lateral crossed q : R)
    (lower : A + A - (q*A + q*A) ≤ crossed)
    (upper : crossed ≤ A + A - (lateral + lateral))
    (rotated : lateral = B) : B ≤ q*A := by
  grind

-- Backwards propagation of a late bound for positive log-convex correlations.
theorem backward (x y z q : R) (hx : 0 < x) (hy : 0 < y)
    (lc : y*y ≤ x*z) (late : z ≤ q*y) : y ≤ q*x := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_left late (le_of_lt hx)
  have eq : x*(q*y) = (q*x)*y := by grind
  rw [eq] at h₁
  by_cases h : y ≤ q*x
  · exact h
  · have h' : q*x < y := by grind
    have h₂ := OrderedRing.mul_lt_mul_of_pos_right h' hy
    grind

theorem allSteps (c : Nat → R) (q : R)
    (pos : ∀ i, 0 < c i)
    (lc : ∀ i, c (i+1) * c (i+1) ≤ c i * c (i+2))
    (late : ∀ i, ∃ j, i ≤ j ∧ c (j+1) ≤ q * c j) :
    ∀ i, c (i+1) ≤ q * c i := by
  have pull : ∀ (d i : Nat), c (i+d+1) ≤ q*c (i+d) → c (i+1) ≤ q*c i := by
    intro d
    induction d with
    | zero => intros; assumption
    | succ d ih =>
      intro i h
      exact ih i (backward _ _ _ _ (pos (i+d)) (pos (i+d+1)) (lc (i+d)) h)
  intro i
  obtain ⟨j, hij, hj⟩ := late i
  apply pull (j-i) i
  rwa [Nat.add_sub_of_le hij]

end TransferChecks
#print axioms TransferChecks.crossing
#print axioms TransferChecks.noncrossing
#print axioms TransferChecks.chord
#print axioms TransferChecks.scoreBound
#print axioms TransferChecks.goodMass
#print axioms TransferChecks.lossWindow
#print axioms TransferChecks.lossForcesDrop
#print axioms TransferChecks.dropForcesLoss
#print axioms TransferChecks.probe
#print axioms TransferChecks.oneStep
#print axioms TransferChecks.backward
#print axioms TransferChecks.allSteps
