import Init
open Std Lean Grind

namespace Replicas
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

private theorem nonnegPow {x : R} (hx : 0 ≤ x) (p : Nat) : 0 ≤ x ^ p := by
  induction p with
  | zero => rw [Semiring.pow_zero]; exact OrderedRing.zero_le_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih hx

theorem raise {x y : R} (hx : 0 ≤ x) (h : x ≤ y) (p : Nat) : x ^ p ≤ y ^ p := by
  induction p with
  | zero => rw [Semiring.pow_zero, Semiring.pow_zero]; exact Std.le_refl _
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    exact Std.le_trans (OrderedRing.mul_le_mul_of_nonneg_right ih hx)
      (OrderedRing.mul_le_mul_of_nonneg_left h (nonnegPow (Std.le_trans hx h) n))

def moment (p : Nat) (xs : List R) : R := (xs.map (fun x => x^p)).sum

-- After dividing by the largest singular value, xs contains all the other values.
theorem tail (xs : List R) (q : R) (n : Nat)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ q) :
    moment (n+2) xs ≤ q^n * moment 2 xs := by
  induction xs with
  | nil => simp [moment]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hi := ih (fun y hy => h y (by simp [hy]))
    have he := OrderedRing.mul_le_mul_of_nonneg_right
      (raise hx.1 hx.2 n) (nonnegPow hx.1 2)
    rw [← Semiring.pow_add] at he
    simp only [moment, List.map_cons, List.sum_cons] at *
    grind

-- v is the upper bound on the normalized rank-one error at power sixteen.
theorem loss {v : R} (hv : 0 ≤ v) (h : 5*v ≤ 3) :
    3001*v^16 ≤ 1 := by
  have ht := raise (x := 5*v) (by grind) h 16
  have one : (0:R) ≤ 1 := OrderedRing.zero_le_one
  grind

-- Four successive unlogged ratios lead to four logarithmic losses with these weights.
theorem rectangle {a b c d : R} (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a + 4*b + 2*c + d) ≤ 1 := by grind

theorem rates :
    128*400*5*2^14 ≤ 5^14 ∧ 60*128 ≤ 400*127 ∧
    4*9^14*12^16 ≤ 7^16*20^14 ∧ 5*(7*60+12) ≤ 3*12*60 ∧
    3001*3^16 ≤ 5^16 := by decide +kernel

#print axioms raise
#print axioms tail
#print axioms loss
#print axioms rectangle
#print axioms rates
end Replicas
