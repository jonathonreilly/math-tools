import Init
/- Quantitative checks after Fourier and transfer reduction. All dimensions
   are included in a finite partial sum. Fourier inversion is a hand proof. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Winding
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- S j is the partial cost in dimensions 2 through j+1.
theorem spinSum (C : R) (d S : Nat → R) (hd : d 0 = 0)
    (inc : ∀ i, d (i+1) = d i + 1) (hc : 0 ≤ C) (hz : S 0 = 0)
    (step : ∀ i : Nat, (d i+2)^2 * (S (i+1)-S i) ≤ C) (j : Nat) :
    S j ≤ C := by
  have hp : ∀ i, 0 ≤ d i := by
    intro i
    induction i with
    | zero => rw [hd]; exact Std.le_refl _
    | succ i ih => rw [inc]; grind
  have bound : ∀ i : Nat, C ≤ (d i+1) * (C-S i) := by
    intro i
    induction i with
    | zero => rw [hz,hd]; grind
    | succ i ih =>
      rw [inc]
      have hi := hp i
      have hstep := step i
      have hi1 : 0 < d i+1 := by grind
      have hi2 : 0 < d i+2 := by grind
      have h' := mul_le_mul_of_nonneg_left ih (Std.le_of_lt hi2)
      have hs : (d i+2)*(d i+1)*(S (i+1)-S i) ≤ C := by
        by_cases h : S i ≤ S (i+1)
        · have := mul_nonneg (Std.le_of_lt hi2) (show 0 ≤ S (i+1)-S i by grind)
          grind
        · have := mul_nonneg (mul_nonneg (Std.le_of_lt hi2) (Std.le_of_lt hi1))
            (show 0 ≤ S i-S (i+1) by grind)
          grind
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left hi1).mp
      grind
  have hj := hp j
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left
    (show 0 < d j+1 by grind)).mp
  have := bound j
  grind

theorem projectionStep (single double err : R)
    (h : 0 ≤ single) (h' : single ≤ err)
    (g : 0 ≤ double) (g' : double ≤ err) :
    -(2*err) ≤ 2*single-double ∧ 2*single-double ≤ 2*err := by grind

theorem projectionSum (a b c d x : R)
    (ha : -(16*x) ≤ a ∧ a ≤ 16*x) (hb : -(16*x) ≤ b ∧ b ≤ 16*x)
    (hc : -(16*x) ≤ c ∧ c ≤ 16*x) (hd : -(16*x) ≤ d ∧ d ≤ 16*x) :
    -(240*x) ≤ 8*a+4*b+2*c+d ∧ 8*a+4*b+2*c+d ≤ 240*x := by grind

theorem separationCost (s : List R) (M : R)
    (hs : ∀ x ∈ s, 0 ≤ x ∧ x ≤ M) :
    (s.map fun x => x^2).sum ≤ M*s.sum := by
  induction s with
  | nil => simp; grind
  | cons x xs ih =>
    have h := hs x (List.mem_cons_self ..)
    have := mul_le_mul_of_nonneg_right h.2 h.1
    have hl := ih (fun y h => hs y (List.mem_cons_of_mem x h))
    rw [List.map_cons, List.sum_cons, List.sum_cons]
    grind

#print axioms spinSum
#print axioms projectionStep
#print axioms projectionSum
#print axioms separationCost
end Winding
