import Init

/- Independent finite coefficient calculation for the two groups of derivative
   slots. Once one of j slots is distinguished, the coefficient is the sum of
   choose j m * choose (k-1) (k-m) over 1 <= m <= k. -/
namespace Mixed
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | a+1, i+1 => choose a i + choose a (i+1)

def conv (a b : Nat → Nat) : Nat → Nat
  | 0 => a 0 * b 0
  | k+1 => a 0 * b (k+1) + conv (fun i => a (i+1)) b k

theorem vanish (r k : Nat) (h : r < k) : choose r k = 0 := by
  induction r generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ r ih =>
    cases k with
    | zero => omega
    | succ k => rw [choose, ih k (by omega), ih (k+1) (by omega)]

theorem lin (a c b : Nat → Nat) (k : Nat) :
    conv (fun i => a i + c i) b k = conv a b k + conv c b k := by
  induction k generalizing a c with
  | zero => simp only [conv, Nat.add_mul]
  | succ k ih =>
    simp only [conv, Nat.add_mul]
    rw [ ih (fun i => a (i+1)) (fun i => c (i+1))]
    omega

theorem nullRow (b : Nat → Nat) (k : Nat) :
    conv (fun _ => 0) b k = 0 := by
  induction k with
  | zero => simp [conv]
  | succ k ih => simp [conv, ih]

theorem one (r : Nat) : choose r 0 = 1 := by cases r <;> rfl

theorem vandermonde (j r k : Nat) :
    conv (choose j) (choose r) k = choose (j+r) k := by
  induction j generalizing k with
  | zero =>
    cases k with
    | zero => simp [conv, one]
    | succ k =>
      rw [conv, one, Nat.one_mul, Nat.zero_add]
      have h : (fun i => choose 0 (i+1)) = (fun _ => 0) := by funext i; rfl
      rw [h, nullRow, Nat.add_zero]
  | succ j ih =>
    cases k with
    | zero => simp [conv, one]
    | succ k =>
      rw [conv, one, Nat.one_mul, Nat.succ_add]
      conv => rhs; rw [choose]
      have h : (fun i => choose (j+1) (i+1)) =
          (fun i => choose j i + choose j (i+1)) := by funext i; rfl
      rw [h, lin (choose j) (fun i => choose j (i+1)), ih k, ← ih (k+1),
         ]
      conv => rhs; rhs; rw [conv, one, Nat.one_mul]
      omega

theorem mixedCoefficient (j k : Nat) :
    conv (fun i => choose j (i+1)) (choose k) k = choose (j+k) (k+1) := by
  have h := vandermonde j k (k+1)
  rw [conv, vanish k (k+1) (by omega), Nat.mul_zero, Nat.zero_add] at h
  exact h
#print axioms mixedCoefficient
end Mixed
