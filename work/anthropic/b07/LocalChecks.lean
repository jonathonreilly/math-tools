import Std

/- Two local checks for tools/coded-potentials.md and tools/sparse-exact.md.
   All decimals in the first part use denominator 1000. -/
namespace LocalChecks

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

abbrev Pair := Nat × Nat
def ext : Pair := (1035, 1035)
def child : Pair := (1190, 830)
def fresh : Pair := (1340, 640)
def inputs := [child, child.swap, fresh, fresh.swap]
def gain := 1035 * 1019

-- Clear 4 w₀ w₁ and the common scale.
def rankZero (w y z : Pair) : Bool :=
  decide ((y.1 * z.1 + y.1 * z.2 + y.2 * z.1) * w.2 + y.2 * z.2 * w.1
    ≤ 4000 * w.1 * w.2)

-- Isolate the term with the square root. Check the sign before squaring.
def rankOne (w z : Pair) : Bool :=
  let u := 2 * w.1 * 1000^2
  let a := gain * z.1
  decide (a ≤ u ∧ (gain * z.2)^2 * w.1 ≤ (u - a)^2 * w.2)

-- Take fourth powers.
def rankTwo (w : Pair) : Bool :=
  decide (gain^8 ≤ 1000^12 * w.1^3 * w.2)

-- Rank zero is symmetric in y,z. Check both positions explicitly.
theorem tableZero :
    ([child, (1250, 750)].all (fun w => rankZero w ext ext) &&
     [child, (1200, 800)].all (fun w =>
       inputs.all (fun y => rankZero w y ext && rankZero w ext y)) &&
     [child, (1150, 850)].all (fun w =>
       inputs.all (fun y => inputs.all (rankZero w y)))) = true := by decide +kernel

theorem tableOne :
    ([fresh, (1300, 700)].all (fun w => rankOne w ext) &&
     [child, (1250, 750)].all (fun w => inputs.all (rankOne w))) = true := by decide +kernel

theorem tableTwo : [fresh, (1300, 700)].all rankTwo = true := by decide +kernel

-- Pascal rows, extended by zero beyond the end.
def row : Nat → Nat → Nat
  | 0 => fun k => if k = 0 then 1 else 0
  | n+1 => fun
    | 0 => 1
    | k+1 => row n k + row n (k+1)

theorem colZero (n : Nat) : row n 0 = 1 := by cases n <;> rfl

theorem beyond (n h : Nat) (gt : n < h) : row n h = 0 := by
  induction n generalizing h with
  | zero => simp [row, Nat.ne_of_gt gt]
  | succ n ih =>
    cases h with
    | zero => omega
    | succ h => simp [row, ih h (by omega), ih (h+1) (by omega)]

-- This is the signed partial sum with coefficient +1 on the final term.
def alternating (d : Nat) : Nat → Int
  | 0 => (row d 0 : Int)
  | h+1 => (row d (h+1) : Int) - alternating d h

theorem cancellation (n h : Nat) : alternating (n+1) h = (row n h : Int) := by
  induction h with
  | zero => simp [alternating, colZero]
  | succ h ih =>
    rw [alternating, ih]
    change ((row n h + row n (h+1) : Nat) : Int) - (row n h : Int) = (row n (h+1) : Int)
    omega

theorem vanishing (n h : Nat) (le : n + 1 ≤ h) : alternating (n+1) h = 0 := by
  rw [cancellation, beyond n h le]
  rfl

#print axioms tableZero
#print axioms tableOne
#print axioms tableTwo
#print axioms colZero
#print axioms beyond
#print axioms cancellation
#print axioms vanishing
end LocalChecks
