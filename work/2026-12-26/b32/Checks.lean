import Init

/- Independent integer consequences. No floating point, external axioms or source proof code.
   Row numbers refer to papers.tsv. Analytic inputs and their translation are separate. -/
namespace Batch32

-- Row 5. R >= 102400 D^4 x^2 and x/R <= 1/2.
theorem evenBound : 200 * 2 * 192 * 4 ≤ 3 * 102400 := by decide +kernel

-- Row 7. Critical component remaining after the cut inequalities.
theorem exception (a c n : Nat) (h₁ : 34*c ≤ 44*a+4) (h₂ : 13*a < 10*c)
    (h₃ : 2*c ≤ n+1) (h₄ : 11*n ≤ 28*a) : a=3 ∧ c=4 ∧ n=7 := by
  have ha : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by
    have : a ≤ 3 := by omega
    omega
  rcases ha with h|h|h|h <;> subst a <;> omega

-- Row 18. Two times the trace-log budget, with four rectangle weights.
theorem shellBudget : 100 * 2 * (8+4+2+1) ≤ 3000 := by decide +kernel

-- Row 21. High multiples excluded after the shifted-time estimate.
theorem shortShift (n c w : Nat) (h₁ : 8*c ≤ n) (h₂ : 4*w ≤ 9*n) :
    ¬ (3*(n-c) < w) := by omega
theorem oddCase (y c j : Nat) (h : j ≥ 4) (h₂ : j*y < 2*c+2*y) : y < c := by
  have g := Nat.mul_le_mul_right y h
  omega

-- Row 22. Clear both rational denominators at the same test ratio.
theorem strictGain :
    60*15427845^2+1960*10000000^2 < 1363*15427845*10000000 ∧
    (1363*2537-7)*15427845*10000000 < 2537*(60*15427845^2+1960*10000000^2) :=
  by decide +kernel

-- Row 23. Clear a common denominator of the profile. x,y,z are signed ticket errors.
theorem ticket (a b c x y z : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : x+y+z = -1) :
    0 ≤ a*(y+z) ∨ 0 ≤ (b+c)*x+b*z ∨ 0 ≤ (b+c)*x+(a+c)*y := by
  by_cases hx : x ≤ -1
  · exact Or.inl (Int.mul_nonneg ha (by omega))
  have hx' : 0 ≤ x := by omega
  by_cases hy : 0 ≤ y
  · exact Or.inr (Or.inr (Int.add_nonneg
      (Int.mul_nonneg (Int.add_nonneg hb hc) hx') (Int.mul_nonneg (Int.add_nonneg ha hc) hy)))
  · have h1 := Int.mul_nonneg hb (show 0 ≤ x+z by omega)
    have h2 := Int.mul_nonneg hc hx'
    rw [Int.mul_add] at h1
    apply Or.inr
    apply Or.inl
    rw [Int.add_mul]
    omega

-- Row 25. If L=A/B, clear the denominators in L <= 1/3002 + (L+1)/3004.
theorem balanced (A B : Nat) (h : 3002*3004*A ≤ 3004*B+3002*(A+B)) :
    1501*A ≤ B := by omega
theorem tolerance : 8*27^2 < 2*3004-1 ∧ 100*(8+4+2+1) ≤ 1500 := by decide +kernel
-- Zero charge, equally many copies of two orthogonal projectors.
theorem twoStates : 3004^2 < 3002*2*1502^2 := by decide +kernel

#print axioms evenBound
#print axioms exception
#print axioms shellBudget
#print axioms shortShift
#print axioms oddCase
#print axioms strictGain
#print axioms ticket
#print axioms balanced
#print axioms tolerance
#print axioms twoStates
end Batch32
