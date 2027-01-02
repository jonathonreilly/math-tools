import Init

/- Integer coordinates in the six binary words of weight two, in lexicographic
   order. The ambient tensor interpretation and the Wilson application are
   outside these declarations. No executable evaluation or native_decide. -/
namespace Pairing
abbrev Six := Int × Int × Int × Int × Int × Int
def dot (x y : Six) : Int :=
  x.1 * y.1 + x.2.1 * y.2.1 + x.2.2.1 * y.2.2.1 +
  x.2.2.2.1 * y.2.2.2.1 + x.2.2.2.2.1 * y.2.2.2.2.1 +
  x.2.2.2.2.2 * y.2.2.2.2.2
def a : Six := (0,1,-1,-1,1,0)
def b : Six := (1,0,-1,-1,0,1)
def partner (x y : Six) : Six :=
  (2*y.1-x.1, 2*y.2.1-x.2.1, 2*y.2.2.1-x.2.2.1,
   2*y.2.2.2.1-x.2.2.2.1, 2*y.2.2.2.2.1-x.2.2.2.2.1,
   2*y.2.2.2.2.2-x.2.2.2.2.2)
def c := partner a b
def d := partner b a

theorem grams : dot a a = 4 ∧ dot b b = 4 ∧ dot a b = 2 ∧
    dot a c = 0 ∧ dot b d = 0 ∧ dot c c = 12 ∧ dot d d = 12 ∧
    dot a d = 6 ∧ dot c b = 6 ∧ dot c d = -6 := by decide

-- Twice the two basis changes, the second with entrywise absolute values.
def signedStep (v : Int × Int) := (v.1 + 3*v.2, v.1 - v.2)
def majorant (v : Nat × Nat) := (v.1 + 3*v.2, v.1 + v.2)
def pairs {α : Type} (f : α → α) (x : α) : Nat → α
  | 0 => x
  | n+1 => f (f (pairs f x n))

theorem signedPairs (v : Int × Int) (n : Nat) :
    pairs signedStep v n = ((4:Int)^n*v.1, (4:Int)^n*v.2) := by
  induction n with
  | zero => simp [pairs]
  | succ k ih =>
    rw [pairs, ih, Int.pow_succ, Int.mul_comm ((4:Int)^k) 4, Int.mul_assoc, Int.mul_assoc]
    apply Prod.ext <;> simp only [signedStep] <;> omega

theorem majorantPairs (n : Nat) :
    let v := pairs majorant (1,1) n
    6^n ≤ v.1 ∧ 6^n ≤ v.2 := by
  induction n with
  | zero => simp [pairs]
  | succ k ih =>
    rw [pairs, Nat.pow_succ]
    dsimp only [majorant] at *
    omega

#print axioms grams
#print axioms signedPairs
#print axioms majorantPairs
end Pairing
