import Init

/- Arithmetic for pooling the four swap experiments. The analytic input for
   log_step is the scalar inequality -(1-x) * log(1-x) ≤ x for 0 ≤ x < 1. -/
open Lean.Grind Std
namespace Pool
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def cost (x y z t : R) := 8*x + 4*y + 2*z + t

theorem total_loss (x y z t a b c d : R)
    (hx : 6401*x ≤ 2+6399*a) (hy : 6401*y ≤ 2+6399*b)
    (hz : 6401*z ≤ 2+6399*c) (ht : 6401*t ≤ 2+6399*d)
    (budget : 192 * cost a b c d ≤ 1) :
    101 * cost x y z t ≤ 1 := by
  have := OrderedRing.zero_lt_one (R := R)
  unfold cost at *
  grind

theorem log_step (x l : R) (small : 101*x ≤ 1) (pos : 0 ≤ l)
    (ineq : (1-x)*l ≤ x) : 100*l ≤ 101*x := by
  have := OrderedRing.mul_nonneg (show 0 ≤ 1 - 101*x by grind) pos
  grind

theorem pooled (x y z t l m n p : R)
    (small : 101 * cost x y z t ≤ 1)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (ht : 0 ≤ t)
    (hl : 0 ≤ l) (hm : 0 ≤ m) (hn : 0 ≤ n) (hp : 0 ≤ p)
    (i : (1-x)*l ≤ x) (j : (1-y)*m ≤ y)
    (k : (1-z)*n ≤ z) (r : (1-t)*p ≤ t) :
    100 * cost l m n p ≤ 1 := by
  unfold cost at *
  have l1 := log_step x l (by grind) hl i
  have l2 := log_step y m (by grind) hm j
  have l3 := log_step z n (by grind) hn k
  have l4 := log_step t p (by grind) hp r
  grind

-- The first rectangle alone has weight eight. Its binary event already
-- exceeds the entire pooled allowance at absolute correlation 1/72.
theorem first_veto (c : R) (hc : 1 ≤ 72*c) (top : c ≤ 1) :
    79*79 < 192*(79*79*(1+c)*(1+c)-81*81*(1-c)*(1-c)) := by
  have := OrderedRing.zero_lt_one (R := R)
  have := OrderedRing.mul_nonneg (show 0 ≤ 72*c - 1 by grind)
    (show 0 ≤ 1 - c by grind)
  grind

end Pool
#print axioms Pool.total_loss
#print axioms Pool.log_step
#print axioms Pool.pooled
#print axioms Pool.first_veto
