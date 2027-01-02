import Std

/- Scalar check for the trace estimate in tools/slice-persistence.md.
   X = p_i / P, with expectation under the weights p_i.
   The transfer and analytic inequalities are proved separately on paper. -/
open Lean.Grind
section
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

theorem tangent12 (x : R) : 12*x - 11 ≤ x^12 := by
  have h₂ := OrderedRing.sq_nonneg (a := x - 1)
  have h₄ := OrderedRing.sq_nonneg (a := x^2 - 1)
  have h := OrderedRing.sq_nonneg (a := x^2)
  have hp : 0 ≤ x^4 + 2 := by grind
  have h₁₂ := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := x^4 - 1)) hp
  grind

theorem product01 {x y : R} (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1) :
    0 ≤ x*y ∧ x*y ≤ 1 := by
  have hu := OrderedRing.mul_le_mul_of_nonneg_right hx.2 hy.1
  exact ⟨OrderedRing.mul_nonneg hx.1 hy.1, by grind⟩

theorem upper12 {x : R} (hx : 0 ≤ x) (h : 2*x ≤ 1) : 4096*x^12 ≤ 1 := by
  have h₁ : 0 ≤ 2*x ∧ 2*x ≤ 1 := by grind
  have h₂ := product01 h₁ h₁
  have h₄ := product01 h₂ h₂
  have h₈ := product01 h₄ h₄
  have h₁₂ := product01 h₈ h₄
  grind

/- Avg f a means f is integrable with mean a. A relation lets us use a
   countable spectrum without postulating means for unbounded sequences. -/
theorem excitedWeight {I : Type} (Avg : (I → R) → R → Prop)
    (one : Avg (fun _ => 1) 1)
    (affine : ∀ {f a}, Avg f a → ∀ b c : R, Avg (fun i => b*f i + c) (b*a + c))
    (mono : ∀ {f g a b}, Avg f a → Avg g b → (∀ i, f i ≤ g i) → a ≤ b)
    (x y : I → R) (A M : R) (mean : Avg x 1)
    (hm : Avg (fun i => (x i)^12) M) (ha : Avg y A)
    (cut : ∀ i, y i = 0 ∨ (y i = (x i)^12 ∧ 0 ≤ x i ∧ 2 * x i ≤ 1)) :
    1 ≤ M ∧ 4096*A ≤ M := by
  have hlow := mono (affine mean 12 (-11)) hm (by
    intro i
    have h := tangent12 (x i)
    grind)
  have hhigh := mono (affine ha 4096 0) one (by
    intro i
    rcases cut i with h | ⟨h, hx, h2⟩
    · grind
    · have hu := upper12 hx h2
      grind)
  grind

end
#print axioms tangent12
#print axioms upper12
#print axioms excitedWeight
