import Init

/- Scalar parts of the single-link exclusion. The probabilistic input,
   pointwise inequalities and Hilbert space interpretation are explicit
   hypotheses or hand steps in the accompanying note. -/
namespace Compression
open Lean.Grind Std

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- All logs are per site. l = log beta and i = (log beta) / volume.
-- j = (log beta) / longitudinal period. a, b are the logarithms of the two
-- partition functions. h is beta times mean plaquette action at one face.
theorem entropy (a b i j l h : R)
    (lo : -282 - 45*l - 15*i ≤ 10*a)
    (hi : 10*b ≤ 33 - 45*l + 45*j)
    (hj : i ≤ j) (hs : h ≤ 2*(b-a)) :
    h ≤ 63 + 12*j := by grind

-- Near/far integral bounds for the test vector. m denotes M squared.
theorem nearFar (m u v : R) (hu : u ≤ 2*m) (hv : v ≤ 2*m) :
    u+v ≤ 4*m := by grind

-- The square is the nonnegative integral of the squared norm of
-- t times sqrt(s) f minus (P f) / sqrt(s). The cross term is p.
theorem weighted (m p b c : R) (hm : 0 < m) (bound : c ≤ 4*m*p)
    (square : ∀ t : R, 0 ≤ t*t*b - 2*t*p + c) :
    p ≤ 4*m*b := by
  have h := square (4*m)
  by_cases bad : 4*m*b < p
  · have h' := OrderedRing.mul_lt_mul_of_pos_left bad hm
    grind
  · grind

-- m denotes M squared. j ≤ 1 is the large-box hypothesis.
-- p is the normalized projected squared norm and b is the one-face mean.
theorem projected (beta m p b j : R)
    (ht : 0 ≤ beta) (hm : 0 ≤ m) (hj : j ≤ 1)
    (hs : beta*b ≤ 63 + 12*j) (hp : p ≤ 4*m*b) :
    beta*p ≤ 300*m := by
  have i := OrderedRing.mul_le_mul_of_nonneg_left hp ht
  have k := OrderedRing.mul_le_mul_of_nonneg_left
    (show beta*b ≤ 75 by grind) hm
  grind

theorem exclusion (beta m p : R) (ht : 0 < beta)
    (hp : beta*p ≤ 300*m) (small : 324*m ≤ beta)
    (fit : 160000*(1-p) ≤ 1) : False := by
  have hv := OrderedRing.mul_le_mul_of_nonneg_left fit (show 0 ≤ beta by grind)
  grind

theorem fundamental (beta p : R) (ht : 1296 ≤ beta)
    (hp : beta*p ≤ 300*4) (fit : 160000*(1-p) ≤ 1) : False := by
  exact exclusion beta 4 p (by grind) hp (by grind) fit

#print axioms entropy
#print axioms nearFar
#print axioms weighted
#print axioms projected
#print axioms exclusion
#print axioms fundamental
end Compression
