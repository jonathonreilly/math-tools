import Std

-- Scalar and counting steps only. The identification with a Wilson torus
-- and the real exponential estimates are separate mathematical arguments.
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Flip

-- q records the number of selected edges, k the number of cancelled pairs.
-- Four incident cubes require four distinct other plaquettes.
theorem support_six {s q k : Nat} (hcount : s + 2*k = 6*q)
    (hcubes : 1 + 4 ≤ s) : 6 ≤ s := by
  omega

theorem packing (sizes : List Nat) (volume : Nat)
    (h : ∀ s ∈ sizes, 6 ≤ s) (hcap : sizes.sum ≤ 6 * volume) :
    sizes.length ≤ volume := by
  suffices 6 * sizes.length ≤ sizes.sum by omega
  clear hcap
  induction sizes with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hi := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons]
    omega

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

-- Pair a configuration and its flip. The unnormalized masses are u and v.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem odd_pair (u v f a : R) (ha : (u + v) * a = u - v) :
    u * f + v * (-f) = u * (f * a) + v * (f * a) := by
  have h := congrArg (fun z => z * f) ha
  grind

-- Set u = exp(-2 * beta * s) and z = exp(-12 * beta) by hand.
theorem tanh_loss (x u z : R) (hu : 0 ≤ u) (hv : u ≤ z) (hu1 : u ≤ 1)
    (hx : (1 + u) * x = 1 - u) : 0 ≤ x ∧ x ≤ 1 ∧ 1 - x ≤ 2*z := by
  have hx0 : 0 ≤ x := by
    by_cases ha : 0 ≤ x
    · exact ha
    have hneg := mul_le_mul_of_nonneg_left (show x ≤ 0 by grind) hu
    grind
  have hp := mul_nonneg hu hx0
  have hx1 : x ≤ 1 := by grind
  have hn := mul_le_mul_of_nonneg_left hx1 hu
  grind

theorem prod_loss (xs : List R) (δ : R)
    (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1 ∧ 1 - x ≤ δ) :
    0 ≤ xs.prod ∧ xs.prod ≤ 1 ∧ 1 - xs.prod ≤ (xs.length : R) * δ := by
  induction xs with
  | nil =>
    simp only [List.prod_nil, List.length_nil, Semiring.natCast_zero, Semiring.zero_mul]
    grind
  | cons x xs ih =>
    obtain ⟨a,b,c⟩ := hx x (by simp)
    obtain ⟨e,f,g⟩ := ih (fun y hy => hx y (by simp [hy]))
    have hu := mul_le_mul_of_nonneg_right b e
    have hp := mul_nonneg a e
    have hl := mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 1-xs.prod by grind)
    simp only [List.prod_cons, List.length_cons, Semiring.natCast_succ]
    grind

theorem obstruction (xs : List R) (sizes : List Nat) (volume : Nat)
    (hpair : xs.length = sizes.length) (hsize : ∀ s ∈ sizes, 6 ≤ s)
    (hcap : sizes.sum ≤ 6 * volume)
    (δ : R) (hn : 0 ≤ δ)
    (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1 ∧ 1 - x ≤ δ) :
    1 - (volume : R) * δ ≤ xs.prod := by
  have hlen : xs.length ≤ volume := hpair ▸ packing sizes volume hsize hcap
  have ht := mul_le_mul_of_nonneg_right
    (natCast_le_natCast_of_le (R := R) _ _ hlen) hn
  have hp := (prod_loss xs δ hx).2.2
  grind

#print axioms support_six
#print axioms packing
#print axioms odd_pair
#print axioms tanh_loss
#print axioms prod_loss
#print axioms obstruction
end Flip
