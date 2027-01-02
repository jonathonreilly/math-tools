import Init

/- The scalar inequality uses square roots u,v of the larger and smaller
   density. h is an upper bound on the positive part at odds (a/b)^2.
   The lower test uses its exact value on the active set. -/
open Lean.Grind Std
namespace SwapTest
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem chord (a b u v h : R) (hb : 0 < b) (hab : b ≤ a)
    (hv : 0 ≤ v) (hvu : v ≤ u) (hh : 0 ≤ h)
    (active : b*b*u*u - a*a*v*v ≤ b*b*h) :
    (a*a+b*b)*(u-v)*(u-v) ≤
      (a-b)*(a-b)*(u*u+v*v) + 2*a*b*h := by
  have ha : 0 ≤ a := by grind
  have hb' : 0 ≤ b := by grind
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ a-b by grind) hv
  have h2 := OrderedRing.mul_nonneg ha (show 0 ≤ u-v by grind)
  have h3 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ha hb') hh
  by_cases ht : b*u ≤ a*v
  · have h4 := OrderedRing.mul_nonneg (show 0 ≤ a*v-b*u by grind)
        (show 0 ≤ a*u-b*v by grind)
    grind
  · have h4 := OrderedRing.mul_nonneg hv (show 0 ≤ b*u-a*v by grind)
    have h5 := OrderedRing.mul_nonneg (show 0 ≤ a*a+b*b by
      have := OrderedRing.mul_nonneg ha ha
      have := OrderedRing.mul_nonneg hb' hb'
      grind) h4
    have h6 := OrderedRing.mul_le_mul_of_nonneg_left active ha
    have good : b*((a*a+b*b)*(u-v)*(u-v)) ≤
        b*((a-b)*(a-b)*(u*u+v*v) + 2*a*b*h) := by grind
    by_cases bad : (a-b)*(a-b)*(u*u+v*v) + 2*a*b*h < (a*a+b*b)*(u-v)*(u-v)
    · have h7 := OrderedRing.mul_lt_mul_of_pos_left bad hb
      grind
    grind

theorem lower_active (a b u v : R) :
    (a*a-b*b)*(b*b*u*u-a*a*v*v) ≤ a*a*b*b*(u-v)*(u-v) := by
  have h : 0 ≤ (b*b*u-a*a*v)^2 := OrderedRing.sq_nonneg
  grind

-- A two-element orbit has P masses u²,v² in decreasing order.
-- On a fixed point, split the common mass equally into two copies.
structure Orbit (R : Type) [CommRing R] [LE R] where
  u : R
  v : R
  h : R
  pos : 0 ≤ v
  order : v ≤ u
  tail : 0 ≤ h
  excess : 79*79*u*u - 81*81*v*v ≤ 79*79*h

def total (f : Orbit R → R) : List (Orbit R) → R
  | [] => 0
  | z::zs => f z + total f zs

def norm (z : Orbit R) := z.u*z.u + z.v*z.v
def deficit (z : Orbit R) := (z.u-z.v)*(z.u-z.v)
def overlap (z : Orbit R) := 2*z.u*z.v

theorem orbit_sum (l : List (Orbit R)) :
    6401 * total deficit l ≤ 2 * total norm l + 6399 * total Orbit.h l ∧
    total deficit l + total overlap l = total norm l := by
  have := OrderedRing.zero_lt_one (R := R)
  induction l with
  | nil => simp only [total]; grind
  | cons z l ih =>
    have k := chord 81 79 z.u z.v z.h (by grind) (by grind)
      z.pos z.order z.tail z.excess
    simp only [total, deficit, norm, overlap] at *
    grind

-- Substitute odds (81/79)^2 and divide the integrated inequality by 2.
theorem threshold (loss tail : R) (h : 3000*tail ≤ 1)
    (chordMean : 6401*loss ≤ 2 + 6399*tail) :
    1500*loss ≤ 1-loss := by
  have := OrderedRing.zero_lt_one (R := R)
  grind

theorem finite_swap (l : List (Orbit R)) (one : total norm l = 1)
    (small : 3000 * total Orbit.h l ≤ 1) :
    1500 * (1 - total overlap l) ≤ total overlap l := by
  obtain ⟨h, e⟩ := orbit_sum l
  rw [one] at h e
  have := threshold (total deficit l) _ small (by grind)
  grind

-- Necessary condition on a balanced binary projection, after clearing
-- 8 * 79² from the event probability comparison.
theorem sign_veto (c : R) (hc : 1 ≤ 75*c) (top : c ≤ 1) :
    8*79*79 < 3000*(79*79*(1+c)*(1+c)-81*81*(1-c)*(1-c)) := by
  have := OrderedRing.zero_lt_one (R := R)
  have h1 : 0 ≤ 75*c-1 := by grind
  have h2 : 0 ≤ 1-c := by grind
  have := OrderedRing.mul_nonneg h1 h2
  grind

theorem axis_budget (w x y z : R)
    (hw : 1500*w ≤ 1) (hx : 1500*x ≤ 1)
    (hy : 1500*y ≤ 1) (hz : 1500*z ≤ 1) :
    100*(8*w + 4*x + 2*y + z) ≤ 1 := by
  grind

end SwapTest
#print axioms SwapTest.chord
#print axioms SwapTest.lower_active
#print axioms SwapTest.threshold
#print axioms SwapTest.finite_swap
#print axioms SwapTest.sign_veto
#print axioms SwapTest.axis_budget
