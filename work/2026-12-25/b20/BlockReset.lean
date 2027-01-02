import Std

namespace BlockReset

-- m,n are the projected row components, s,t residual row lengths.
theorem gramDifference (m n s t : Rat) :
    (m*n-s*t)^2 - (m^2-s^2)*(n^2-t^2) = (m*t-n*s)^2 := by grind only

theorem lower (m n s t u v a : Rat)
    (hm : 0 ≤ m) (ht : 0 ≤ t)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (ha : 0 ≤ a)
    (bu : u = 0 ∨ (s ≤ m ∧ u*u = m*m-s*s))
    (bv : v = 0 ∨ (t ≤ n ∧ v*v = n*n-t*t))
    (gram : m*n-s*t ≤ a) : u*v ≤ a := by
  rcases bu with rfl | ⟨sm, uu⟩
  · rw [Rat.zero_mul]; exact ha
  rcases bv with rfl | ⟨tn, vv⟩
  · rw [Rat.mul_zero]; exact ha
  have pos := Rat.mul_nonneg hu hv
  have st := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right sm ht)
    (Rat.mul_le_mul_of_nonneg_left tn hm)
  have sq (x : Rat) : 0 ≤ x*x := by
    rcases Rat.nonneg_total x with p | p
    · exact Rat.mul_nonneg p p
    · rw [show x*x = (-x)*(-x) by grind only]; exact Rat.mul_nonneg p p
  have diff : 0 ≤ (m*n-s*t-u*v)*(m*n-s*t+u*v) := by
    rw [show (m*n-s*t-u*v)*(m*n-s*t+u*v) =
      (m*n-s*t)^2-u*u*(v*v) by grind only, uu, vv]
    have e := gramDifference m n s t
    have hx := sq (m*t-n*s)
    grind
  by_cases ok : u*v ≤ a
  · exact ok
  · have p : 0 < m*n-s*t+u*v := by grind
    have b := Rat.le_of_mul_le_mul_right
      (show 0*(m*n-s*t+u*v) ≤ (m*n-s*t-u*v)*(m*n-s*t+u*v) by
        rw [Rat.zero_mul]; exact diff) p
    grind

-- l = 1-d and b = squared length of the minorizing vector.
theorem residual (l d b h : Rat) (hl : d ≤ l)
    (hb : l-d ≤ b) (hh : h ≤ l*l+d*d-b*b) : h ≤ 2*l*d := by
  have g : 0 ≤ (b-(l-d))*(b+(l-d)) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem blockedExample :
    (2:Rat)*((1+(3/5)^32)^128-1) < 1/3001 := by decide +kernel

#print axioms gramDifference
#print axioms lower
#print axioms residual
#print axioms blockedExample
end BlockReset
