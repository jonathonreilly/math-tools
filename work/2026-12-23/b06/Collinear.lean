import Std

/- Finite algebra of collinear-force.md. No probabilistic limits, Fourier
   integration, Haar calculus or transfer statements are asserted here. -/
open Std Lean.Grind
namespace Collinear
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

section Algebra
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- The a component of Im(x * conjugate j). Cyclic permutation gives b,c.
def component (w a b c W A B C : R) := a*W - w*A - b*C + c*B

-- Reflection in the line of the staple is x -> t j - x,
-- t = 2 (x dot j) / |j|^2. Its perpendicular vector changes sign.
theorem reflect (w a b c W A B C t : R) :
    component (t*W-w) (t*A-a) (t*B-b) (t*C-c) W A B C =
    -component w a b c W A B C := by
  unfold component
  grind

theorem isometry (w a b c W A B C t : R)
    (h : t*(W^2+A^2+B^2+C^2) = 2*(w*W+a*A+b*B+c*C)) :
    (t*W-w)^2+(t*A-a)^2+(t*B-b)^2+(t*C-c)^2 = w^2+a^2+b^2+c^2 ∧
    (t*W-w)*W+(t*A-a)*A+(t*B-b)*B+(t*C-c)*C = w*W+a*A+b*B+c*C := by
  have := congrArg (fun x => t*x) h
  grind

-- i-component squared plus transverse components squared in d^* q.
theorem symbol (l b : R) : (l+b-l)^2 + b*l = (l+b)*b := by grind

-- q is the time symbol and u is cos k_i. Pair the opposite cosines.
theorem cosinePair (u b q : R) :
    u*b*(b+2-2*u)*(b+q+2+2*u) -
    u*b*(b+2+2*u)*(b+q+2-2*u) = -(4*b*q*u^2) := by grind
end Algebra

-- S_i denotes the running sum of disjoint bounded pair scores.
-- w_i=E[S_i^2]. In the increment z_i=E[score_i^2], c_i=E[S_i score_i].
def count : Nat → R
  | 0 => 0
  | n+1 => count n + 1

theorem orthogonal (w z c : Nat → R) (zero : w 0 = 0)
    (inc : ∀ i, w (i+1) = w i + 2*c i + z i)
    (cancel : ∀ i, c i = 0) (unit : ∀ i, z i ≤ 1) (n : Nat) :
    w n ≤ count n := by
  induction n with
  | zero => simp [zero, count]
  | succ n h =>
    rw [inc n, cancel n, count]
    have := unit n
    grind

-- On the target event the sum has absolute value at least n*m/2.
theorem rare (n m e w : R) (hn : 0 < n) (orth : w ≤ n)
    (event : (n*m)^2*e ≤ 4*w) : n*m^2*e ≤ 4 := by
  by_cases bad : 4 < n*m^2*e
  · have := OrderedRing.mul_lt_mul_of_pos_left bad hn
    grind
  · grind

theorem reject (a d p : R) (split : p ≤ (a+d)^2)
    (trial : 16*a^2 ≤ 1) (target : 16*d^2 ≤ 1) :
    4*p ≤ 1 ∧ 1 < 3025*(1-p) := by
  have := OrderedRing.sq_nonneg (a := a-d)
  grind

#print axioms reflect
#print axioms isometry
#print axioms symbol
#print axioms cosinePair
#print axioms orthogonal
#print axioms rare
#print axioms reject
end Collinear
