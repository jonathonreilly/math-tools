import Std

/- Scalar estimates for the projection test. Analytic inputs are hypotheses.
   No special functions, Wilson transfer operator or measure theory here. -/
namespace SpinBudget
open Lean.Grind
open Lean.Grind.OrderedRing

variable {R : Type} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

-- c = normalized absolute character, u = absolute cosine.
theorem paired {c u : R} (hc : 0 ≤ c) (hc1 : c ≤ 1)
    (hp : 3*c ≤ 1 + 2*u) (hu : u ≤ 1) : 3*(c*c) + (1-u*u) ≤ 3 := by
  have h1 : 0 ≤ 1-u := by grind
  have := mul_nonneg h1 h1
  have := mul_le_mul_of_nonneg_right hc1 hc
  grind

-- b = 4 + 6 beta, s = expected sin^2, x = expected squared overlap.
theorem angular {b s x : R} (hb : 0 ≤ b) (hs : 3 ≤ b*s)
    (hx : 3*x + s ≤ 3) : b*x + 1 ≤ b := by
  have h := mul_le_mul_of_nonneg_left hx hb
  grind

-- Multiplicity d^2 is paid from two factors. u=1/(d-1), v=1/d.
theorem twoSteps {x d A u v : R} (hx : 0 ≤ x) (hd : 0 ≤ d)
    (hu : (d-1)*u = 1) (hv : d*v = 1) (hvu : 0 ≤ v) (hnu : v ≤ u)
    (h : d*d*x ≤ A) : d*d*(x*x) ≤ A*A*(u-v) := by
  have hpos := mul_nonneg (mul_nonneg hd hd) hx
  have ha : 0 ≤ A := by grind
  have h1 := mul_le_mul_of_nonneg_right h hpos
  have h2 := mul_le_mul_of_nonneg_left h ha
  have h3 : d*d*x*(d*d*x) ≤ A*A := by grind
  have h4 := mul_le_mul_of_nonneg_right h3 (mul_nonneg hvu hvu)
  have h5 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hnu hvu)
    (mul_nonneg ha ha)
  have id1 : u-v = u*v := by
    calc
      u-v = (d*v)*u - ((d-1)*u)*v := by rw [hu,hv]; grind
      _ = u*v := by grind
  have id2 : d*d*x*(d*d*x)*(v*v) = d*d*(x*x) := by
    calc
      _ = d*d*(x*x)*(d*v)*(d*v) := by grind
      _ = d*d*(x*x) := by rw [hv]; grind
  rw [id2] at h4
  rw [id1]
  grind

theorem repeatBound {x q z B : R} (hx : 0 ≤ x) (hxq : x ≤ q)
    (hz : 0 ≤ z) (hb : z ≤ B) (k : Nat) : z*x^k ≤ B*q^k := by
  have hp (i : Nat) : 0 ≤ z*x^i := by
    induction i with
    | zero => rw [Semiring.pow_zero]; grind
    | succ j ih =>
      rw [Semiring.pow_succ]
      have := mul_nonneg ih hx
      grind
  induction k with
  | zero => rw [Semiring.pow_zero, Semiring.pow_zero]; grind
  | succ j ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    have hq : 0 ≤ q := by grind
    have := mul_le_mul_of_nonneg_left hxq (hp j)
    have := mul_le_mul_of_nonneg_right ih hq
    grind

def partialCost (d x : Nat → R) (k : Nat) : Nat → R
  | 0 => 0
  | n+1 => partialCost d x k n + d n*d n*(x n*x n)*x n^k

theorem spinSum (d x w : Nat → R) (A q : R) (k N : Nat)
    (w0 : w 0 = 1) (hw : ∀ n, 0 ≤ w n) (dec : ∀ n, w (n+1) ≤ w n)
    (hd : ∀ n, 0 ≤ d n) (hu : ∀ n, (d n - 1)*w n = 1)
    (hv : ∀ n, d n*w (n+1) = 1)
    (hx : ∀ n, 0 ≤ x n) (hqx : ∀ n, x n ≤ q)
    (ht : ∀ n, d n*d n*x n ≤ A) :
    partialCost d x k N ≤ A*A*q^k := by
  have bound (n : Nat) : partialCost d x k n ≤ A*A*(1-w n)*q^k := by
    induction n with
    | zero => rw [partialCost,w0]; grind
    | succ n ih =>
      have base := twoSteps (hx n) (hd n) (hu n) (hv n) (hw (n+1)) (dec n) (ht n)
      have pos := mul_nonneg (mul_nonneg (hd n) (hd n)) (mul_nonneg (hx n) (hx n))
      have step := repeatBound (hx n) (hqx n) pos base k
      rw [partialCost]
      grind
  have hq : 0 ≤ q := by have := hx 0; have := hqx 0; grind
  have hp : 0 ≤ q^k := by
    clear bound
    induction k with
    | zero => rw [Semiring.pow_zero]; grind
    | succ j ih => rw [Semiring.pow_succ]; exact mul_nonneg ih hq
  have ha : 0 ≤ A := by
    have := mul_nonneg (mul_nonneg (hd 0) (hd 0)) (hx 0)
    have := ht 0
    grind
  have := mul_nonneg (mul_nonneg (mul_nonneg ha ha) (hw N)) hp
  have := bound N
  grind

-- The four log partitions telescope without changing the coupling.
theorem fourBox (l0 l1 l2 l3 l4 s0 s1 s2 s3 : R)
    (h0 : 2*l0-l1 ≤ 2*s0) (h1 : 2*l1-l2 ≤ 2*s1)
    (h2 : 2*l2-l3 ≤ 2*s2) (h3 : 2*l3-l4 ≤ 2*s3)
    (h : 200*(8*s0+4*s1+2*s2+s3) ≤ 1) : 100*(16*l0-l4) ≤ 1 := by
  grind

#print axioms paired
#print axioms angular
#print axioms twoSteps
#print axioms repeatBound
#print axioms spinSum
#print axioms fourBox
end SpinBudget
