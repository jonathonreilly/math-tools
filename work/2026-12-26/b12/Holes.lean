import Std

/- Independent finite calculation for the first five base-five rows.
A list is a list of available positions. Each position is used at most once. -/
namespace Holes

def represent : List Nat → Nat → Prop
  | [], n => n = 0
  | a :: xs, n => represent xs n ∨ (a ≤ n ∧ represent xs (n-a))

def pack : List Nat → Nat
  | [] => 1
  | a :: xs => let p := pack xs; p ||| (p <<< a)

theorem exactBits (xs : List Nat) (n : Nat) :
    (pack xs).testBit n = true ↔ represent xs n := by
  induction xs generalizing n with
  | nil => exact Nat.testBit_one_eq_true_iff_self_eq_zero
  | cons a xs ih =>
    simp only [pack, Nat.testBit_or, Nat.testBit_shiftLeft, Bool.or_eq_true,
      Bool.and_eq_true, decide_eq_true_eq, ih, represent]

def starts : List Nat := (List.range 5).flatMap fun a =>
  (List.range (a+1)).map fun j => (5^a+5^j)/2

def exceptions : List Nat := [2, 7, 10, 11, 12, 27, 35, 50, 51, 52, 55, 60, 135, 255]

def flags : List Nat → Nat
  | [] => 0
  | a :: xs => 2^a ||| flags xs

theorem bitFlags (xs : List Nat) (n : Nat) :
    (flags xs).testBit n = true ↔ n ∈ xs := by
  induction xs with
  | nil => simp [flags]
  | cons a xs ih =>
    simp only [flags, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow,
      decide_eq_true_eq, ih, List.mem_cons]
    grind

set_option maxRecDepth 3000 in
theorem finiteMask :
    (pack starts ||| flags exceptions) &&& (2^2088 - 1) = 2^2088 - 1 ∧
    (pack starts &&& flags exceptions) = 0 := by
  decide +kernel

theorem classification (n : Nat) (hn : n < 2088) :
    represent starts n ↔ n ∉ exceptions := by
  have full := congrArg (fun x : Nat => x.testBit n) finiteMask.1
  have disj := congrArg (fun x : Nat => x.testBit n) finiteMask.2
  simp only [Nat.testBit_and, Nat.testBit_or, Nat.testBit_two_pow_sub_one,
    decide_eq_true hn, Bool.and_true, Nat.zero_testBit] at full disj
  rw [← exactBits, ← bitFlags]
  cases hp : (pack starts).testBit n <;> cases hf : (flags exceptions).testBit n <;>
    simp_all

theorem seed : ¬represent starts 255 := by
  rw [classification _ (by decide)]
  simp [exceptions]

theorem interval (n : Nat) (lo : 256 ≤ n) (hi : n ≤ 2087) :
    represent starts n := by
  apply (classification n (by omega)).mpr
  simp [exceptions]
  omega

#print axioms exactBits
#print axioms classification
#print axioms seed
#print axioms interval
end Holes
