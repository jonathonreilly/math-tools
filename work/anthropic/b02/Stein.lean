-- Natural-number certificates for the six-event test. No downloaded imports.
import Init
set_option autoImplicit false
namespace Six

def f : Nat → Nat
  | 0 => 0
  | 1 => 2
  | 2 => 6
  | 3 => 26
  | 4 => 158
  | 5 => 1266
  | _ => 12662

def hit (k : Nat) := if k ≥ 6 then 1 else 0

theorem tailConst (k : Nat) (h : 6 ≤ k) : f k = 12662 := by
  have : k = k - 6 + 6 := by omega
  rw [this]
  rfl

theorem test (k : Nat) :
    f (k+1) + 139284 * hit k ≤ 2 + 2*k*f k := by
  by_cases h : 6 ≤ k
  · rw [tailConst k h, tailConst (k+1) (by omega), hit, if_pos h]
    omega
  · have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
    rcases this with h|h|h|h|h|h <;> subst k <;> decide

theorem steps (k : Nat) : f k ≤ f (k+1) ∧ f (k+1) ≤ f k + 11396 := by
  by_cases h : 6 ≤ k
  · rw [tailConst k h, tailConst (k+1) (by omega)]
    decide
  · have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
    rcases this with h|h|h|h|h|h <;> subst k <;> decide

theorem telescope (k d : Nat) :
    f k ≤ f (k+d) ∧ f (k+d) ≤ f k + 11396*d := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := steps (k+d)
    change f k ≤ f (k+d+1) ∧ f (k+d+1) ≤ f k + 11396*(d+1)
    rw [Nat.mul_succ]
    omega

-- Sum against a common denominator. General real-valued integration is by hand.
def total (g : Nat → Nat) : List Nat → Nat
  | [] => 0
  | k::ks => g k + total g ks

theorem integrated (ks : List Nat) :
    total (fun k => f (k+1)) ks + 139284 * total hit ks ≤
      2 * ks.length + 2 * total (fun k => k * f k) ks := by
  induction ks with
  | nil => decide
  | cons k ks ih =>
    simp only [total, List.length_cons, Nat.mul_add, Nat.mul_succ]
    have h := test k
    rw [Nat.mul_assoc] at h
    omega

theorem charge (ks : List Nat) (pairs : Nat)
    (charging : 2 * total (fun k => k * f k) ks ≤
        total (fun k => f (k+1)) ks + 22792 * pairs) :
    69642 * total hit ks ≤ ks.length + 11396 * pairs := by
  have h := integrated ks
  omega

theorem finitePrice (d : Nat) (hd : 512 ≤ d) :
    65536 * (8 * d^2 + 11396 * 9) ≤ 69642 * (8 * d^2) := by
  have h : 512^2 ≤ d^2 := by
    rw [Nat.pow_two, Nat.pow_two]
    exact Nat.mul_le_mul hd hd
  omega

theorem headroom : 16 * 4000 < 65535 := by decide
theorem budget : 39 * 65535 + 16 * 4000 < 40 * 65535 := by decide

-- For r = n/(n+1), common denominator (2n+1)(n+1)^2.
theorem oddsSharp (n : Nat) :
    n*(n+1)^2 = (n+1)*n^2 + (n+1)*n := by
  simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]

theorem noFixedLoss (n : Nat) (hn : 0 < n) :
    (n+1)*n^2 + n*n < n*(n+1)^2 := by
  rw [oddsSharp, Nat.add_mul n 1 n, Nat.one_mul]
  omega

#print axioms test
#print axioms steps
#print axioms telescope
#print axioms integrated
#print axioms charge
#print axioms finitePrice
#print axioms headroom
#print axioms budget
#print axioms oddsSharp
#print axioms noFixedLoss
end Six
