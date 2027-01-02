import Init

open Std Lean.Grind
namespace Thresholds
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- c is an odd two-point correlation, o is the odd Hilbert-Schmidt fraction.
-- hcs comes from Cauchy-Schwarz plus invariance of the restricted law.
theorem oddTest (c o : R) (hcs : c^2 ≤ 4*o*(1-o)) (ho : 6002*o ≤ 1) :
    6002^2 * c^2 ≤ 4*6001 := by
  have h := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-6002*o)
    (by grind : 0 ≤ 6001-6002*o)
  grind

-- Sign factor with amplitudes 1 +/- 1/8. Count both signs symmetrically.
theorem signWitness :
    (9^2 - 7^2 : Nat) * 65 = 16 * (9^2 + 7^2) ∧
    (6002^2 * 16^2 : Nat) > 4*6001*65^2 ∧
    (65^2 : Nat) * 100 > 101*(64^2 + 1) := by decide

-- Cleared likelihood ratio estimate for the two exterior tails.
theorem exterior (s : R) (hs : 0 ≤ s) (hsmall : 32*s ≤ 1) :
    (1+s)^2 ≤ (1+5*s)*(1-s)^2 := by
  have h := OrderedRing.mul_nonneg hs
    (show 0 ≤ 1 - 10*s + 5*s^2 from by
      have := OrderedRing.sq_nonneg (a := s)
      grind)
  grind

-- s = psi, b = delta times the set-specific hit bound.
theorem restore (s b d : R) (hs : 0 ≤ s) (hb : 0 ≤ b) (hd : d ≤ 2*b)
    (hsmall : 20*b ≤ 1) :
    1+5*s ≤ (1+16*s+10*b)*(1-d) := by
  have h := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-10*d)
    (by grind : 0 ≤ 16*s+10*b)
  grind

-- Coefficients after the trace is collected into two independent terms.
theorem nullLift (a b : R) :
    (5*(a+b)=4 ∧ a-7*b=0) ↔ (10*a=7 ∧ 10*b=1) := by
  grind

#print axioms oddTest
#print axioms signWitness
#print axioms exterior
#print axioms restore
#print axioms nullLift
end Thresholds
