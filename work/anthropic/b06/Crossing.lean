import Std

/- Integer identities before taking tensor powers. -/
def ibit (a : Bool) : Int := if a then 1 else 0
def same (a b : Bool) : Int := if a = b then 1 else 0
def allBit (a c b d e : Bool) : Int :=
  same a e * same c e * same b e * same d e

def firstTerm (a c b d : Bool) : Int :=
  (ibit a - ibit d) * (ibit c - ibit b)

def secondTerm (a c b d : Bool) : Int :=
  (1 - same a d) * (1 - same c b) +
  2 * allBit a c b d false + 2 * allBit a c b d true

theorem crossing_bit (a c b d : Bool) :
    secondTerm a c b d - firstTerm a c b d = 2 * same a b * same c d ∧
    secondTerm a c b d + firstTerm a c b d = 2 * same a c * same b d := by
  cases a <;> cases c <;> cases b <;> cases d <;> decide

theorem weightedCounts :
    (36 : Nat)^16 ≤ 2^83 ∧ (7 : Nat)^256 ≤ 2^719 ∧ (5 : Nat)^256 ≤ 2^595 := by
  decide +kernel

theorem interpolationWidth (n : Nat) :
    64 * (21*n/64 - 3*n/16 + 1) ≤ 9*n+128 := by
  omega

#print axioms crossing_bit
#print axioms weightedCounts
#print axioms interpolationWidth
