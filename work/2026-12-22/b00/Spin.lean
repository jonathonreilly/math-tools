-- Local algebra for the one-slice spin cutoff. No analytic facts are imported.
import Init
open Lean.Grind
namespace Spin
set_option maxHeartbeats 800000
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

-- A quarter of the circle weights n-1-2r are at least J/2 if n > J.
theorem quarter (n J : Nat) (h : J < n) :
    n ≤ 4*((n+3)/4) ∧
    ∀ r : Nat, r < (n+3)/4 → r < n ∧ J + 4*r ≤ 2*(n-1) := by
  constructor
  · omega
  · intro r hr
    omega

-- An aligned spatial staple beats the two temporal staples on opposite caps.
theorem cap (s z t : R) (hs : 3 ≤ s) (ht : -2 ≤ t) (ht' : t ≤ 2) :
    (6*z ≤ -5 → 2*(s*z+t) ≤ -1) ∧ (5 ≤ 6*z → 1 ≤ 2*(s*z+t)) := by
  constructor
  · intro hz
    have a := OrderedRing.mul_nonneg (show 0 ≤ s-3 by grind) (show 0 ≤ -z by grind)
    grind
  · intro hz
    have a := OrderedRing.mul_nonneg (show 0 ≤ s-3 by grind) (show 0 ≤ z by grind)
    grind

-- Final integer loss in interpolation after (4/r)^m / m! <= 2^(10*m).
theorem loss (J m : Nat) (d : m + 2 = 2*J) :
    256 * (m+1) * 2^(10*m) ≤ 2^(22*J) := by
  have h1 : ∀ i : Nat, i + 1 ≤ 2^i := by
    intro i
    induction i with
    | zero => decide
    | succ i ih => rw [Nat.pow_succ]; omega
  have h2 := Nat.mul_le_mul_right (2^(10*m)) (Nat.mul_le_mul_left 256 (h1 m))
  change 256 * (m+1) * 2^(10*m) ≤ 2^8 * 2^m * 2^(10*m) at h2
  rw [← Nat.pow_add, ← Nat.pow_add] at h2
  exact Nat.le_trans h2 (Nat.pow_le_pow_right (by decide) (by omega))

private theorem mono (s t : R) (hs : 0 ≤ s) (hle : s ≤ t) (n : Nat) :
    0 ≤ s^n ∧ s^n ≤ t^n := by
  induction n with
  | zero => rw [Semiring.pow_zero, Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    have h0 := OrderedRing.mul_nonneg ih.1 hs
    have h1 := OrderedRing.mul_nonneg ih.1 (show 0 ≤ t-s by grind)
    have h2 := OrderedRing.mul_nonneg (show 0 ≤ t^n-s^n by grind) (show 0 ≤ t by grind)
    grind

attribute [local instance] Semiring.natCast
private theorem step (s t u v k : R)
    (a : 0 ≤ s*(v+k*(u*s)-(k+1)*u*t))
    (b : 0 ≤ (t-s)*(v-u*s)) :
    0 ≤ v*t+(k+1)*(u*s*s)-(k+1+1)*(u*s)*t := by grind

-- Supporting line for x^(n+1), the scalar step in both trace comparisons.
theorem tangent (s t : R) (hs : 0 ≤ s) (ht : 0 ≤ t) (n : Nat) :
    0 ≤ t^(n+1) + (n : R) * s^(n+1) - ((n : R)+1)*s^n*t := by
  induction n with
  | zero => grind
  | succ n ih =>
    have a := OrderedRing.mul_nonneg hs ih
    have b : 0 ≤ (t-s)*(t^(n+1)-s^(n+1)) := by
      by_cases h : s ≤ t
      · have c := (mono s t hs h (n+1)).2
        exact OrderedRing.mul_nonneg (by grind) (by grind)
      · have c := (mono t s ht (by grind) (n+1)).2
        exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)
    rw [Semiring.natCast_succ, Semiring.pow_succ t (n+1), Semiring.pow_succ s (n+1)]
    rw [Semiring.pow_succ s n] at a b ⊢
    exact step s t (s^n) (t^(n+1)) (n : R) a b

-- e,f are the log losses at sides D and 2D.
theorem pressure (p q e f : R) (hp : p = q + 16*e - f) (he : 0 ≤ e)
    (hf : 0 ≤ f) (hes : 3200*e ≤ 1) (hfs : 1600*f ≤ 1) :
    200*(p-q) ≤ 1 ∧ 200*(q-p) ≤ 1 := by grind

#print axioms quarter
#print axioms cap
#print axioms loss
#print axioms tangent
#print axioms pressure
end Spin
