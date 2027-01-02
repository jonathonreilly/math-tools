import Std
namespace SignWindow

def sum (f : Rat → Rat) : List Rat → Rat
  | [] => 0
  | x :: xs => f x + sum f xs

theorem bounded (A t : Rat) (ht : 0 ≤ t) (xs : List Rat)
    (hb : ∀ x ∈ xs, -A ≤ x ∧ x ≤ A)
    (h : ∀ x ∈ xs, x ≤ t) :
    sum (fun x => x*x) xs + A * sum id xs ≤ sum (fun _ => 2*A*t) xs := by
  induction xs with
  | nil => simp only [sum]; grind
  | cons x xs ih =>
    have hx := hb x (by simp)
    have hxt := h x (by simp)
    have h1 : (x+A)*x ≤ (x+A)*t := by
      exact Rat.mul_le_mul_of_nonneg_left hxt (by grind)
    have h2 : (x+A)*t ≤ (2*A)*t := by
      exact Rat.mul_le_mul_of_nonneg_right (by grind) ht
    have hi := ih (fun y hy => hb y (by simp [hy])) (fun y hy => h y (by simp [hy]))
    simp only [sum, id_eq]
    grind

theorem positive (A t : Rat) (ht : 0 ≤ t) (xs : List Rat)
    (hb : ∀ x ∈ xs, -A ≤ x ∧ x ≤ A)
    (hv : sum (fun _ => 2*A*t) xs < sum (fun x => x*x) xs + A * sum id xs) :
    ∃ x ∈ xs, t < x := by
  apply Classical.byContradiction
  intro contra
  have hh : ∀ x ∈ xs, x ≤ t := by grind
  have hn := bounded A t ht xs hb hh
  grind

#print axioms positive
end SignWindow
