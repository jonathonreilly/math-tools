import Std

/- Algebra for the strengthened nested-tilt estimate. At one history
   r = t*y, c = exp r, z is the conditional second moment of the
   increment, g the local derivative. The calculus estimates and
   identification of the global derivative are external hypotheses. -/
namespace Tilt
open Std Lean.Grind

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem oneStep (g z r c : R) (hg : 0 ≤ g) (hz : 0 ≤ z)
    (taylor : 2*g ≤ c*z) (expBound : (1-r)*c ≤ 1) :
    2*g ≤ z + 2*r*g := by
  by_cases hr : 0 ≤ 1-r
  · have h := OrderedRing.mul_le_mul_of_nonneg_left taylor hr
    have k := OrderedRing.mul_le_mul_of_nonneg_right expBound hz
    have a : (1-r)*(2*g) = 2*g - 2*r*g := by grind
    have b : (1-r)*(c*z) = (1-r)*c*z := by grind
    have e : 1*z = z := by grind
    rw [a,b] at h
    rw [e] at k
    grind
  · have h : 0 ≤ r-1 := by grind
    have k := OrderedRing.mul_nonneg h hg
    have e : (r-1)*g = r*g - g := by grind
    rw [e] at k
    grind

def sumTo {A : Type} [Zero A] [Add A] (g : Nat → A) : Nat → A
  | 0 => 0
  | n+1 => sumTo g n + g n

/- g is now the expected local derivative, v the expected squared
   height above the lower support point, under the common path law. -/
theorem telescope (g v : Nat → R) (n : Nat)
    (steps : ∀ i, i < n → 2*g i ≤ v (i+1) - v i) :
    2*sumTo g n ≤ v n - v 0 := by
  induction n with
  | zero => simp only [sumTo]; grind
  | succ n ih =>
    have h := ih fun i hi => steps i (Nat.lt_succ_of_lt hi)
    have k := steps n (Nat.lt_succ_self n)
    rw [sumTo]
    grind

#print axioms oneStep
#print axioms telescope
end Tilt
