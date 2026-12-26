import Init

namespace SU2Tail

-- Counts the occurrences of dimension 2*t+1 for fixed first factor 2*r+1.
def row (r t : Nat) : Nat → Nat
  | 0 => 0
  | s+1 => row r t s +
    if r ≤ s+t ∧ s ≤ r+t ∧ t ≤ r+s then 1 else 0

theorem rowInterval (r t N : Nat) :
    row r t N ≤ min N (r+t+1) - (r-t) := by
  induction N with
  | zero => simp [row]
  | succ s ih =>
    rw [row]
    split <;> omega

theorem rowBudget (r t N : Nat) : row r t N ≤ 2*t+1 := by
  have h := rowInterval r t N
  omega

def multiplicity (N t : Nat) : Nat → Nat
  | 0 => 0
  | r+1 => multiplicity N t r + row r t N

theorem budget (N t R : Nat) : multiplicity N t R ≤ R*(2*t+1) := by
  induction R with
  | zero => simp [multiplicity]
  | succ r ih =>
    rw [multiplicity, Nat.succ_mul]
    exact Nat.add_le_add ih (rowBudget r t N)

theorem rowZero (r t N : Nat) (high : r+N ≤ t) : row r t N = 0 := by
  induction N with
  | zero => rfl
  | succ s ih =>
    rw [row, ih (by omega)]
    split <;> omega

theorem support (N t R : Nat) (high : R+N ≤ t+1) :
    multiplicity N t R = 0 := by
  induction R with
  | zero => rfl
  | succ r ih =>
    rw [multiplicity, ih (by omega), rowZero r t N (by omega)]

theorem fourthPower (N t : Nat) :
    multiplicity N t N ≤ N*(2*t+1) ∧
    (4*N ≤ 2*t+1 → multiplicity N t N = 0) := by
  exact ⟨budget N t N, fun h => support N t N (by omega)⟩

#print axioms fourthPower
end SU2Tail
