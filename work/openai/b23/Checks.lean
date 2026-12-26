import Init

/- Arithmetic for families 353 and 346, and the transfer examples.
   The mathematical correspondence is in verification.md and transfer.md. -/
namespace Checks

-- 128 times the paired determinant is 88n - 8n^2 - 137.
def detAtLeastSeven (n : Nat) := decide (8*n*n + 137 + 7 ≤ 88*n)
theorem tube :
    [3,4,5,6,7,8,9].all detAtLeastSeven = true := by decide +kernel
theorem boundary :
    16 * (10 - 1 : Nat) = (10 + 2)^2 ∧
    88*10 < 8*10*10+137 := by decide +kernel

-- a=2A, b=2B, d=7D. Clear the denominators of the three upper face values.
def corner (a b d : Nat) : Prop :=
  2 + b = a ∧
  9*2*11*7 + a*11*7 + 12*b*d = 9*b*11*7 ∧
  (11*7-d)*a*7*11 + b*d*(7*11-d) = 8*d*2*7*11 ∧ d < 7*11
theorem radial : corner 9 7 33 := by unfold corner; decide +kernel

-- Packing with L=2, S=16, zeta=1/2. The restart probability is at most 5/8.
theorem restart : 2*8 = 16 ∧
    5*2*16 = 8*(16+2*2) ∧ 5^22*20000 < 8^22 := by decide +kernel
-- For S=4, b=12/11 in the general formula, delta=1/4.
theorem moment :
    12 * (4*4*2+1) = 11 * (4*4*2+4) ∧
    4*2*(12-11)*4 = 11*4-12 ∧
    20001*11^116 ≤ 12^116 := by decide +kernel
-- Defect sum via four rectangle weights and the affinity inequality.
theorem budget :
    8+4+2+1 = 15 ∧
    15*4*3*100 < 20000-3 ∧ (19997:Nat) > 0 := by decide +kernel

-- Circle Poisson transfer on SU(2) classes. At the half period q=1/16.
def numer := (16^4+1)*(16^2-1)^2
def denom := (16^4-1)*(16^2+1)^2
theorem control :
    100*numer < 99*denom ∧ (16+1)^4 < 16*(16-1)^4 := by decide +kernel

#print axioms tube
#print axioms boundary
#print axioms radial
#print axioms restart
#print axioms moment
#print axioms budget
#print axioms control
end Checks
