import Std

namespace Spin
open Std Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- x j may be cos (φ + jθ) or its negative. The sum takes every other term.
def wave (x : Nat → R) (a : Nat) : Nat → R
  | 0 => 0
  | n+1 => x a + wave x (a+2) n

theorem pair (c u v w : R) (hv : v^2 ≤ 1) (h : u + w = 2*c*v) :
    2*(u+w) ≤ 2*(1+c^2) := by
  have := OrderedRing.sq_nonneg (a := c - v)
  grind

theorem triple (c v : R) (hc : c^2 ≤ 1) (lo : -1 ≤ v) (hi : v ≤ 1) :
    2*((4*c^2-1)*v) ≤ 3*(1+c^2) := by
  have h₁ := OrderedRing.mul_nonneg (show 0 ≤ 1-c^2 by grind)
    (show 0 ≤ 3+2*v by grind)
  have h₂ := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := c))
    (show 0 ≤ 1-v by grind)
  grind

theorem upper (c : R) (x : Nat → R) (hc : c^2 ≤ 1)
    (hb : ∀ j, -1 ≤ x j ∧ x j ≤ 1 ∧ (x j)^2 ≤ 1)
    (hr : ∀ j, x j + x (j+2) = 2*c*x (j+1)) (a d : Nat) (hd : 2 ≤ d) :
    2 * wave x a d ≤ (d : R) * (1+c^2) := by
  induction d using Nat.strongRecOn generalizing a with
  | ind d ih =>
    match d with
    | 0 | 1 => omega
    | 2 =>
      have h := pair c (x a) (x (a+1)) (x (a+2)) (hb _).2.2 (hr a)
      clear hb hr ih
      simp only [wave]
      grind
    | 3 =>
      have h := triple c (x (a+2)) hc (hb _).1 (hb _).2.1
      have p := hr a
      have q := hr (a+1)
      have r := hr (a+2)
      clear hb hr ih
      have e : x a + (x (a+2) + x (a+4)) = (4*c^2-1)*x (a+2) := by
        grind
      simp only [wave]
      grind
    | n+4 =>
      have h := pair c (x a) (x (a+1)) (x (a+2)) (hb _).2.2 (hr a)
      have t := ih (n+2) (by omega) (a+2+2) (by omega)
      clear hb hr ih
      rw [wave, wave]
      rw [Semiring.natCast_add] at t ⊢
      grind
#print axioms upper
end Spin
