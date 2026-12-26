import Init

/- Arithmetic of the dyadic midpoint estimate. A k i n says the
   short-direction impurity at scale k with i long spatial axes
   is at most 1/n. Y k p means 711*p*G_long ≤ 160*G_short.
   The spectral inequalities and identification with correlations
   are hand arguments, encoded below as hypotheses. -/
namespace MidpointRate

theorem stepCost (p : Nat) (hp : 2 ≤ p) :
    40 * p^2 ≤ 2 * (5*p-1)^2 := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le hp
  have eq : 5*(2+q)-1 = 9+5*q := by omega
  rw [eq]
  have l : 40*(2+q)^2 = 160+160*q+40*(q*q) := by grind
  have r : 2*(9+5*q)^2 = 162+180*q+50*(q*q) := by grind
  rw [l, r]
  omega

theorem compareCost (p : Nat) (hp : 2 ≤ p) :
    711*p*80 ≤ 160*79*(5*p-1) := by omega

structure Rules (A : Nat → Nat → Nat → Prop) (Y : Nat → Nat → Prop) : Prop where
  turn : ∀ {k i n}, i < 3 → 1 ≤ n → A k i (2*n) → A k (i+1) n
  next : ∀ {k n d}, 2 ≤ n → 1 ≤ d → d ≤ 2*(n-1)^2 → A k 3 n → A (k+1) 0 d
  compare : ∀ {k n p}, 2 ≤ n → 711*p*80 ≤ 160*79*(n-1) →
    A k 3 n → A (k+1) 0 80 → Y k p

variable {A : Nat → Nat → Nat → Prop} {Y : Nat → Nat → Prop}

theorem advance (R : Rules A Y) {k p : Nat} (hp : 2 ≤ p)
    (h : A k 0 (40*p)) : A (k+1) 0 (40*p^2) ∧ Y k p := by
  have t1 := R.turn (k := k) (i := 0) (n := 20*p) (by decide) (by omega)
  have t2 := R.turn (k := k) (i := 1) (n := 10*p) (by decide) (by omega)
  have t3 := R.turn (k := k) (i := 2) (n := 5*p) (by decide) (by omega)
  rw [← Nat.mul_assoc] at t1 t2 t3
  have h3 := t3 (t2 (t1 h))
  have pp : 4 ≤ p^2 := Nat.pow_le_pow_left hp 2
  have le := stepCost p hp
  have f := R.next (k := k) (n := 5*p) (d := 40*p^2) (by omega) (by omega) le h3
  have g := R.next (k := k) (n := 5*p) (d := 80) (by omega) (by decide) (by omega) h3
  exact ⟨f, R.compare (by omega) (compareCost p hp) h3 g⟩

theorem dyadic (R : Rules A Y) (start : A 0 0 80) (j : Nat) :
    A j 0 (40 * 2^(2^j)) ∧ Y j (2^(2^j)) := by
  have hp (i : Nat) : 2 ≤ 2^(2^i) :=
    Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.one_le_pow _ _ (by decide : 0 < 2))
  have a (i : Nat) : A i 0 (40 * 2^(2^i)) := by
    induction i with
    | zero => exact start
    | succ i ih =>
      rw [Nat.pow_succ 2 i, Nat.pow_mul]
      exact (advance R (hp i) ih).1
  exact ⟨a j, (advance R (hp j) (a j)).2⟩

#print axioms stepCost
#print axioms compareCost
#print axioms dyadic
end MidpointRate
