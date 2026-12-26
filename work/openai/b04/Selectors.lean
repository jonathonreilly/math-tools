import Init

/- Finite dictionary estimate for a positive semidefinite covariance.
   Ω indexes rows, E is the space of events and V a space of functions.
   The cell integrals may be unnormalized. No measure-theoretic imports. -/
open Std Lean.Grind
namespace Selectors

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
variable {Ω E V I : Type} [Sub V]

theorem polarization (C : V → V → R) (sym : ∀ u v, C u v = C v u)
    (sub : ∀ u v z, C (u-v) z = C u z - C v z)
    (pos : ∀ v, 0 ≤ C v v) (u v : V) :
    2*C u v ≤ C u u + C v v := by
  have h := pos (u-v)
  rw [sub, sym u (u-v), sym v (u-v), sub, sub, sym v u] at h
  grind only

-- The event maximizing q-p loses at most twice the row approximation error.
theorem eventLoss (k p q : E → R) (A M : E) (e : R)
    (hi : ∀ F, k F - q F ≤ e) (lo : ∀ F, q F - k F ≤ e)
    (best : ∀ F, q F - p F ≤ q A - p A) :
    k M - p M ≤ k A - p A + (e + e) := by
  have h₁ := hi M
  have h₂ := lo A
  have h₃ := best M
  grind only

def excess (k : Ω → E → R) (p : E → R) (M : Ω → E) (x : Ω) :=
  k x (M x) - p (M x)

-- M maximizes the true row excess, A the prototype excess.
-- L integrates over the cell B with respect to the original marginal.
-- 'link' identifies the integral of any event excess with the cross covariance.
theorem oneCell (within : Ω → Prop) (L : (Ω → R) → R)
    (mono : ∀ f g, (∀ x, within x → f x ≤ g x) → L f ≤ L g)
    (add : ∀ f g, L (fun x => f x + g x) = L f + L g)
    (C : V → V → R) (sym : ∀ u v, C u v = C v u)
    (sub : ∀ u v z, C (u-v) z = C u z - C v z)
    (pos : ∀ v, 0 ≤ C v v) (ind : E → V)
    (k : Ω → E → R) (p q : E → R) (M : Ω → E) (A B : E) (e : Ω → R)
    (hi : ∀ x, within x → ∀ F, k x F - q F ≤ e x)
    (lo : ∀ x, within x → ∀ F, q F - k x F ≤ e x)
    (best : ∀ F, q F - p F ≤ q A - p A)
    (tv : ∀ x, within x → ∀ F, k x F - p F ≤ excess k p M x)
    (link : ∀ F, L (fun x => k x F - p F) = C (ind B) (ind F)) :
    L (excess k p M) ≤ 4*L e + C (ind A) (ind A) := by
  have hr := mono (fun x => k x B - p B) (excess k p M)
    (fun x hx => tv x hx B)
  rw [link] at hr
  have hd := mono (excess k p M) (fun x => k x A - p A + (e x + e x))
    (fun x hx => eventLoss (k x) p q A (M x) (e x) (hi x hx) (lo x hx) best)
  rw [add, add e e, link] at hd
  have h := polarization C sym sub pos (ind B) (ind A)
  grind only

-- Add the per-cell inequalities. Each term uses the approximation
-- and the diagonal covariance for its own maximizing event.
theorem combine (d e s : I → R) (cells : List I)
    (bounds : ∀ i, d i ≤ 4*e i + s i) :
    (cells.map d).sum ≤ 4*(cells.map e).sum + (cells.map s).sum := by
  induction cells with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    grind
  | cons i xs ih =>
    have h := bounds i
    simp only [List.map_cons, List.sum_cons]
    grind only

#print axioms polarization
#print axioms eventLoss
#print axioms oneCell
#print axioms combine
end Selectors
