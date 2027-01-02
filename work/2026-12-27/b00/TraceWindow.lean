import Init

/- Scalar part of a two-sided test. The trace identities, log bounds
   and positive-transfer assumptions are mathematical inputs. -/
open Std Lean.Grind
namespace TraceWindow
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- a is a single excited trace. s is the weighted sum, d its one-step defect.
theorem lower (s a d : R) (ha : 0 ≤ a) (hs : a ≤ s)
    (hlog : a ≤ (1+a)*d) (hd : 0 ≤ d) (hquad : 2*a-2*a^2 ≤ d) :
    a ≤ (1+s)*d ∧ 2*(1-s)*a ≤ d := by
  have hm := OrderedRing.mul_le_mul_of_nonneg_left hs hd
  have hn := OrderedRing.mul_le_mul_of_nonneg_left hs ha
  grind

theorem collect (s d a b c e u v w x : R)
    (hx : s = 8*a+4*b+2*c+e) (hy : d = 8*u+4*v+2*w+x)
    (ha : a ≤ (1+s)*u ∧ 2*(1-s)*a ≤ u ∧ u ≤ 2*a)
    (hb : b ≤ (1+s)*v ∧ 2*(1-s)*b ≤ v ∧ v ≤ 2*b)
    (hc : c ≤ (1+s)*w ∧ 2*(1-s)*c ≤ w ∧ w ≤ 2*c)
    (he : e ≤ (1+s)*x ∧ 2*(1-s)*e ≤ x ∧ x ≤ 2*e) :
    s ≤ (1+s)*d ∧ 2*(1-s)*s ≤ d ∧ d ≤ 2*s := by
  subst d
  subst s
  grind

theorem accept (s d : R) (h : d ≤ 2*s) (hs : 200*s ≤ 1) : 100*d ≤ 1 := by
  grind

theorem necessary (s d : R) (hs : 0 ≤ s) (hd : 100*d ≤ 1)
    (h : s ≤ (1+s)*d) (hq : 2*(1-s)*s ≤ d) :
    99*s ≤ 1 ∧ 200*(1-s)*s ≤ 1 ∧ 100000*s < 503 := by
  have hm := OrderedRing.mul_le_mul_of_nonneg_left hd (show 0 ≤ 1+s by grind)
  have small : 99*s ≤ 1 := by grind
  have bound : 200*(1-s)*s ≤ 1 := by grind
  refine ⟨small, bound, ?_⟩
  apply Classical.byContradiction
  intro bad
  have hx : 0 ≤ 100000*s-503 := by grind
  have hy : 0 ≤ 100000*(1-s)-503 := by grind
  have hp := OrderedRing.mul_le_mul_of_nonneg_left hy hx
  grind

#print axioms lower
#print axioms collect
#print axioms accept
#print axioms necessary
end TraceWindow
