import Std

/- Algebra underlying the clipped score method. This file does not formalize probability. -/
open Lean.Grind Std
namespace Contacts
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

def clip (a : R) : R := if a ≤ 1 then a else 1

theorem merge (a b : R) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    0 ≤ clip a + clip b - clip (a+b) ∧
    (1 ≤ a → 1 ≤ b → clip a + clip b - clip (a+b) = 1) := by
  unfold clip
  split <;> split <;> split <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [DecidableLE R] in
theorem oneEdge (p a b c : R) :
    -((1-p)*(-p)*(a+b)+p*(1-p)*c) = p*(1-p)*(a+b-c) := by grind

/- The scalar Laplace and incidence estimates are inputs, with t = nu*kappa
   and t^2 = kappa/(e*M). All denominators have been cleared. -/
theorem scoreCost (cost nu kappa t : R) (hn : 0 < nu) (hk : 0 < kappa)
    (ht : t=nu*kappa) (h : nu*kappa*cost ≤ nu*nu*kappa*kappa+t*t) :
    cost ≤ 2*t := by
  have hp := OrderedRing.mul_pos hn hk
  have he : nu*nu*kappa*kappa+t*t = nu*kappa*(2*t) := by rw [ht]; grind
  by_cases hc : cost ≤ 2*t
  · exact hc
  · have hb := OrderedRing.mul_lt_mul_of_pos_left (show 2*t < cost by grind) hp
    grind

/- One-step forcing with B the probability of separation at the first edge,
   H the probability of separation after forcing and D the next endpoint test. -/
omit [DecidableLE R] in
theorem oneStep (A B D H p : R) (hp : 0 ≤ p) (h : A ≤ B+H) (k : p*H ≤ D) :
    p*A ≤ p*B + D := by
  have hh := OrderedRing.mul_le_mul_of_nonneg_left h hp
  grind
end Contacts
#print axioms Contacts.merge
#print axioms Contacts.oneEdge
#print axioms Contacts.scoreCost
#print axioms Contacts.oneStep
