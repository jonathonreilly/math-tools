import Std
open Std Lean.Grind
namespace Redraw
variable {F : Type} [CommRing F]

theorem innovation (p q z r u : F)
    (prob : 2*r = (1+z)*p+(1-z)*q) (post : 2*r*u = (1+z)*p-(1-z)*q) :
    2*r*(u-z) = (1-z^2)*(p-q) := by
  grind

theorem variance (r z u v L : F) (hu : 2*r*(u-z) = L)
    (hv : 2*(1-r)*(v-z) = -L) :
    4*r*(1-r)*(r*(u-z)^2+(1-r)*(v-z)^2) = L^2 := by
  have h1 : 4*r^2*(u-z)^2 = L^2 := by rw [← hu]; grind
  have h2 : 4*(1-r)^2*(v-z)^2 = L^2 := by
    have h3 : (2*(1-r)*(v-z))^2 = (-L)^2 := by rw [hv]
    grind
  have h3 := congrArg (fun x => (1-r)*x) h1
  have h4 := congrArg (fun x => r*x) h2
  grind

-- b*(b-a) is the true-cell-weighted conditional Hellinger loss per product-cell mass.
theorem affinityIdentity (s a b : F) (h : s*s = 2) :
    (2+s)*((1-b)^2+2*b*(b-a)) - 2*((1-b)^2+2*(b-a)) =
      s*((1-b)-s*(b-a))^2 + 2*s*a*(b-a) := by grind

variable [LE F] [LT F] [LawfulOrderLT F] [IsLinearOrder F] [OrderedRing F]

theorem affinityBound (s a b : F) (hs : 0 ≤ s) (h : s*s = 2) (ha : 0 ≤ a) (hb : a ≤ b) :
    2*((1-b)^2+2*(b-a)) ≤ (2+s)*((1-b)^2+2*b*(b-a)) := by
  have h1 := OrderedRing.mul_nonneg hs (OrderedRing.sq_nonneg (a := (1-b)-s*(b-a)))
  have h2 := OrderedRing.mul_nonneg
    (OrderedRing.mul_nonneg (show 0 ≤ 2*s by grind) ha) (show 0 ≤ b-a by grind)
  have hi := affinityIdentity s a b h
  grind

theorem lossOrder (b a : F) (ha : 0 ≤ a) (hb : a ≤ b) :
    (b-a)^2 ≤ b*(b-a) ∧ b*(b-a) ≤ b^2-a^2 ∧ b^2-a^2 ≤ 2*b*(b-a) := by
  have h1 := OrderedRing.mul_nonneg ha (show 0 ≤ b-a by grind)
  have h2 := OrderedRing.sq_nonneg (a := b-a)
  grind

theorem massiveAllLabels :
    20001 * 2 * 3 * 7^3 * 6 < 2^28 ∧ 3 * 10250 < 2 * 20000 := by decide

#print axioms innovation
#print axioms variance
#print axioms affinityIdentity
#print axioms affinityBound
#print axioms lossOrder
#print axioms massiveAllLabels
end Redraw
