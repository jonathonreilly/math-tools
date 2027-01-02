import Init
open Std Lean Grind

namespace Flux
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Normalized heat trace split by an involution. p is the top fraction.
theorem twist {e o p r : R} (total : e+o=1) (ratio : e-o=r) (even : p ≤ e) :
    2*p-1 ≤ r := by grind

-- Purity lies between the squared top fraction and the top fraction.
theorem purity (xs : List R) {p : R} (m : p + xs.sum = 1)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ p) :
    p*p ≤ p*p + (xs.map (fun x => x*x)).sum ∧
    p*p + (xs.map (fun x => x*x)).sum ≤ p := by
  have aux : ∀ ys : List R, (∀ y ∈ ys, 0 ≤ y ∧ y ≤ p) →
      0 ≤ (ys.map (fun y => y*y)).sum ∧ (ys.map (fun y => y*y)).sum ≤ p*ys.sum := by
    intro ys
    induction ys with
    | nil => simp; grind
    | cons y ys ih =>
      intro hys
      have hy := hys y (by simp)
      have rest := ih (fun z hz => hys z (by simp [hz]))
      have hn := OrderedRing.mul_nonneg hy.1 hy.1
      have hm := OrderedRing.mul_le_mul_of_nonneg_right hy.2 hy.1
      simp only [List.map_cons, List.sum_cons]
      have eq : p*(y+ys.sum) = p*y+p*ys.sum := by grind
      grind
  have tail := aux xs h
  have sum : p*p + p*xs.sum = p := by
    have eq : p*p + p*xs.sum = p*(p+xs.sum) := by grind
    rw [eq,m]; grind
  grind

theorem obstruction {a b r p : R} (bad : 16*a ≤ 1) (good : 16*b ≤ 1)
    (split : r=a+b) (tw : 2*p-1 ≤ r) :
    8*r ≤ 1 ∧ 16*p ≤ 9 := by grind

theorem necessary {p r z : R} (hu : z ≤ p) (hl : 799 ≤ 800*z)
    (tw : 2*p-1 ≤ r) : 399 ≤ 400*r := by grind

theorem constants :
    256 * 2^9 ≤ 5^9 ∧ 2*100 ≤ 255 ∧ 11^5 ≤ 2*10^5 ∧
    2*16 ≤ 100 ∧ 16*12 ≤ 192 ∧ 9*3001 < 16*3000 := by decide +kernel

#print axioms twist
#print axioms purity
#print axioms obstruction
#print axioms necessary
#print axioms constants
end Flux
