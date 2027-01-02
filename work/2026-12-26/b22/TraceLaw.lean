import Init
open Std Lean.Grind Lean.Grind.OrderedRing
namespace TraceLaw
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- For s = beta*R*(1-u), the two integrations by parts give
-- 2*(mean+penalty) = 3 and variance + covariance = mean.
theorem axial (m p v c : R) (hp : 0 ≤ p) (hc : 0 ≤ c)
    (one : 2*(m+p) = 3) (two : v+c = m) : 2*v ≤ 3 := by grind

-- Positive covariance of s with s/(2*(L-s)).
theorem penalty (L x y a b : R) (hx : x < L) (hy : y < L) (hL : 0 < L)
    (ha : 2*(L-x)*a=x) (hb : 2*(L-y)*b=y) :
    0 ≤ (x-y)*(a-b) := by
  have hx' : 0 < L-x := by grind
  have hy' : 0 < L-y := by grind
  have h : 2*(L-x)*(L-y)*((x-y)*(a-b)) = L*(x-y)^2 := by
    calc
      _ = ((L-y)*(2*(L-x)*a)-(L-x)*(2*(L-y)*b))*(x-y) := by grind
      _ = _ := by rw [ha, hb]; grind
  have pos := mul_pos (mul_pos (show (0:R)<2 by grind) hx') hy'
  have nonneg := mul_nonneg (le_of_lt hL) (sq_nonneg (a := x-y))
  apply Classical.byContradiction
  intro hn
  have bad : (x-y)*(a-b) < 0 := by grind
  have := mul_lt_mul_of_pos_left bad pos
  grind

-- beta^2 Var(trace)*R^4 = h^2 Var(s) + z R E[u].
theorem variance (V r h z v u : R) (hr : 0 ≤ r) (hz : 0 ≤ z)
    (hv : 2*v ≤ 3) (hu : u ≤ 1) (eq : V*r^4 = h^2*v + z*r*u) :
    2*V*r^4 ≤ 3*h^2+2*z*r := by
  have a := mul_le_mul_of_nonneg_left hv (sq_nonneg (a := h))
  have b := mul_le_mul_of_nonneg_left hu (mul_nonneg hz hr)
  grind

-- Successive factorial coefficients of A' versus A decrease with index.
theorem coefficients (n m : Nat) (h : n ≤ m) :
    6 ≤ 2*(2*n+3) ∧ 2*(2*n+3) ≤ 2*(2*m+3) := by omega

-- With g(w)=w*(2-w/beta), x,y denote values of w/beta.
theorem transverse (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y) (hx2 : x ≤ 2) (hy2 : y ≤ 2) :
    (x*(2-x)-y*(2-y))^2 ≤ 4*(x-y)^2 := by
  have a : 0 ≤ x+y := by grind
  have b : 0 ≤ 4-(x+y) := by grind
  have := mul_nonneg (mul_nonneg a b) (sq_nonneg (a := x-y))
  grind

-- The common law under mixtures may dominate both residual kernels.
theorem domination (a b k s : R) (h : a^2+b^2 ≤ k*s) :
    (a^2-b^2)^2 ≤ 2*k*s*(a-b)^2 := by
  have := mul_le_mul_of_nonneg_right h (sq_nonneg (a := a-b))
  have := sq_nonneg (a := (a-b)^2)
  grind

-- h=4 for both examples. The perpendicular components are i+i and i-i.
theorem sameProjections :
    (4:Nat)^2+(1+1)^2 = 20 ∧ (4:Nat)^2+(1-1)^2 = 16 := by decide +kernel
#print axioms axial
#print axioms penalty
#print axioms variance
#print axioms coefficients
#print axioms transverse
#print axioms domination
#print axioms sameProjections
end TraceLaw
