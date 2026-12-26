import Init

-- Coefficient sign in the proof of Lemma 4.2 of arXiv 2612.40351.
-- Exact rational sequences, with the moment ratios supplied as inequalities.
namespace MomentTail

def conv (m d : Nat → Rat) (k : Nat) : Nat → Rat
  | 0 => 0
  | i+1 => conv m d k i + d (i+1) * m (k-(i+1))

theorem shift (m d : Nat → Rat) (k : Nat) (r : Rat)
    (h : ∀ j, j < k → m (j+1) ≤ r * m j)
    (pos : ∀ i, 1 ≤ i → i ≤ k → 0 ≤ d i)
    (l : Nat) (hl : l ≤ k) : conv m d (k+1) l ≤ r * conv m d k l := by
  induction l with
  | zero => simp [conv]
  | succ i ih =>
    have a := ih (by omega)
    have b := Rat.mul_le_mul_of_nonneg_left (h (k-(i+1)) (by omega))
      (pos (i+1) (by omega) hl)
    simp only [conv, show k+1-(i+1) = k-(i+1)+1 by omega]
    grind

theorem nonneg (m d : Nat → Rat)
    (base : m 0 = 1)
    (ratios : ∀ k, ∃ r : Rat, 0 ≤ r ∧ m (k+1) = r*m k ∧
      ∀ j, j < k → m (j+1) ≤ r*m j)
    (recurrence : ∀ k, conv m d (k+1) k + ((k:Rat)+1)*d (k+1) = m (k+1)) :
    ∀ n, (∀ i, 1 ≤ i → i ≤ n → 0 ≤ d i) ∧ conv m d n n ≤ m n := by
  intro n
  induction n with
  | zero =>
    constructor
    · intro i h1 h2
      omega
    · rw [base, conv]
      decide
  | succ k ih =>
    obtain ⟨r,hr,eq,ratio⟩ := ratios k
    have a := shift m d k r ratio ih.1 k (by omega)
    have b := Rat.mul_le_mul_of_nonneg_left ih.2 hr
    have c := recurrence k
    have kp := Rat.natCast_nonneg (a := k)
    have hprod : ((k : Rat)+1)*0 ≤ ((k : Rat)+1)*d (k+1) := by grind
    have hn := Rat.le_of_mul_le_mul_left hprod (by grind)
    constructor
    · intro i hi him
      by_cases h : i = k+1
      · exact h.symm ▸ hn
      · exact ih.1 i hi (by omega)
    · rw [conv, Nat.sub_self, base]
      have u := Rat.mul_nonneg kp hn
      grind

#print axioms nonneg
end MomentTail
