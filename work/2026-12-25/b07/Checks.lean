import Std

-- Mass reaching the common output from spin n/2 is (n+2)/(2(n+1)).
-- From spin (n+2)/2 it is (n+2)/(2(n+3)).
theorem commonMass (n : Nat) :
    2*(n+1) ≤ 3*(n+2) ∧ 2*(n+3) ≤ 3*(n+2) := by omega

def reaches (n k : Nat) : Prop := k = n+1 ∨ n = k+1

theorem disjoint (n m : Nat) (gap : n+2 < m) :
    ¬ ∃ k, reaches n k ∧ reaches m k := by
  unfold reaches
  omega

-- Signed area in the ordered product of planar increments.
def area (p q : Int × Int) := p.1 * q.2 - p.2 * q.1

theorem reversal (p q : Int × Int) : area p q = - area q p := by
  unfold area
  grind

theorem rectangle (a b : Int) :
    area (a,0) (0,b) + area (a,b) (-a,0) + area (0,b) (0,-b) = 2*a*b := by
  unfold area
  simp
  grind

#print axioms commonMass
#print axioms disjoint
#print axioms reversal
#print axioms rectangle
