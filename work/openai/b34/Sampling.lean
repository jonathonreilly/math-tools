import Std

namespace Sampling

-- Falling products count ordered draws without replacement.
def falling (n : Nat) : Nat → Nat
  | 0 => 1
  | b + 1 => falling n b * (n - b)

theorem ratio_step (h N b : Nat) (hN : h ≤ N) :
    N * (h - b) ≤ h * (N - b) := by
  by_cases small : h ≤ b
  · rw [Nat.sub_eq_zero_of_le small, Nat.mul_zero]
    exact Nat.zero_le _
  · have bh : b ≤ h := by omega
    have bN : b ≤ N := by omega
    have e1 : N * (h - b) + N * b = N * h := by
      rw [← Nat.mul_add, Nat.sub_add_cancel bh]
    have e2 : h * (N - b) + h * b = N * h := by
      rw [← Nat.mul_add, Nat.sub_add_cancel bN, Nat.mul_comm h N]
    have hb := Nat.mul_le_mul_right b hN
    omega

-- For b ≤ N, this is the inclusion probability bound with denominators cleared.
theorem inclusion_bound (h N b : Nat) (hN : h ≤ N) :
    N^b * falling h b ≤ h^b * falling N b := by
  induction b with
  | zero => simp [falling]
  | succ b ih =>
    simp only [falling, Nat.pow_succ]
    calc
      _ = (N^b * falling h b) * (N * (h - b)) := by ac_rfl
      _ ≤ (h^b * falling N b) * (h * (N - b)) :=
        Nat.mul_le_mul ih (ratio_step h N b hN)
      _ = _ := by ac_rfl

def hits : List Bool → Nat
  | [] => 0
  | false :: tail => hits tail
  | true :: tail => hits tail + 1

-- A bit equal to true imposes inclusion. False imposes no constraint.
-- f counts samples satisfying all imposed inclusions, aggregated over
-- any number of rows. Expand the product of 1 + c * indicator at m sites.
def weighted (f : List Bool → Nat) (c : Nat) : Nat → List Bool → Nat
  | 0, bits => f bits
  | m + 1, bits =>
    weighted f c m (false :: bits) + c * weighted f c m (true :: bits)

theorem overlap_bound (f : List Bool → Nat) (N h c total : Nat)
    (m : Nat) (bits : List Bool)
    (bound : ∀ bs : List Bool, bs.length = m + bits.length →
      N^(hits bs) * f bs ≤ total * h^(hits bs)) :
    N^(hits bits) * N^m * weighted f c m bits ≤
      total * h^(hits bits) * (N+c*h)^m := by
  induction m generalizing bits with
  | zero =>
    simpa [weighted] using bound bits (by simp)
  | succ m ih =>
    have h0 := ih (false :: bits) (by
      intro bs hbs
      apply bound
      simp only [List.length_cons] at hbs
      omega)
    have h1 := ih (true :: bits) (by
      intro bs hbs
      apply bound
      simp only [List.length_cons] at hbs
      omega)
    simp only [hits, Nat.pow_succ] at h0 h1
    have hsum := Nat.add_le_add (Nat.mul_le_mul_left N h0)
      (Nat.mul_le_mul_left c h1)
    rw [weighted, Nat.pow_succ, Nat.pow_succ]
    grind

theorem sparse_cost (f : List Bool → Nat) (N h total m : Nat)
    (bound : ∀ bs : List Bool, bs.length = m →
      N^(hits bs) * f bs ≤ total * h^(hits bs)) :
    N^m * weighted f 15 m [] ≤ total * (N+15*h)^m := by
  simpa [hits] using overlap_bound f N h 15 total m [] (by simpa using bound)

#print axioms ratio_step
#print axioms inclusion_bound
#print axioms overlap_bound
#print axioms sparse_cost

end Sampling
