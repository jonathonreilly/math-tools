import Std
/- Arithmetic in the asymmetric grid argument. Integer variables allow arbitrary translations.
   All interval endpoints below are relative to the cell origin. -/
namespace Grid

-- Points in copies of [lo,hi) belonging to distinct periods.
theorem copies (a b u v p lo hi r : Int) (ordered : a < b)
    (hp : 0 ≤ p) (gap : hi-lo+r ≤ p) (hu : u < hi) (hv : lo ≤ v) :
    a*p + u + r ≤ b*p + v := by
  have h := Int.mul_le_mul_of_nonneg_right (show a+1 ≤ b by omega) hp
  rw [Int.add_mul, Int.one_mul] at h
  omega

-- A vertical segment has x residue u, a horizontal one has residue v.
theorem mixed (a b u v p r : Int) (hp : 0 ≤ p)
    (h0 : 0 ≤ u) (h1 : u < r) (h2 : 2*r ≤ v) (h3 : v < p-r) :
    a*p + u + r ≤ b*p + v ∨ b*p + v + r ≤ a*p + u := by
  by_cases h : a ≤ b
  · have := Int.mul_le_mul_of_nonneg_right h hp
    omega
  · right
    have := Int.mul_le_mul_of_nonneg_right (show b+1 ≤ a by omega) hp
    rw [Int.add_mul, Int.one_mul] at this
    omega

-- Outside the two cleanable families only a horizontal stripe and
-- one of two short x intervals remain.
theorem corner (x y p r : Int)
    (na : ¬ (r ≤ x ∧ r ≤ y))
    (nv : ¬ (x < r ∧ r ≤ y))
    (nh : ¬ (2*r ≤ x ∧ x < p-r ∧ y < r)) :
    y < r ∧ (x < 2*r ∨ p-r ≤ x) := by omega

theorem frame (r s l d : Int) (hr : 1 ≤ r) (hs : s ≤ l) (hl : 4*r*l ≤ d) :
    s*s - (s-2*r)*(s-2*r) < d := by
  have h := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ 4*r by omega)
  have h' := Int.mul_le_mul_of_nonneg_left hr (show 0 ≤ r by omega)
  grind

theorem period (r l d : Int) (hr : 1 ≤ r) (hd : d < 4*r*(l+1)) :
    d ≤ 4*r*(l+r) := by
  have := Int.mul_le_mul_of_nonneg_left (show l+1 ≤ l+r by omega)
    (show 0 ≤ 4*r by omega)
  omega

theorem finish (r d p k n : Int) (hr : 0 ≤ r) (hk : 0 ≤ k) (hd : 0 ≤ d)
    (upper : d ≤ 4*r*p) (avg : k*(p*p) ≤ 3*r*r*n) :
    k*d*d ≤ 48*r*r*r*r*n := by
  have h := Int.mul_le_mul_of_nonneg_right upper hd
  have h' := Int.mul_le_mul_of_nonneg_left upper (show 0 ≤ 4*r*p by omega)
  have h'' := Int.mul_le_mul_of_nonneg_left (Int.le_trans h h') hk
  have h3 := Int.mul_le_mul_of_nonneg_left avg
    (Int.mul_nonneg (Int.mul_nonneg (show (0:Int) ≤ 16 by decide) hr) hr)
  grind

theorem small (r d k n : Int) (hk : 0 ≤ k) (hd : 0 ≤ d)
    (upper : d ≤ 4*r*r) (kn : k ≤ n) :
    k*d*d ≤ 48*r*r*r*r*n := by
  have h := Int.mul_le_mul_of_nonneg_right upper hd
  have h' := Int.mul_le_mul_of_nonneg_left upper (show 0 ≤ 4*r*r by omega)
  have h'' := Int.mul_le_mul_of_nonneg_left (Int.le_trans h h') hk
  have h3 := Int.mul_le_mul_of_nonneg_right (show k ≤ 3*n by omega)
    (Int.mul_nonneg (show 0 ≤ 4*r*r by omega) (show 0 ≤ 4*r*r by omega))
  grind

#print axioms copies
#print axioms mixed
#print axioms corner
#print axioms frame
#print axioms period
#print axioms finish
#print axioms small
end Grid
