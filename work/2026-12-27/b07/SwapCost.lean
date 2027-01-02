import Std

/- Integer arithmetic checks only. The analytic estimates and sampling
   argument live in the accompanying note. -/
theorem young (a b : Int) :
    4 * ((2*a+b)*(2*a+b)) ≤ 80*(a*a) + 5*(b*b) := by
  have h := Int.sq_nonneg (8*a-b)
  grind

-- Units of 1/27. The three slots have independent ternary colours.
def favourable : Nat :=
  ((List.range 27).filter fun x =>
    x % 3 == 0 && (x / 3) % 3 != 0 && x / 9 != 0).length

theorem eventCount : favourable = 4 := by decide

-- After clearing a common denominator, F is 27 times the averaged
-- reduced matrix energy. D is the radial error and A the nearest cost.
theorem compareCost (V W D A F : Int)
    (lower : (favourable : Int)*D ≤ 2*F)
    (upper : F ≤ 27*4*W) (nearest : A ≤ W)
    (triangle : 4*V ≤ 80*A + 5*D) : 2*V ≤ 175*W := by
  rw [eventCount] at lower
  omega

#print axioms young
#print axioms eventCount
#print axioms compareCost
