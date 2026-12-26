import Init

open Std Lean.Grind Lean.Grind.OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

namespace Bridge

/- Scalar consequences of endpoint mixing and the mean square character.
   The two inequalities involving a are analytic inputs. -/
theorem cubic (l r a d : R)
    (hl : l ≤ r + (1-r)*a^2) (hd : l^2*a^2 ≤ d) (hr : r ≤ 1) :
    l^2*(l-r) ≤ (1-r)*d := by
  have := mul_le_mul_of_nonneg_left hl (sq_nonneg (a := l))
  have := mul_le_mul_of_nonneg_left hd (show 0 ≤ 1-r by grind)
  grind

theorem sector (l r a d : R)
    (hl : l ≤ r + (1-r)*a^2) (hd : l^2*a^2 ≤ d)
    (ha : a^2 ≤ 1) (hr : 2*r ≤ 1) (hw : 2*d ≤ 1) :
    8*l ≤ 7 := by
  have := mul_nonneg (show 0 ≤ 1-2*r by grind) (show 0 ≤ 1-a^2 by grind)
  have he : 2*l ≤ 1 + a^2 := by grind
  apply Classical.byContradiction
  intro hn
  have ht := mul_nonneg (show 0 ≤ 8*l-7 by grind) (show 0 ≤ 8*l+7 by grind)
  have hu := mul_nonneg (show 0 ≤ 64*l^2-49 by grind) (sq_nonneg (a := a))
  grind

theorem tailBudget : 3200 * 4096 * 7^126 < (8 : Nat)^126 := by decide +kernel

theorem rectangleBudget (s₀ s₁ s₂ s₃ : R)
    (h₀ : 3200*s₀ ≤ 1) (h₁ : 3200*s₁ ≤ 1)
    (h₂ : 3200*s₂ ≤ 1) (h₃ : 3200*s₃ ≤ 1) :
    100*(8*(2*s₀)+4*(2*s₁)+2*(2*s₂)+2*s₃) < 1 := by grind

#print axioms cubic
#print axioms sector
#print axioms tailBudget
#print axioms rectangleBudget
end Bridge
