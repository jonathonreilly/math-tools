import Std

/- The four labels are the four values of two signs. Each of the six
   balanced signed questions is chosen with probability 1/6 under the
   marginal observation law. We use integer numerators in eighths. -/
namespace Parity

structure Row where
  a : Nat
  b : Nat
  c : Nat
  d : Nat

def rows : List Row :=
  [⟨3,3,1,1⟩, ⟨3,1,3,1⟩, ⟨3,1,1,3⟩, ⟨1,3,3,1⟩, ⟨1,3,1,3⟩, ⟨1,1,3,3⟩]

def total (p : Row) := p.a + p.b + p.c + p.d
def square (p : Row) := p.a^2 + p.b^2 + p.c^2 + p.d^2
def prod (p q : Row) : Row := ⟨p.a*q.a,p.b*q.b,p.c*q.c,p.d*q.d⟩

theorem marginal :
    rows.length = 6 ∧
    (rows.all fun p => total p == 8 && 4 * square p == 80) = true ∧
    (rows.map Row.a).sum = 12 ∧ (rows.map Row.b).sum = 12 ∧
    (rows.map Row.c).sum = 12 ∧ (rows.map Row.d).sum = 12 := by decide +kernel

/- For product numerators r, the density z is total r / 16.
   The posterior quadratic statistic is 4 * square r / (total r)^2 - 1.
   Score is 80 * z * statistic. The division is checked exactly. -/
def score (r : Row) := 5 * (4 * square r - (total r)^2) / total r
def exactScore (r : Row) : Bool :=
  0 < total r && 20 * square r == 5 * (total r)^2 + total r * score r

def pairs := rows.flatMap (fun p => rows.map (prod p))
theorem product_table :
    pairs.length = 36 ∧ pairs.all exactScore = true ∧
    (pairs.map total).sum = 36 * 16 ∧
    120 * (pairs.map score).sum = 61 * 36 * 80 ∧
    2 * (pairs.map score).sum > 36 * 80 := by decide +kernel

/- For squared bias s, the six relative orientations give weighted
   contributions 4s/(1+s), 0, and four copies of 2s+s².
   Clear 6(1+s) to compare their average with 2s. -/
theorem excess {R : Type} [Lean.Grind.CommRing R] (s : R) :
    4*s + 4*(2*s+s^2)*(1+s) - 12*s*(1+s) = 4*s^3 := by grind

#print axioms marginal
#print axioms product_table
#print axioms excess
end Parity
