import Std

/- Integer arithmetic after clearing denominators. A cut is a nontrivial
   subset containing the first edge, indexed from 0 to 6. -/
namespace LocalSwitch

def sum7 (f : Fin 7 → Nat) : Nat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6

theorem cutCharge (charge mixed : Fin 7 → Nat) (total : Nat)
    (hinv : ∀ i, charge i ≤ mixed i) (hpos : sum7 charge ≤ total) :
    sum7 charge ≤ sum7 (fun i => min total (mixed i)) := by
  have aux (i : Fin 7) : charge i ≤ min total (mixed i) := by
    apply Nat.le_min.mpr
    constructor
    · unfold sum7 at hpos
      match i with
      | 0 | 1 | 2 | 3 | 4 | 5 | 6 => omega
    · exact hinv i
  have h0 := aux 0
  have h1 := aux 1
  have h2 := aux 2
  have h3 := aux 3
  have h4 := aux 4
  have h5 := aux 5
  have h6 := aux 6
  dsimp only [sum7]
  omega

theorem localRate (u g e bad : Nat)
    (ha : 2^28 * g ≤ u) (hb : 2^28 * e ≤ u) (hc : 2^28 * bad ≤ u) :
    2^24 * (7 * (g + e) + 2 * bad) ≤ u := by omega

theorem smallBoxCost : 48 * 16 ≤ 2^20 ∧ 260 * 16 ≤ 8192 := by decide

theorem n_le_pow (n : Nat) : n ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    have h : 0 < 2^n := Nat.pow_pos (by decide)
    omega

theorem pathRate (n m : Nat) (h : n ≤ 4*m) :
    4^n * (n * 8^n) ≤ 2^(24*m) := by
  calc
    _ ≤ 4^n * (2^n * 8^n) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (n_le_pow n))
    _ = 2^(6*n) := by
      rw [← Nat.mul_pow, ← Nat.mul_pow, Nat.pow_mul]
    _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)

#print axioms cutCharge
#print axioms localRate
#print axioms smallBoxCost
#print axioms pathRate
end LocalSwitch
