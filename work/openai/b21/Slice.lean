import Init

/- Scalar accounting for the boundary truncation in tools/slice-spin-tail.md.
   The representation theory and exponential estimates are hand arguments. -/
namespace Slice

theorem weight_count (l : Nat) : l+1 ≤ 4*(l/4+1) := by omega

theorem weight_lower (k l L : Nat) (hk : k ≤ l/4) (hl : L+1 ≤ l) :
    L+1 ≤ 2*(l-2*k) := by omega

theorem exponent (b m s u : Rat) (hb : 0 ≤ b) (hs : 0 ≤ s)
    (hu : u ≤ s*s) (hm : 12*b*s ≤ m) :
    2*(6*b*u - s*m) ≤ -(s*m) := by
  have h := Rat.mul_le_mul_of_nonneg_left hu hb
  have h' := Rat.mul_le_mul_of_nonneg_right hm hs
  grind

theorem branch_small (b m s z : Rat) (hb : 0 < b)
    (hs : 12*b*s = m) (hz : 24*b*z ≤ m*m) : 2*z ≤ s*m := by
  have ht := congrArg (fun v => v*m) hs
  apply Rat.le_of_mul_le_mul_left _ hb
  grind

theorem split_budget (d w r : Rat)
    (hd : 12004*d ≤ 1) (hw : 12004*w ≤ 1) (hr : 12004*r ≤ 1) :
    6002*d + 9003*(w+r) ≤ 2 := by grind

theorem box_constant (n t : Rat) (ht : 96032*n*t ≤ 1) :
    12004*(8*n*t) ≤ 1 := by grind

theorem top_two (x y b c t : Rat) (hx : 0 < x) (hy : 0 < y)
    (ht : x*(1-b) ≤ t) (hu : y*(1-c) ≤ t) (hs : b+c ≤ 1) :
    x*y ≤ t*(x+y) := by
  have h0 := Rat.mul_le_mul_of_nonneg_right ht (Rat.le_of_lt hy)
  have h1 := Rat.mul_le_mul_of_nonneg_right hu (Rat.le_of_lt hx)
  have h2 := Rat.mul_le_mul_of_nonneg_right hs
    (Rat.mul_nonneg (Rat.le_of_lt hx) (Rat.le_of_lt hy))
  grind

#print axioms weight_count
#print axioms weight_lower
#print axioms exponent
#print axioms branch_small
#print axioms split_budget
#print axioms box_constant
#print axioms top_two
end Slice
