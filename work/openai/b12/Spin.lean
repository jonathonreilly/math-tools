/- Finite arithmetic for the spin envelope and the midpoint test.
   The character identity, integrals, and analytic hypotheses are hand arguments. -/
namespace Spin

def squares : Nat → Nat
  | 0 => 0
  | n+1 => squares n + (n+1)^2

theorem oddBound (n : Nat) :
    (2*(n+1)+1)^3 ≤ 27*squares (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [squares, Nat.mul_add 27]
    have step : (2*(n+1+1)+1)^3 + (3*n^2+12*n+10) =
        (2*(n+1)+1)^3 + 27*(n+1+1)^2 := by grind
    omega

theorem halfBound (d : Nat) (hd : 2 ≤ d) :
    d^3 ≤ 27*squares (d/2) := by
  have he : d/2 = (d/2-1)+1 := by omega
  have ho := oddBound (d/2-1)
  rw [← he] at ho
  exact Nat.le_trans (Nat.pow_le_pow_left (by omega) 3) ho

-- The bounds after clearing denominators in the two frequency ranges.
theorem lowerSpin (s t : Nat) :
    (t ≤ s → 15*(108*s+8*t) ≤ 8*220*s) ∧
    (s ≤ t → 15*(108*s+8*t) ≤ 8*220*t) := by omega

-- For 0 ≤ v ≤ 1 the expression 4*(10*v-8*v^2)/15 is at least 8*v/15.
theorem angular (a b : Nat) (hab : a ≤ b) :
    8*a*b + 4*8*a*a ≤ 4*10*a*b := by
  have h := Nat.mul_le_mul_left a hab
  have eq : 4*10*a*b = 8*a*b + 32*(a*b) := by grind
  have eq' : 4*8*a*a = 32*(a*a) := by grind
  omega

theorem tailBudget :
    8000*(8*2^31 + 2^16) ≤ 2^16*2^31 ∧
    4^8*2 = 2^17 ∧ 3*4^2 = 48 := by decide

-- sqrt(1/100000) ≤ 1/300 and sqrt(1/16000) ≤ 1/125.
-- (1/300+1/125)^2 ≤ 1/7000, then 60/6999 < 1/100.
theorem sliceBudget :
    300^2 ≤ 100000 ∧ 125^2 ≤ 16000 ∧
    7000*(300+125)^2 ≤ (300*125)^2 ∧
    (8+4+2+1)*4*100 < 6999 := by decide

theorem boxes (a b c d e : Int) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by omega

#print axioms oddBound
#print axioms halfBound
#print axioms lowerSpin
#print axioms angular
#print axioms tailBudget
#print axioms sliceBudget
#print axioms boxes
end Spin
