import Std
open Lean.Grind
namespace Axes

-- |coefficient| = (1*3*...*(2n-1))/(2*4*...*(2n)).
def oddProduct : Nat → Nat
  | 0 => 1
  | n+1 => oddProduct n * (2*n+1)
def evenProduct : Nat → Nat
  | 0 => 1
  | n+1 => evenProduct n * (2*n+2)

theorem halfBound (n : Nat) :
    2*oddProduct (n+1) ≤ evenProduct (n+1) := by
  induction n with
  | zero => decide +kernel
  | succ n ih =>
    rw [oddProduct, evenProduct, ← Nat.mul_assoc]
    exact Nat.mul_le_mul ih (by omega)

-- s is the sum of squared projection lengths, v the squared norm
-- of their sum, n the squared norm of the original vector.
theorem projectionBound (s v n : Rat) (hn : 0 ≤ n)
    (cs : s*s ≤ n*v) (angle : 2*v ≤ 3*s) : 2*s ≤ 3*n := by
  by_cases h : 0 < s
  · have h1 := Rat.mul_le_mul_of_nonneg_left angle hn
    apply Rat.le_of_mul_le_mul_right (c := s) _ h
    grind
  · grind

-- Tensorizing: a,b are the norms squared of the two
-- projections onto the functions constant in the respective variable.
theorem tensorBound (n a b e1 e2 : Rat)
    (orth : a+b ≤ n) (h1 : n-a ≤ 2*e1) (h2 : n-b ≤ 2*e2) :
    n ≤ 2*(e1+e2) := by grind

-- Pointwise algebra for the antisymmetric product.
theorem exterior {R : Type} [CommRing R] (a b c d : R) :
    (a*d-b*c)^2 = a^2*d^2+b^2*c^2-2*(a*b)*(c*d) := by grind only

-- For an overlap u in [0,1], the norm squared of the exterior product
-- is 2(1-u²). Assume the projection bound and the trivial four-term bound.
theorem charge (u e : Rat) (lo : 0 ≤ u) (hi : u ≤ 1)
    (lb : 2*(1-u^2) ≤ 2*e) (ub : e ≤ 4*(2*(1-u^2))) :
    1-u ≤ e ∧ e ≤ 16*(1-u) := by
  have t := (Rat.le_iff_sub_nonneg u 1).mp hi
  have f := Rat.mul_nonneg lo t
  have g := Rat.mul_nonneg t t
  grind

#print axioms halfBound
#print axioms projectionBound
#print axioms tensorBound
#print axioms exterior
#print axioms charge
end Axes
