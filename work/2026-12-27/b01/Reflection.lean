import Init

-- An off-diagonal matrix is stored as (upper right, lower left).
-- This is the off-diagonal part of the product of three such matrices.
def triple {R : Type} [Mul R] (a b c : R × R) : R × R :=
  (a.1 * b.2 * c.1, a.2 * b.1 * c.2)

theorem reflectedPair {R : Type} [Lean.Grind.CommRing R] (a b c d : R × R) :
    ((triple a b c).1 + (triple c d a).1, (triple a b c).2 + (triple c d a).2)
      = triple a (b.1+d.1, b.2+d.2) c := by
  apply Prod.ext
  · unfold triple
    dsimp
    grind
  · unfold triple
    dsimp
    grind

-- Multiply the squared norm of the sum of the two inverted vectors
-- by the product of the fourth powers of their norms.
theorem inversionSum {R : Type} [Lean.Grind.CommRing R] (x y r s : R) :
    let X := x^2+y^2
    let Y := r^2+s^2
    (x*Y+r*X)^2+(y*Y+s*X)^2 = X*Y*((x+r)^2+(y+s)^2) := by
  dsimp
  grind

theorem reflectedIndices (m l n : Int) :
    let p := m+l-n
    m+l-p = n ∧ m-p = n-l ∧ p-l = m-n := by
  dsimp
  omega

-- Apply to a coordinate outside the original cutoff interval.
theorem unmatchedStrip (K m l n : Int)
    (hm : -K ≤ 4*m ∧ 4*m ≤ K) (hl : -K ≤ 4*l ∧ 4*l ≤ K)
    (outside : K < n ∨ n < -K)
    (inside : -K ≤ m+l-n ∧ m+l-n ≤ K) :
    (n.natAbs : Int) ≤ K + (m+l).natAbs ∧
    3*K < 4*((n-m).natAbs : Int) ∧ 3*K < 4*((n-l).natAbs : Int) := by
  omega

-- If blocks carry color, take real Pauli matrices for the outer
-- entries, with identity in the middle. Products have opposite (1,2) entries.
abbrev Matrix2 := (Int × Int) × (Int × Int)
def upperRight (A B : Matrix2) : Int := A.1.1*B.1.2 + A.1.2*B.2.2
def sigmaOne : Matrix2 := ((0,1),(1,0))
def sigmaThree : Matrix2 := ((1,0),(0,-1))
theorem colorObstruction :
    upperRight sigmaOne sigmaThree = -1 ∧ upperRight sigmaThree sigmaOne = 1 := by
  decide +kernel

#print axioms reflectedPair
#print axioms inversionSum
#print axioms reflectedIndices
#print axioms unmatchedStrip
#print axioms colorObstruction
