import Std

/- Scalar checks for the moving-window test. No measure theory is assumed here.
   Ordered statements use an arbitrary linearly ordered commutative ring. -/
namespace WindowChecks
open Lean.Grind Std

set_option maxHeartbeats 500000
variable {R : Type} [CommRing R]

def A (x : R) : Nat → R
  | 0 => 0
  | 1 => 1
  | n+2 => 2*x*A x (n+1) - A x n

theorem invariant (x : R) (n : Nat) :
    (A x (n+1) - A x n)^2 = 1 + 2*(x-1)*A x n*A x (n+1) := by
  induction n with
  | zero => simp only [A]; grind
  | succ n ih =>
    rw [A]
    grind

theorem localCharge (x : R) (n : Nat) :
    (A x (n+2)-A x (n+1))^2 + (A x (n+1)-A x n)^2 =
      2 + 4*x*(x-1)*A x (n+1)^2 := by
  rw [invariant x (n+1), invariant x n, A]
  grind

-- 30 times a three-term lower polynomial for A.
def p (d t : R) : R :=
  30*t + 10*d*t*(t^2-1) + d^2*t*(t^2-1)*(t^2-4)

theorem residual (d t : R) :
    2*(1+d)*p d t - p d (t-1) - p d (t+1) =
    2*d^3*t*(t^2-1)*(t^2-4) := by
  unfold p
  grind

-- With d*m² = 11, clear m⁴ and expand in m² - 121.
theorem endpoint (d m : R) (h : d*m^2 = 11) :
    m^4 * (p d m - 240*m) =
    m * (21*(m^2-121)^2 + 4367*(m^2-121) + 221430) := by
  unfold p
  grind

theorem lapse (d m C : R) (h : d*m^2 = 11) (hc : 12*C = m^2) :
    12*m^2*(1-C*(1+d)*d) = m^2-121 := by grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Bounded L² norm with shell charge already summed. S is the sum of
-- the weighted squared martingale increments, v the initial variance.
theorem scalarBound (v S C x y : R)
    (hC : 0 < C) (hv : 0 ≤ v) (hS : 0 ≤ S)
    (hx : C*x*(x-1) ≤ 1) (hy : 768*C ≤ y)
    (test : 2*(v*y + S) ≤ 2*C*x*(x-1)*S + C*(1-v)) :
    1537*v ≤ 1 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hy hv
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hx hS
  apply Classical.byContradiction
  intro bad
  have lt : 1 < 1537*v := by grind
  have h3 := OrderedRing.mul_lt_mul_of_pos_left lt hC
  grind

-- n as an element of R, by repeated addition.
def steps (R : Type) [CommRing R] : Nat → R
  | 0 => 0
  | n+1 => steps R n + 1

theorem stepsNonneg (n : Nat) : (0 : R) ≤ steps R n := by
  induction n with
  | zero => rw [steps]; grind
  | succ n ih => rw [steps]; grind

open OrderedRing

theorem residualNonneg (d t : R) (hd : 0 ≤ d) (ht : t = 1 ∨ 2 ≤ t) :
    0 ≤ 2*(1+d)*p d t - p d (t-1) - p d (t+1) := by
  rw [residual]
  cases ht with
  | inl h => rw [h]; grind
  | inr h =>
    have h4 := mul_nonneg (a := t-2) (b := t+2) (by grind) (by grind)
    have hd3 := mul_nonneg (sq_nonneg (a := d)) hd
    exact mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by grind)
      (by grind)) (by grind)) (by grind)) (by grind)

theorem lowerAux (d : R) (hd : 0 ≤ d) (n : Nat) :
    0 ≤ 30*A (1+d) n - p d (steps R n) ∧
    30*A (1+d) n - p d (steps R n) ≤
      30*A (1+d) (n+1) - p d (steps R (n+1)) := by
  induction n with
  | zero => simp only [steps, A, p]; grind
  | succ n ih =>
    have ht : steps R (n+1) = 1 ∨ 2 ≤ steps R (n+1) := by
      cases n with
      | zero => simp only [steps]; grind
      | succ n => have hn := stepsNonneg (R := R) n; rw [steps, steps]; grind
    have h := residualNonneg d _ hd ht
    have prev : steps R (n+1) - 1 = steps R n := by rw [steps]; grind
    have nextStep : steps R (n+1) + 1 = steps R (n+2) := by symm; rw [steps]
    rw [prev, nextStep] at h
    obtain ⟨ha,hb⟩ := ih
    have hc : 0 ≤ 30*A (1+d) (n+1) - p d (steps R (n+1)) := by grind
    have hmul := mul_nonneg hd hc
    refine ⟨hc, ?_⟩
    rw [show A (1+d) (n+2) = 2*(1+d)*A (1+d) (n+1) - A (1+d) n by rw [A]]
    grind

theorem endpointLower (d m : R) (hm : 11 ≤ m) (hd : d*m^2 = 11) :
    240*m ≤ p d m := by
  have he := endpoint d m hd
  have h1 := mul_nonneg (a := m-11) (b := m+11) (by grind) (by grind)
  have h2 := sq_nonneg (a := m^2-121)
  have h3 : 0 ≤ 21*(m^2-121)^2 + 4367*(m^2-121) + 221430 := by grind
  have h4 := mul_nonneg (a := m) (by grind) h3
  have h5 := sq_pos (a := m^2) (by grind)
  apply Classical.byContradiction
  intro bad
  have hn : p d m - 240*m < 0 := by grind
  have h6 := mul_neg_of_pos_of_neg h5 hn
  grind

theorem windowScalar (n : Nat) (d m C v S : R)
    (em : steps R n = m) (hm : 11 ≤ m) (hd : 0 ≤ d) (ed : d*m^2 = 11)
    (hc : 12*C = m^2) (hv : 0 ≤ v) (hS : 0 ≤ S)
    (test : 2*(v*A (1+d) n^2 + S) ≤ 2*C*(1+d)*d*S + C*(1-v)) :
    1537*v ≤ 1 := by
  have h1 := mul_nonneg (a := m-11) (b := m+11) (by grind) (by grind)
  have pos : 0 < C := by grind
  have h2 := lapse d m C ed hc
  have hc1 : C*(1+d)*((1+d)-1) ≤ 1 := by
    apply Classical.byContradiction
    intro bad
    have h3 := mul_neg_of_pos_of_neg (a := 12*m^2) (b := 1-C*(1+d)*d)
      (by grind) (by grind)
    grind
  have h4 := (lowerAux d hd n).1
  rw [em] at h4
  have h5 := endpointLower d m hm ed
  have h6 := mul_nonneg (a := A (1+d) n-8*m) (b := A (1+d) n+8*m)
      (by grind) (by grind)
  exact scalarBound v S C (1+d) (A (1+d) n^2) pos hv hS hc1
    (by grind) (by grind)

theorem fourShapes : 15 * 100 ≤ 1536 := by decide +kernel

#print axioms invariant
#print axioms localCharge
#print axioms residual
#print axioms endpoint
#print axioms lapse
#print axioms scalarBound
#print axioms windowScalar
#print axioms fourShapes
end WindowChecks
