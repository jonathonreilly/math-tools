import Std
open Std Lean Grind
namespace MarkedWindow
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- x i = F(i) / q^i. No strict positivity of F is assumed.
theorem endpoints (x : Nat → R) (n : Nat) (b : R)
    (nn : ∀ i, 0 ≤ x i)
    (lc : ∀ i, i+2 ≤ n → x (i+1) * x (i+1) ≤ x i * x (i+2))
    (left : x 0 ≤ b) (right : x n ≤ b) :
    ∀ i, i ≤ n → x i ≤ b := by
  have rise : ∀ j, j < n → b < x (j+1) → x j < x (j+1) := by
    intro j
    induction j with
    | zero =>
      intro _ h
      exact Preorder.lt_of_le_of_lt left h
    | succ j ih =>
      intro hj big
      apply LinearOrder.lt_of_not_le
      intro bad
      have p := Preorder.lt_of_lt_of_le big bad
      have prev := ih (by omega) p
      have pos := Preorder.lt_of_le_of_lt (nn j) prev
      have strict := OrderedRing.mul_lt_mul_of_pos_right prev pos
      have weak := OrderedRing.mul_le_mul_of_nonneg_left bad (nn j)
      have convex := lc j (by omega)
      exact Preorder.not_ge_of_lt strict (Std.le_trans convex weak)
  have back : ∀ d i : Nat, i + d = n → x i ≤ b := by
    intro d
    induction d with
    | zero =>
      intro i hi
      have he : i = n := by omega
      subst i
      exact right
    | succ d ih =>
      intro i hi
      have next := ih (i+1) (by omega)
      apply LinearOrder.le_of_not_lt
      intro high
      cases i with
      | zero => exact Preorder.not_ge_of_lt high left
      | succ j =>
        have p := rise j (by omega) high
        have pos := Preorder.lt_of_le_of_lt (nn j) p
        have strict := OrderedRing.mul_lt_mul_of_pos_right p pos
        have low := Preorder.le_of_lt (Preorder.lt_of_le_of_lt next high)
        have weak := OrderedRing.mul_le_mul_of_nonneg_left low (nn j)
        have convex := lc j (by omega)
        exact Preorder.not_ge_of_lt strict (Std.le_trans convex weak)
  intro i hi
  exact back (n-i) i (by omega)

-- y = absolute marked form / q^k, k the number of steps outside the window.
theorem charge (x : Nat → R) (n k : Nat) (b p y : R)
    (nn : ∀ i, 0 ≤ x i)
    (lc : ∀ i, i+2 ≤ n → x (i+1) * x (i+1) ≤ x i * x (i+2))
    (left : x 0 ≤ b) (right : x n ≤ b) (hk : k ≤ n)
    (hp : 0 ≤ p) (bound : y ≤ p * x k) : y ≤ p * b := by
  have h := endpoints x n b nn lc left right k hk
  exact Std.le_trans bound (OrderedRing.mul_le_mul_of_nonneg_left h hp)

#print axioms endpoints
#print axioms charge
end MarkedWindow
