import Std

namespace PositiveFit
open Std Lean.Grind
variable {R Ω : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- For a finite law E, use additivity and monotonicity. All squares are pointwise.
theorem pointwise (g u : R) (hu : 0 ≤ u) :
    (u-1)^2 ≤ (g-u)^2 + (g^2-1)*(u-1) := by
  have h := OrderedRing.mul_nonneg hu (OrderedRing.sq_nonneg (a := g-1))
  have e : (g-u)^2 + (g^2-1)*(u-1) = (u-1)^2 + u*(g-1)^2 := by grind
  rw [e]
  grind

theorem positive_projection (E : (Ω → R) → R)
    (add : ∀ f k, E (fun x => f x + k x) = E f + E k)
    (mono : ∀ f k, (∀ x, f x ≤ k x) → E f ≤ E k)
    (g u : Ω → R) (hu : ∀ x, 0 ≤ u x)
    (h t s b : R)
    (fit : t = E (fun x => (g x - u x)^2))
    (size : s^2 = E (fun x => (u x - 1)^2))
    (orthogonal : 2*h = t + s^2)
    (moment : E (fun x => (g x ^ 2 - 1)*(u x - 1)) ≤ b*s) :
    2*h ≤ 3*t + b^2 := by
  have step := mono (fun x => (u x - 1)^2)
    (fun x => (g x - u x)^2 + (g x ^ 2 - 1)*(u x - 1))
    (fun x => pointwise (g x) (u x) (hu x))
  rw [add (fun x => (g x - u x)^2) (fun x => (g x ^ 2 - 1)*(u x - 1)),
      ← fit, ← size] at step
  have hs : s^2 ≤ t + b*s := by grind
  have sq := OrderedRing.sq_nonneg (a := b-s)
  have cert : 3*t + b^2 - 2*h = 2*(t + b*s - s^2) + (b-s)^2 := by grind
  grind

#print axioms pointwise
#print axioms positive_projection
end PositiveFit
