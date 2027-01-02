import Init
open Std Lean.Grind

/- Exact scalar checks for the proposed sufficient estimate.
   The analytic implications producing the four inequalities are hypotheses. -/
namespace Doubling
variable {R : Type} [CommRing R]

theorem telescope (l₀ l₁ l₂ l₃ l₄ : R) :
    16*l₀ - l₄ =
      8*(2*l₀-l₁) + 4*(2*l₁-l₂) + 2*(2*l₂-l₃) + (2*l₃-l₄) := by
  grind

theorem scalar_abelian (q : R) : q + (1-q)*1 = 1 := by grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem combine (l₀ l₁ l₂ l₃ l₄ a₀ a₁ a₂ a₃ : R)
    (h₀ : 2*l₀ - l₁ ≤ 2*a₀) (h₁ : 2*l₁ - l₂ ≤ 2*a₁)
    (h₂ : 2*l₂ - l₃ ≤ 2*a₂) (h₃ : 2*l₃ - l₄ ≤ 2*a₃)
    (s₀ : 3000*a₀ ≤ 1) (s₁ : 3000*a₁ ≤ 1)
    (s₂ : 3000*a₂ ≤ 1) (s₃ : 3000*a₃ ≤ 1) :
    100*(16*l₀ - l₄) ≤ 1 := by
  grind

theorem line_factor (q a : R) (ha : 2*a ≤ 1) (hq : 127*q ≤ 1) :
    127*(q + (1-q)*a) ≤ 64 := by
  have ht := OrderedRing.mul_le_mul_of_nonneg_left ha (show 0 ≤ 1-q by grind)
  grind

theorem twelve : 3000 * (64:Nat)^12 < 127^12 := by decide
theorem eleven : (127:Nat)^11 < 3000 * 64^11 := by decide

#print axioms telescope
#print axioms combine
#print axioms line_factor
#print axioms twelve
#print axioms eleven
#print axioms scalar_abelian
end Doubling
