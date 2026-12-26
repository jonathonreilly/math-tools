import Init

namespace Pressure

-- The coefficients in the formal logarithmic budget, in integer units.
theorem telescope (a b c d e : Int) :
    16*a-e = 8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) := by
  omega

theorem budget (a b c d e r : Int)
    (h₁ : 2*a-b ≤ r) (h₂ : 2*b-c ≤ r) (h₃ : 2*c-d ≤ r) (h₄ : 2*d-e ≤ r) :
    16*a-e ≤ 15*r := by
  omega

-- Sum f(x + number of ones) over words of length n.
-- The true branch has an even number of zeros, the false branch an odd number.
def paritySum : Nat → Bool → (Int → Int) → Int → Int
  | 0, even, f, x => if even then f x else 0
  | n+1, even, f, x => paritySum n even f (x+1) + paritySum n (!even) f x

def diff : Nat → (Int → Int) → Int → Int
  | 0, f, x => f x
  | n+1, f, x => diff n f (x+1) - diff n f x

theorem signed (n : Nat) (f : Int → Int) (x : Int) :
    paritySum n true f x - paritySum n false f x = diff n f x := by
  induction n generalizing x with
  | zero => simp [paritySum, diff]
  | succ n ih =>
    simp only [paritySum, Bool.not_true, Bool.not_false, diff, ← ih]
    omega

theorem diffTimes (n : Nat) (f : Int → Int) (x : Int) :
    diff (n+1) (fun y => y * f y) x =
      x * diff (n+1) f x + ((n : Int) + 1) * diff n f (x+1) := by
  induction n generalizing x with
  | zero =>
    simp only [diff, Int.ofNat_zero]
    grind
  | succ n ih =>
    have d₂ : diff (n+2) f x = diff (n+1) f (x+1) - diff (n+1) f x := rfl
    have d₁ : diff (n+1) f (x+1) = diff n f (x+1+1) - diff n f (x+1) := rfl
    rw [diff, ih (x+1), ih x, d₂, d₁]
    grind

theorem constant (n : Nat) (x : Int) :
    diff (n+1) (fun _ => 1) x = 0 := by
  induction n generalizing x with
  | zero => simp [diff]
  | succ n ih => rw [diff, ih, ih, Int.sub_self]

theorem vanished (k n : Nat) (x : Int) (h : k < n) :
    diff n (fun y => y ^ k) x = 0 := by
  induction k generalizing n x with
  | zero =>
    cases n with
    | zero => omega
    | succ n => simpa only [Int.pow_zero] using constant n x
  | succ k ih =>
    cases n with
    | zero => omega
    | succ n =>
      have eq : (fun y : Int => y ^ (k+1)) = (fun y => y * y ^ k) := by
        funext y
        rw [Int.pow_succ, Int.mul_comm]
      rw [eq, diffTimes, ih (n+1) x (by omega), ih n (x+1) (by omega)]
      simp

theorem matched (n k : Nat) (h : k < n) :
    paritySum n true (fun y => y ^ k) 1 = paritySum n false (fun y => y ^ k) 1 := by
  have eq := signed n (fun y => y ^ k) 1
  rw [vanished k n 1 h] at eq
  omega

#print axioms telescope
#print axioms budget
#print axioms matched
end Pressure
