import Init
namespace Edge

/- A tangent estimate for the two resolvent multipliers. -/
theorem square (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have t : 0 ≤ -x := by omega
    simpa only [Int.neg_mul_neg] using Int.mul_nonneg t t

theorem tangent (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) (n : Nat) :
    x^n * (y + (n : Int)*(y-x)) ≤ y^(n+1) := by
  induction n with
  | zero => simp [Int.pow_one]
  | succ n ih =>
    have a := Int.mul_le_mul_of_nonneg_right ih hy
    have hn : 0 ≤ (n : Int)+1 := by omega
    have pow : 0 ≤ x^n := Int.pow_nonneg hx
    have b := Int.mul_nonneg pow (Int.mul_nonneg hn (square (y-x)))
    rw [Int.pow_succ x, Int.pow_succ y (n+1)]
    simp only [Int.natCast_succ]
    grind

theorem twoShifts (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) (m n : Nat)
    (g : 0 ≤ y + (n : Int)*(y-x)) :
    (x^m * (y + (m : Int)*(y-x))) * (x^n * (y + (n : Int)*(y-x))) ≤
      y^(m+1) * y^(n+1) :=
  Int.mul_le_mul (tangent x y hx hy m) (tangent x y hx hy n)
    (Int.mul_nonneg (Int.pow_nonneg hx) g) (Int.pow_nonneg hy)

#print axioms tangent
#print axioms twoShifts
end Edge
