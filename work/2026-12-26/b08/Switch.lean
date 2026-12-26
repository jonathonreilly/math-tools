import Init

/- Algebra behind the weighted switch. Work with a commutative ring for the
   square identity, with denominators cleared for all numerical bounds. -/
namespace Switch
variable {R : Type} [Lean.Grind.CommRing R]

theorem square (a b c t : R) :
    (a+b) * (a*(b*c)^2 + b*(a*c)^2 - 2*t*(a*(b*c) + b*(a*c))) +
    4*t^2*a*b = a*b*((a+b)*c-2*t)^2 := by grind only

theorem harmonic (a b : R) :
    (a+b)^2 * (a*b) - (2*a*b)^2 = a*b*(a-b)^2 := by grind only

theorem fourCharges : (8+4+2+1 : Nat) * 100 ≤ 1500 := by decide +kernel

-- T has eigenvalues 1 and 1/2. Each arc has length 41 with a central bond.
theorem halfError : (10^6 : Nat) ≤ 2^20 ∧ (10^6 : Nat) ≤ 2^41 := by decide +kernel

-- [ (1+u)/(1-u) ]^(6*40) with u = 1/10^6.
theorem smallVariation :
    1500 * (1000001 : Nat)^240 ≤ 1501 * 999999^240 := by decide +kernel

-- [ (3/4) * (1+u)^4 / (1-u)^2 ]^40
theorem rare :
    90000 * (3 * (1000001 : Nat)^4)^40 <
      (4 * 1000000^2 * 999999^2)^40 := by decide +kernel

-- An independent direct test with the two eigenvalues of one coordinate.
theorem trueRatio :
    (1500 : Nat) * ((2^82+1)^2)^20 ≤ 1501 * (2^164+1)^20 := by decide +kernel

#print axioms square
#print axioms harmonic
#print axioms fourCharges
#print axioms halfError
#print axioms smallVariation
#print axioms rare
#print axioms trueRatio
end Switch
