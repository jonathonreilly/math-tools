import Init
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Blocks

-- Constants after using exp(1) > 8/3. 360/(8/3) = 135.
theorem constants :
    120 * 241 * 121 + 49 * 135^3 < 200000000 ∧
    2000000000 * 3^22 < 8^22 := by decide

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem productLE {x y u v : R} (hx : 0 ≤ x) (hv : 0 ≤ v)
    (h : x ≤ u) (k : y ≤ v) : x*y ≤ u*v := by
  exact le_trans (mul_le_mul_of_nonneg_left k hx) (mul_le_mul_of_nonneg_right h hv)

theorem powers {x y : R} (hx : 0 ≤ x) (h : x ≤ y) (n : Nat) :
    0 ≤ x^n ∧ x^n ≤ y^n := by
  induction n with
  | zero => grind
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    exact ⟨mul_nonneg ih.1 hx, productLE ih.1 (le_trans hx h) ih.2 h⟩

-- u = 1/(d-1), v = 1/d. The term q is a coefficient norm bound per block.
theorem term (d q A z u v : R) (k : Nat)
    (hd : 0 ≤ d) (hq : 0 ≤ q) (hA : d*q ≤ A) (hz : q ≤ z)
    (hu : (d-1)*u = 1) (hv : d*v = 1) (hu0 : 0 ≤ u) (hv0 : 0 ≤ v) :
    d^2 * q^(k+4) ≤ (A^4 * z^k) * (u-v) := by
  have eq : u-v = u*v := by grind
  have h0 := mul_nonneg hu0 hv0
  have h1 : v^2 ≤ u-v := by
    have : v*v ≤ u*v := mul_le_mul_of_nonneg_right (by grind) hv0
    grind
  have h2 := powers (mul_nonneg hd hq) hA 4
  have h3 := powers hq hz k
  have h4 := productLE h2.1 (le_trans h3.1 h3.2) h2.2 h3.2
  have h5 := productLE (mul_nonneg h2.1 h3.1) (show 0 ≤ u-v by grind) h4 h1
  have id : d^2 * q^(k+4) = ((d*q)^4 * q^k) * v^2 := by
    rw [Semiring.pow_add]
    grind
  exact le_trans (le_of_eq id) h5

def partialSum (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => partialSum f n + f n

-- Arbitrary finite Fourier truncation. i = 0 corresponds to dimension 2.
theorem spinSum (d q u : Nat → R) (A z : R) (k N : Nat)
    (hd : ∀ i, 0 ≤ d i) (hq : ∀ i, 0 ≤ q i)
    (hA : ∀ i, d i * q i ≤ A) (hz : ∀ i, q i ≤ z)
    (hp : ∀ i, 0 ≤ u i) (first : u 0 = 1)
    (hu : ∀ i, (d i-1) * u i = 1) (hv : ∀ i, d i * u (i+1) = 1) :
    partialSum (fun i => d i ^ 2 * q i ^ (k+4)) N ≤ A^4 * z^k := by
  let C := A^4 * z^k
  have h : partialSum (fun i => d i ^ 2 * q i ^ (k+4)) N ≤ C * (1-u N) := by
    induction N with
    | zero => simp only [partialSum, first]; grind
    | succ n ih =>
      have e := term _ _ _ _ _ _ k (hd n) (hq n) (hA n) (hz n)
        (hu n) (hv n) (hp n) (hp (n+1))
      simp only [partialSum]
      unfold C at *
      grind
  have pos := powers (hq 0) (hz 0) k
  have posC : 0 ≤ C := mul_nonneg (show 0 ≤ A^4 by
    have : 0 ≤ (A^2)^2 := sq_nonneg
    grind) (le_trans pos.1 pos.2)
  exact le_trans h (by have := mul_nonneg posC (hp N); unfold C at *; grind)

#print axioms constants
#print axioms powers
#print axioms term
#print axioms spinSum
end Blocks
