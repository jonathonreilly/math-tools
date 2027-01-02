import Init

namespace HaarWitness
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- p is squared projection, m controls either Haar marginal, t controls
-- the probability that the two replicas are both outside the ball.
theorem overlap (p m t cost : R) (ha : 64*m ≤ 1)
    (hb : t ≤ 32*cost) (hc : 1024*cost ≤ 1)
    (h : p ≤ 2*(2*m+t)) : 8*p ≤ 1 := by grind

theorem quotient (p b a : R) (hp : 8*p ≤ 1) (ha : 0 ≤ a)
    (h : (1-p)*a ≤ b) : 49*a^2 ≤ 64*b^2 := by
  have ht := OrderedRing.mul_le_mul_of_nonneg_left hp ha
  have lo : 0 ≤ 8*b - 7*a := by grind
  have hi : 0 ≤ 8*b + 7*a := by grind
  have hp' := OrderedRing.mul_nonneg lo hi
  grind

theorem traces (a b c d e : R) (h : a+b+c+d+e ≤ 1) :
    3 ≤ (1-a)^2+(1-b)^2+(1-c)^2+(1-d)^2+(1-e)^2 := by
  have : 0 ≤ a^2 := OrderedRing.sq_nonneg
  have : 0 ≤ b^2 := OrderedRing.sq_nonneg
  have : 0 ≤ c^2 := OrderedRing.sq_nonneg
  have : 0 ≤ d^2 := OrderedRing.sq_nonneg
  have : 0 ≤ e^2 := OrderedRing.sq_nonneg
  grind

theorem collapse (raw B S : R) (hr : 0 ≤ raw)
    (h : 147*raw ≤ 64*B) (test : 187625*B ≤ 128*S) :
    3002*raw ≤ S := by grind

-- Two different elementary squares through an edge share only that edge.
-- It suffices for the averaging partner to be absent from one square.
theorem privateSquare {α : Type} (e f : α) (p q : α → Prop)
    (h : ∀ x, p x → q x → x = e) (hne : f ≠ e) :
    ¬ p f ∨ ¬ q f := by
  by_cases hf : p f
  · exact Or.inr (fun hq => hne (h f hf hq))
  · exact Or.inl hf

#print axioms overlap
#print axioms quotient
#print axioms traces
#print axioms collapse
#print axioms privateSquare
end HaarWitness
