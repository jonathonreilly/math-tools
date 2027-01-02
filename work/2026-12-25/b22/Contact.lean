-- Generic selection of a fixed side at each precision.
-- hit j k means success at side multiplier n * 2^j and cutoff k.
-- The score can, for example, be the rounded-down scaled trace ratio.
namespace Contact

def Often (P : Nat → Prop) : Prop := ∀ n, ∃ k, n ≤ k ∧ P k
def Late (P : Nat → Prop) : Prop := ∃ n, ∀ k, n ≤ k → P k

theorem eventually_not {P : Nat → Prop} (h : ¬Often P) :
    Late (fun k => ¬P k) := by
  apply Classical.byContradiction
  intro bad
  apply h
  intro n
  apply Classical.byContradiction
  intro hn
  exact bad ⟨n, fun k hk hpk => hn ⟨k, hk, hpk⟩⟩

theorem finite_window {P : Nat → Nat → Prop} (h : ∀ i, Late (P i)) (m : Nat) :
    Late (fun k => ∀ i, i ≤ m → P i k) := by
  induction m with
  | zero =>
    obtain ⟨n, hn⟩ := h 0
    exact ⟨n, fun k hk i hi => by
      have hi0 : i = 0 := by omega
      subst i
      exact hn k hk⟩
  | succ m ih =>
    obtain ⟨a, ha⟩ := ih
    obtain ⟨b, hb⟩ := h (m+1)
    refine ⟨a+b, ?_⟩
    intro k hk i hi
    by_cases h' : i ≤ m
    · exact ha k (by omega) i h'
    · have he : i = m+1 := by omega
      subst i
      exact hb k (by omega)

theorem maximum {P : Nat → Prop} (h : P 0) (n : Nat) :
    ∃ b, P b ∧ b ≤ n ∧ ∀ t, t ≤ n → P t → t ≤ b := by
  induction n with
  | zero => exact ⟨0, h, Nat.le_refl _, fun _ ht _ => ht⟩
  | succ n ih =>
    by_cases hn : P (n+1)
    · exact ⟨n+1, hn, Nat.le_refl _, fun _ ht _ => ht⟩
    · obtain ⟨b, hp, hb, hu⟩ := ih
      refine ⟨b, hp, by omega, ?_⟩
      intro t ht hpt
      have hne : t ≠ n+1 := fun e => hn (e ▸ hpt)
      exact hu t (by omega) hpt

-- No joint bound on the cutoff at all sides is used.
theorem select (hit : Nat → Nat → Prop) (score : Nat → Nat → Nat)
    (n : Nat) (bounded : ∀ j k, score j k ≤ n)
    (failure : ¬∃ j, Often (hit j)) (m : Nat) :
    ∃ b j, b ≤ n ∧
      (∀ l, Late (fun k => score l k ≤ b)) ∧
      Often (fun k => score j k = b ∧
        ∀ i, i ≤ m → ¬hit (j+i) k ∧ score (j+i) k ≤ b) := by
  let P : Nat → Prop := fun t => ∃ j, Often (fun k => t ≤ score j k)
  have start : P 0 := ⟨0, fun n => ⟨n, Nat.le_refl _, Nat.zero_le _⟩⟩
  obtain ⟨b, ⟨j, hj⟩, hb, high⟩ := maximum start n
  have upper (l : Nat) : Late (fun k => score l k ≤ b) := by
    have rare : ¬Often (fun k => b+1 ≤ score l k) := by
      intro h
      obtain ⟨k, _, hk⟩ := h 0
      have hbound : b+1 ≤ n := Nat.le_trans hk (bounded l k)
      have hbad := high (b+1) hbound ⟨l, h⟩
      omega
    obtain ⟨a, ha⟩ := eventually_not rare
    exact ⟨a, fun k hk => by have := ha k hk; omega⟩
  have each (i : Nat) : Late (fun k => ¬hit (j+i) k ∧ score (j+i) k ≤ b) := by
    have rare : ¬Often (hit (j+i)) := fun h => failure ⟨j+i, h⟩
    obtain ⟨a, ha⟩ := eventually_not rare
    obtain ⟨c, hc⟩ := upper (j+i)
    exact ⟨a+c, fun k hk => ⟨ha k (by omega), hc k (by omega)⟩⟩
  obtain ⟨a, ha⟩ := finite_window each m
  refine ⟨b, j, hb, upper, ?_⟩
  intro N
  obtain ⟨k, hk, hv⟩ := hj (N+a)
  have hall := ha k (by omega)
  have hi : score j k ≤ b := (hall 0 (Nat.zero_le _)).2
  exact ⟨k, by omega, Nat.le_antisymm hi hv, hall⟩

#print axioms select
end Contact
