import Std

/- Finite rational sums. Weights need not be normalized in either inequality.
   The sums over rows and columns use the same weight in doubled. -/
namespace FrameSums
variable {I : Type}

def total (w f : I → Rat) : List I → Rat
  | [] => 0
  | i::xs => w i * f i + total w f xs

theorem scale (w f : I → Rat) (l : List I) (a : Rat) :
    total w (fun i => a * f i) l = a * total w f l := by
  induction l with
  | nil => simp [total]
  | cons i xs ih => simp only [total, ih]; grind

theorem linear (w f g : I → Rat) (l : List I) (a b : Rat) :
    total w (fun i => a * f i + b * g i) l = a * total w f l + b * total w g l := by
  induction l with
  | nil => simp [total, Rat.add_zero]
  | cons i xs ih => simp only [total, ih]; grind

theorem mono (w f g : I → Rat) (l : List I) (hw : ∀ i, 0 ≤ w i) (h : ∀ i, f i ≤ g i) :
    total w f l ≤ total w g l := by
  induction l with
  | nil => simp [total]
  | cons i xs ih =>
    simp only [total]
    exact Rat.le_trans (Rat.add_le_add_right.mpr (Rat.mul_le_mul_of_nonneg_left (h i) (hw i)))
      (Rat.add_le_add_left.mpr ih)

theorem doubled (w : I → Rat) (l : List I) (M : I → I → Rat) (a b : Rat)
    (hw : ∀ i, 0 ≤ w i) (cross : ∀ i j, a * (M i i * M j j) ≤ b * (M i j * M j i)) :
    a * (total w (fun i => M i i) l)^2 ≤
    b * total w (fun i => total w (fun j => M i j * M j i) l) l := by
  have t := mono w
      (fun i => total w (fun j => a * (M i i * M j j)) l)
      (fun i => total w (fun j => b * (M i j * M j i)) l)
      l hw (fun i => mono w _ _ l hw (cross i))
  have inner (i : I) : total w (fun j => a * (M i i * M j j)) l =
      (a * total w (fun j => M j j) l) * M i i := by
    rw [scale w (fun j => M i i * M j j), scale w (fun j => M j j)]
    grind
  simp only [inner, scale w (fun j => _ * _)] at t
  rw [scale w (fun i => M i i), scale w (fun i => total w (fun j => M i j * M j i) l)] at t
  rw [show a * (total w (fun i => M i i) l)^2 =
    a * total w (fun i => M i i) l * total w (fun i => M i i) l by grind]
  exact t

theorem point (c u f : Rat) (hc : 0 ≤ c) (lo : u ≤ f) (hi : f ≤ c*u) :
    4*c*(f-1)^2 ≤ (c-1)^2 * 1 + (4*c*(u+c*u-2))*(f-1) := by
  rw [Rat.le_iff_sub_nonneg]
  have eq : (c-1)^2 * 1 + (4*c*(u+c*u-2))*(f-1) - 4*c*(f-1)^2 =
      (c+1-2*c*u)^2 + 4*c*((f-u)*(c*u-f)) := by grind
  rw [eq]
  apply Rat.add_nonneg
  · generalize c+1-2*c*u = y
    rcases Rat.nonneg_total y with h|h
    · rw [show y^2=y*y by grind]; exact Rat.mul_nonneg h h
    · rw [show y^2=(-y)*(-y) by grind]; exact Rat.mul_nonneg h h
  · exact Rat.mul_nonneg (Rat.mul_nonneg (by decide) hc)
      (Rat.mul_nonneg ((Rat.le_iff_sub_nonneg _ _).mp lo) ((Rat.le_iff_sub_nonneg _ _).mp hi))

theorem rowVariance (w f : I → Rat) (l : List I) (c u : Rat)
    (hc : 0 ≤ c) (hw : ∀ i, 0 ≤ w i) (lo : ∀ i, u ≤ f i) (hi : ∀ i, f i ≤ c*u)
    (centered : total w (fun i => f i - 1) l = 0) :
    4*c*total w (fun i => (f i-1)^2) l ≤ (c-1)^2 * total w (fun _ => 1) l := by
  have h := mono w (fun i => 4*c*(f i-1)^2)
    (fun i => (c-1)^2 * 1 + (4*c*(u+c*u-2))*(f i-1))
    l hw (fun i => point c u (f i) hc (lo i) (hi i))
  rw [scale w (fun i => (f i-1)^2), linear w (fun _ => 1) (fun i => f i-1),
      centered, Rat.mul_zero, Rat.add_zero] at h
  exact h

#print axioms doubled
#print axioms rowVariance
end FrameSums
