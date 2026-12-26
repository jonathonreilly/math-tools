import Init

/- Algebra of removing a cumulative scalar shift. Finite spectral
   decomposition, telescoping, and any physical input are external. -/
namespace Slack
open Std Lean.Grind Lean.Grind.OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- E is epsilon. a,b are initial and final slack, T is shifted trace,
-- and u is the cumulative shift. No division is used.
theorem certificate (E a b c T u : R) (ha : 0 < a) (hb : 0 < b)
    (he : 0 < E) (ht : 0 < T) (tot : E = b+T)
    (budget : u*a*b ≤ c^2*(b-a))
    (target : 2*E*a ≤ (1+c)^2*a-c^2*E) :
    2*T ≤ 1-u*T := by
  have h1 := mul_nonneg (le_of_lt ha) (sq_nonneg (a := b-c*T))
  have h2 := mul_le_mul_of_nonneg_left budget (le_of_lt (mul_pos he ht))
  have h3 := mul_le_mul_of_nonneg_left target (le_of_lt (mul_pos hb ht))
  have h4 : (b*E*a)*(2*T) ≤ (b*E*a)*(1-u*T) := by
    subst E
    grind
  have h5 := mul_pos (mul_pos hb he) ha
  by_cases h : 1-u*T < 2*T
  · have h6 := mul_lt_mul_of_pos_left h h5
    grind
  · grind

-- A is the sum of the original eigenvalues. The input "loss" follows
-- from A - T = u sum_j (original_j * shifted_j) ≤ u A T.
theorem undo (T A u : R) (ht : 0 < T) (ha : 0 ≤ A)
    (bound : 2*T ≤ 1-u*T) (loss : A-T ≤ u*A*T) :
    2*A ≤ 1 := by
  have h := mul_le_mul_of_nonneg_left bound ha
  by_cases h' : 1 < 2*A
  · have h2 := mul_lt_mul_of_pos_left h' ht
    grind
  · grind

#print axioms certificate
#print axioms undo
end Slack
