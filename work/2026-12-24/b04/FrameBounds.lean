import Std

/- Exact rational certificates for the moment inequalities in the frame argument.
   x, y and w represent E u, E v and E (u v). All constants are explicit.
   No imported project, downloaded tactic or native decision procedure. -/
namespace FrameBounds

theorem first_branch (a b x y w : Rat) :
    (a^2 - 1) * ((a*b+1)^2 * x*y - (a+b)^2 * w) =
    (b^2-1)*((a^2-1)-(a*b+1)*(x-1))^2 +
    ((a*b+1)^2*x-(a+b)^2)*((a^2-1)*(y-1)-(b^2-1)*(x-1)) +
    (a^2-1)*(a+b)^2*(b^2*(x-1)+y-w) := by
  grind

theorem square (x : Rat) : 0 ≤ x^2 := by
  rcases Rat.nonneg_total x with h|h
  · rw [show x^2 = x*x by grind]
    exact Rat.mul_nonneg h h
  · rw [show x^2 = (-x)*(-x) by grind]
    exact Rat.mul_nonneg h h

theorem bound_one (a b x y w : Rat) (ha : 0 < a^2-1) (hb : 0 ≤ b^2-1)
    (hx : 1 ≤ x) (hw : w ≤ b^2*(x-1)+y)
    (h : (b^2-1)*(x-1) ≤ (a^2-1)*(y-1)) :
    (a+b)^2 * w ≤ (a*b+1)^2 * x*y := by
  rw [Rat.le_iff_sub_nonneg]
  apply Rat.le_of_mul_le_mul_left (c := a^2-1) _ ha
  rw [Rat.mul_zero, first_branch]
  refine Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg hb (square _)) ?_) ?_
  · apply Rat.mul_nonneg _ ((Rat.le_iff_sub_nonneg _ _).mp h)
    have he : (a*b+1)^2*x-(a+b)^2 =
        (a*b+1)^2*(x-1) + (a^2-1)*(b^2-1) := by grind
    rw [he]
    exact Rat.add_nonneg (Rat.mul_nonneg (square _) ((Rat.le_iff_sub_nonneg _ _).mp hx))
      (Rat.mul_nonneg (Rat.le_of_lt ha) hb)
  · exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt ha) (square _))
      ((Rat.le_iff_sub_nonneg _ _).mp hw)

theorem composition (a b x y w : Rat) (ha : 0 < a^2-1) (hb : 0 < b^2-1)
    (hx : 1 ≤ x) (hy : 1 ≤ y)
    (hw : w ≤ b^2*(x-1)+y) (hw' : w ≤ a^2*(y-1)+x) :
    (a+b)^2 * w ≤ (a*b+1)^2 * x*y := by
  rcases Rat.le_total (a := (b^2-1)*(x-1)) (b := (a^2-1)*(y-1)) with h|h
  · exact bound_one a b x y w ha (Rat.le_of_lt hb) hx hw h
  · rw [Rat.add_comm a b, show (a*b+1)^2*x*y=(b*a+1)^2*y*x by grind]
    exact bound_one b a y x w hb (Rat.le_of_lt ha) hy hw' h

theorem envelope (c l : Rat) :
    (c-1)^2-4*c*(1-l)*(c*l-1)=(c+1-2*c*l)^2 := by
  grind

theorem variance (c l f : Rat) :
    (1-l)*(c*l-1) - (f-1)^2 =
    (f-l)*(c*l-f) + (2-l-c*l)*(f-1) := by
  grind

theorem parameter (a b : Rat) :
    (a*b+1-(a+b)) * ((a+1)*(b+1)) =
    (a*b+1+(a+b)) * ((a-1)*(b-1)) := by
  grind

theorem budget (n d : Int) (h : 6001 * n ≤ d) :
    100 * 15 * (4 * n) ≤ d - n := by
  omega

#print axioms composition
#print axioms first_branch
#print axioms envelope
#print axioms variance
#print axioms parameter
#print axioms budget
end FrameBounds
