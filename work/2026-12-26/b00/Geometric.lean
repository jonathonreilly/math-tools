import Init

namespace Geometric

-- A sum over eigenvalue labels. Label i represents c * 2^(i-n).
-- The common factor (c / 2^n)^k is omitted at moment order k.
def moment (k : Nat) (xs : List Nat) : Nat :=
  (xs.map (fun i => (2^i)^k)).sum

def copies : Nat → List Nat → List Nat
  | 0, _ => []
  | r+1, xs => xs ++ copies r xs

def labels : Nat → Bool → List Nat
  | 0, b => if b then [0] else []
  | n+1, b => (labels n b).map Nat.succ ++ copies (2^n) (labels n (!b))

theorem momentCopies (k r : Nat) (xs : List Nat) :
    moment k (copies r xs) = r * moment k xs := by
  induction r with
  | zero => simp [moment, copies]
  | succ r ih =>
    unfold moment at *
    rw [copies, List.map_append, List.sum_append, ih, Nat.succ_mul, Nat.add_comm]

theorem shifted (k : Nat) (xs : List Nat) :
    moment k (xs.map Nat.succ) = 2^k * moment k xs := by
  induction xs with
  | nil => simp [moment]
  | cons i xs ih =>
    unfold moment at *
    rw [List.map_cons, List.map_cons, List.sum_cons, ih,
        List.map_cons, List.sum_cons, Nat.mul_add]
    simp only [Nat.pow_succ, Nat.mul_pow, Nat.mul_comm]

theorem recurrence (n k : Nat) (b : Bool) :
    moment k (labels (n+1) b) =
      2^k * moment k (labels n b) + 2^n * moment k (labels n (!b)) := by
  rw [labels, ← shifted, ← momentCopies]
  simp only [moment, List.map_append, List.sum_append]

theorem matchMoments (n k : Nat) (h : k < n) :
    moment k (labels n true) = moment k (labels n false) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [recurrence, recurrence]
    simp only [Bool.not_true, Bool.not_false]
    by_cases e : k = n
    · rw [e, Nat.add_comm]
    · rw [ih (by omega)]

theorem fromCopies (r i : Nat) (xs : List Nat) (h : i ∈ copies r xs) :
    i ∈ xs := by
  induction r with
  | zero => simp [copies] at h
  | succ r ih =>
    rw [copies, List.mem_append] at h
    exact h.elim id ih

theorem edge (n : Nat) (b : Bool) (i : Nat) (h : i ∈ labels n b) :
    i ≤ n ∧ (i = n → b = true) := by
  induction n generalizing b i with
  | zero =>
    cases b <;> simp [labels] at h
    exact ⟨by omega, fun _ => rfl⟩
  | succ n ih =>
    rw [labels, List.mem_append] at h
    rcases h with h | h
    · obtain ⟨j, hj, rfl⟩ := List.mem_map.mp h
      obtain ⟨bound, atTop⟩ := ih b j hj
      exact ⟨by omega, fun eq => atTop (by omega)⟩
    · have bound := (ih (!b) i (fromCopies _ _ _ h)).1
      exact ⟨by omega, fun eq => by omega⟩

theorem reachesTop (n : Nat) : n ∈ labels n true := by
  induction n with
  | zero => simp [labels]
  | succ n ih =>
    rw [labels, List.mem_append]
    exact Or.inl (List.mem_map.mpr ⟨n, ih, rfl⟩)

#print axioms matchMoments
#print axioms edge
#print axioms reachesTop
end Geometric
