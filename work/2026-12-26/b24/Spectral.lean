import Init

/- Excited weights are listed after normalizing a top weight to one. -/
namespace Spectral
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def moment (k : Nat) : List R → R
  | [] => 0
  | a :: l => a^k + moment k l

theorem powNonneg (n : Nat) (a : R) (ha : 0 ≤ a) : 0 ≤ a^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ]
    exact OrderedRing.mul_nonneg ih ha

theorem dominate (l : List R) (h : ∀ a ∈ l, 0 ≤ a ∧ a ≤ 1) :
    0 ≤ moment 1 l ∧ moment 2 l ≤ moment 1 l := by
  induction l with
  | nil => simp [moment]
  | cons a l ih =>
    obtain ⟨hp,hu⟩ := h a (by simp)
    have sq := OrderedRing.mul_le_mul_of_nonneg_right hu hp
    obtain ⟨h1,h2⟩ := ih (fun b hb => h b (by simp [hb]))
    simp only [moment, Semiring.pow_one, Semiring.pow_two]
    grind

theorem small (l : List R) (h : ∀ a ∈ l, 0 ≤ a ∧ a ≤ 1)
    (purity : 6 * (1 + moment 1 l)^2 ≤ 11 * (1 + moment 2 l)) :
    6 * moment 1 l ≤ 5 := by
  obtain ⟨h1,h2⟩ := dominate l h
  by_cases high : 5 < 6 * moment 1 l
  · have pos : 0 < 1 + moment 1 l := by grind
    have contra := OrderedRing.mul_lt_mul_of_pos_right high pos
    grind
  · grind

theorem advance (k : Nat) (l : List R) (h : ∀ a ∈ l, 0 ≤ a ∧ a ≤ 1)
    (bound : 6 * moment 1 l ≤ 5) :
    6 * moment (k+1) l ≤ 5 * moment k l := by
  induction l with
  | nil => simp only [moment]; grind
  | cons a l ih =>
    have hp := (h a (by simp)).1
    have ht : ∀ b ∈ l, 0 ≤ b ∧ b ≤ 1 := fun b hb => h b (by simp [hb])
    have hn := (dominate l ht).1
    simp only [moment, Semiring.pow_one] at bound
    have ha : 6 * a ≤ 5 := by grind
    have tail := ih ht (by grind)
    have head := OrderedRing.mul_le_mul_of_nonneg_right ha (powNonneg k a hp)
    simp only [moment, Semiring.pow_succ]
    grind

theorem budget (k : Nat) (l : List R) (h : ∀ a ∈ l, 0 ≤ a ∧ a ≤ 1)
    (bound : 6 * moment 1 l ≤ 5) :
    6^(k+1) * moment (k+1) l ≤ 5^(k+1) := by
  induction k with
  | zero =>
    change 6^1 * moment 1 l ≤ 5^1
    simpa only [Semiring.pow_one] using bound
  | succ k ih =>
    have hn := powNonneg (k+1) (6:R) (by grind)
    have next := OrderedRing.mul_le_mul_of_nonneg_left (advance (k+1) l h bound) hn
    rw [Semiring.pow_succ (6:R) (k+1), Semiring.pow_succ (5:R) (k+1)]
    grind

theorem at64 (l : List R) (h : ∀ a ∈ l, 0 ≤ a ∧ a ≤ 1)
    (purity : 6 * (1 + moment 1 l)^2 ≤ 11 * (1 + moment 2 l)) :
    100000 * moment 64 l < 1 := by
  have hb : 6^64 * moment 64 l ≤ 5^64 := budget 63 l h (small l h purity)
  grind

#print axioms at64
end Spectral
