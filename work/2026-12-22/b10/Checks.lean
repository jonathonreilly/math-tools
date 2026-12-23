import Std
open Std Lean.Grind Lean.Grind.OrderedRing

variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

-- Clearing the positive denominator 3w at the half-line barrier T = 2/3.
theorem barrier (w : R) (hw : 0 < w) : 6*w < 9*w*w*w + 2 := by
  by_cases h : 3*w ≤ 1
  · have hp := mul_pos (mul_pos hw hw) hw
    grind
  · have hs := mul_nonneg (show (0:R) ≤ w + 1 by grind)
          (sq_nonneg (a := 2*w-1))
    grind
#print axioms barrier

-- A positive normalized functional. For the application this is integration
-- on the product of two independent row marginals.
structure Average (I : Type) (R : Type) [CommRing R] [LE R] where
  E : (I → R) → R
  add : ∀ f g, E (fun i => f i + g i) = E f + E g
  sub : ∀ f g, E (fun i => f i - g i) = E f - E g
  scale : ∀ (c : R) f, E (fun i => c * f i) = c * E f
  const : ∀ c, E (fun _ => c) = c
  mono : ∀ f g, (∀ i, f i ≤ g i) → E f ≤ E g

variable {I : Type}

-- A square decomposition, valid even at a zero of the transfer kernel.
theorem probeSquare (k g s a b : R) (hk : 0 ≤ k) (hs : 0 ≤ s) (h : s*g = 1) :
    2*a*b*((k-1)^2) ≤ a^2*((k^2-1)*(k-1)*s) + b^2*((k+1)*g) := by
  have hp := mul_nonneg hs (sq_nonneg (a := a*(k-1)+b*g))
  have hm := mul_nonneg (mul_nonneg hs hk) (sq_nonneg (a := a*(k-1)-b*g))
  have eq : a^2*((k^2-1)*(k-1)*s) + b^2*((k+1)*g) - 2*a*b*((k-1)^2) =
      s*(a*(k-1)+b*g)^2 + s*k*(a*(k-1)-b*g)^2 := by grind
  grind

theorem traceBudget (p : Average I R) (k g : I → R) (L : R) (hl : 0 < L)
    (hk : p.E (fun i => (k i)^2) = 1) (hg : p.E (fun i => (g i)^2) = L^2) :
    p.E (fun i => (k i+1)*g i) ≤ 2*L := by
  have h := p.mono (fun i => (2*L)*((k i+1)*g i))
    (fun i => L^2*((k i)^2+1) + 2*(g i)^2) (by
      intro i
      have h1 := sq_nonneg (a := L*k i - g i)
      have h2 := sq_nonneg (a := L - g i)
      grind)
  rw [p.scale, p.add, p.scale, p.add, hk, p.const, p.scale, hg] at h
  apply Classical.byContradiction
  intro hbad
  have := mul_pos hl (show 0 < p.E (fun i => (k i+1)*g i) - 2*L by grind)
  grind

#print axioms probeSquare
#print axioms traceBudget

theorem meanSquare (p : Average I R) (f : I → R) :
    (p.E f)^2 ≤ p.E (fun i => (f i)^2) := by
  have h := p.mono (fun i => (2*p.E f)*f i)
      (fun i => (f i)^2 + (p.E f)^2) (by
        intro i
        have := sq_nonneg (a := f i - p.E f)
        grind)
  rw [p.scale, p.add, p.const] at h
  grind

theorem probeCost (p : Average I R) (k g s : I → R) (L Q : R)
    (hl : 0 < L) (hk : p.E (fun i => (k i)^2) = 1)
    (hg : p.E (fun i => (g i)^2) = L^2) (hpos : ∀ i, 0 ≤ k i)
    (hs : ∀ i, 0 ≤ s i) (hinv : ∀ i, s i * g i = 1)
    (hq : p.E (fun i => ((k i)^2-1)*(k i-1)*s i) ≤ Q) :
    (p.E (fun i => (k i-1)^2))^2 ≤ 2*L*Q := by
  let d := p.E (fun i => (k i-1)^2)
  have h := p.mono (fun i => (2*(2*L)*d)*((k i-1)^2))
      (fun i => (2*L)^2*(((k i)^2-1)*(k i-1)*s i) + d^2*((k i+1)*g i))
      (fun i => probeSquare _ _ _ _ _ (hpos i) (hs i) (hinv i))
  rw [p.scale, p.add, p.scale, p.scale] at h
  have hb := traceBudget p k g L hl hk hg
  have hu := mul_nonneg (sq_nonneg (a := d))
      (show 0 ≤ 2*L - p.E (fun i => (k i+1)*g i) by grind)
  have hv := mul_nonneg (sq_nonneg (a := 2*L))
      (show 0 ≤ Q - p.E (fun i => ((k i)^2-1)*(k i-1)*s i) by grind)
  change d^2 ≤ 2*L*Q
  apply Classical.byContradiction
  intro bad
  have := mul_pos hl (show 0 < d^2 - 2*L*Q by grind)
  grind

theorem purityBridge (p : Average I R) (k c : I → R)
    (hk : p.E (fun i => (k i)^2) = 1) (hc : (p.E k)^2 ≤ p.E c) :
    1 - p.E (fun i => (c i)^2) ≤ 2*p.E (fun i => (k i-1)^2) := by
  have h := p.mono (fun i => (k i)^2 - 2*k i + 1) (fun i => (k i-1)^2)
      (by intro i; grind)
  rw [p.add, p.sub, hk, p.scale, p.const] at h
  have h1 := meanSquare p c
  have h2 := sq_nonneg (a := p.E c - 1)
  have h3 := sq_nonneg (a := p.E k - 1)
  grind

#print axioms meanSquare
#print axioms probeCost
#print axioms purityBridge

-- a,b denote two conditional expectations, with their own averaging laws.
-- a(z) is the mean of k(X,z). b is the conditional mean of 1/sqrt(w(X))
-- given two guards making X and Y conditionally iid.
theorem returnDirection {J H : Type} (p : Average I R) (r : Average J R)
    (guards : Average H R) (k c g s : I → R) (a : J → R) (b : H → R)
    (L P Q : R) (hl : 0 < L) (hk : p.E (fun i => (k i)^2) = 1)
    (hg : p.E (fun i => (g i)^2) = L^2) (hpos : ∀ i, 0 ≤ k i)
    (hs : ∀ i, 0 ≤ s i) (hinv : ∀ i, s i * g i = 1)
    (ha : p.E k = r.E a) (hc : p.E c = r.E (fun j => (a j)^2))
    (hb : p.E s = (guards.E b)^2)
    (hb2 : p.E (fun i => (k i)^2*s i) = guards.E (fun j => (b j)^2))
    (hp : P = p.E (fun i => (c i)^2)) (hu : P ≤ 1)
    (hq : Q = p.E (fun i => ((k i)^2-1)*k i*s i)) :
    (1-P)^2 ≤ 8*L*Q := by
  have hm := meanSquare guards b
  have hr := meanSquare r a
  have hsmall := p.mono (fun i => ((k i)^2-1)*(k i-1)*s i)
    (fun i => ((k i)^2-1)*k i*s i - ((k i)^2*s i - s i)) (by intro i; grind)
  rw [p.sub, p.sub, hb, hb2] at hsmall
  have h1 := probeCost p k g s L Q hl hk hg hpos hs hinv (by grind)
  have h2 := purityBridge p k c hk (by grind)
  let d := p.E (fun i => (k i-1)^2)
  have h3 := mul_nonneg (show 0 ≤ 2*d - (1-P) by grind)
    (show 0 ≤ 2*d + (1-P) by grind)
  grind

theorem perAxisLoss (P L Q : R) (hp : (1-P)^2 ≤ 8*L*Q)
    (hsmall : 18024008*L*Q ≤ 1) : 1500*(1-P) ≤ P := by
  apply Classical.byContradiction
  intro bad
  have := mul_pos (show 0 < 1501*(1-P)-1 by grind) (show 0 < 1501*(1-P)+1 by grind)
  grind

theorem fourCosts (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

-- Deterministic obstruction for the product-ray rank witness when s ≥ 2.
-- If r is the top squared Schmidt coefficient, then the rank-witness
-- upper bound s*h ≤ (s-1)r+1 cannot certify r larger than r itself.
theorem productRay (s h r : R) (hs : 1 < s) (hhr : h ≤ r)
    (hr : r ≤ 1) (a : R) (ha : (s-1)*a ≤ s*h - 1) : a ≤ r := by
  apply Classical.byContradiction
  intro bad
  have h1 := mul_nonneg (show 0 ≤ s by grind) (show 0 ≤ r-h by grind)
  have h2 := mul_pos (show 0 < s-1 by grind) (show 0 < a-r by grind)
  grind
#print axioms returnDirection
#print axioms perAxisLoss
#print axioms fourCosts
#print axioms productRay

-- The canonical two-copy projection improves the elementary lower
-- bound on the largest weight by the variance divided by 1+P.
theorem projectedPair (P S h r : R) (hp : 0 ≤ P) (hs : P^2 ≤ S)
    (hpr : P ≤ r) (hsr : S ≤ r*P)
    (hh : 2*(1+P)*h = 1+2*P+S) :
    (1+P)*(2*h-1-P) = S-P^2 ∧ P ≤ 2*h-1 ∧ 2*h-1 ≤ r := by
  have hl : P ≤ 2*h-1 := by
    apply Classical.byContradiction
    intro bad
    have := mul_pos (show 0 < 1+P by grind) (show 0 < P-(2*h-1) by grind)
    grind
  have hu : 2*h-1 ≤ r := by
    apply Classical.byContradiction
    intro bad
    have := mul_pos (show 0 < 1+P by grind) (show 0 < 2*h-1-r by grind)
    grind
  grind

-- Allow the probe to have squared length w instead of one.
theorem weightedRows (p : Average I R) (k c : I → R)
    (hk : p.E (fun i => (k i)^2) = 1) (hpos : ∀ i, 0 ≤ k i)
    (hc : (p.E k)^2 ≤ p.E c) :
    1 - p.E (fun i => (c i)^2) ≤ 2*p.E (fun i => ((k i)^2-1)*k i) := by
  have h := p.mono (fun i => (k i-1)^2)
      (fun i => ((k i)^2-1)*k i - ((k i)^2-1)) (by
        intro i
        have := mul_nonneg (hpos i) (sq_nonneg (a := k i - 1))
        grind)
  rw [p.sub, p.sub, hk, p.const] at h
  have := purityBridge p k c hk hc
  grind

theorem weightedThreshold (P Q : R) (hp : 1-P ≤ 2*Q)
    (hq : 3002*Q ≤ 1) : 1500*(1-P) ≤ P := by grind

-- Delete large rows. The mask is the product of one-point keep indicators.
-- tau is the tail probability for one row, bounded under the common marginal.
theorem trimmedRows (p : Average I R) (k c m : I → R) (tau : R)
    (hk : p.E (fun i => (k i)^2) = 1) (hpos : ∀ i, 0 ≤ k i)
    (hc : (p.E k)^2 ≤ p.E c)
    (hm : ∀ i, 0 ≤ m i) (hu : ∀ i, m i ≤ 1)
    (hcov : 0 ≤ p.E (fun i => ((k i)^2-1)*m i))
    (htail : p.E (fun i => (1-m i)*((k i)^2+1)) ≤ 4*tau) :
    1 - p.E (fun i => (c i)^2) ≤
        2*(p.E (fun i => ((k i)^2-1)*k i*m i) + 4*tau) := by
  have h := p.mono (fun i => (k i-1)^2)
      (fun i => (((k i)^2-1)*k i*m i - ((k i)^2-1)*m i)
        + (1-m i)*((k i)^2+1)) (by
        intro i
        have h1 := mul_nonneg (mul_nonneg (hm i) (hpos i)) (sq_nonneg (a := k i - 1))
        have h2 := mul_nonneg (show 0 ≤ 1-m i by have := hu i; grind) (hpos i)
        grind)
  rw [p.add, p.sub] at h
  have := purityBridge p k c hk hc
  grind

-- SU(2) single-link radial integration by parts and angular estimates.
theorem radialMoment (k s u : R) (hk : 0 ≤ k) (hu : u ≤ s)
    (hi : 4*(1-s) = 1 + k*u) : 3 ≤ (4+k)*s := by
  have := mul_nonneg hk (show 0 ≤ s-u by grind)
  grind

theorem angularSaving (a : R) (ha : 0 ≤ a) (hu : a ≤ 1) :
    2*a ≤ 10*a - 8*a^2 := by
  have := mul_nonneg ha (show 0 ≤ 1-a by grind)
  grind

theorem characterTriple (x : R) (hx : 0 ≤ x) (hu : x ≤ 1) :
    -(6 - 3*x) ≤ 6-8*x ∧ 6-8*x ≤ 6-3*x := by grind

-- t is the mean of sin^2(phi)/4. K bounds the two radial denominators.
theorem kickCost (K a b t : R) (hk : 0 < K) (ha : 3 ≤ K*a)
    (hb : 3 ≤ K*b) (ht : 2*a*b ≤ 15*t) : 12 ≤ 5*K^2*(2*t) := by
  have h1 := mul_nonneg (show 0 ≤ K*a-3 by grind) (show 0 ≤ K*b by grind)
  have h2 := mul_nonneg (sq_nonneg (a := K)) (show 0 ≤ 15*t - 2*a*b by grind)
  have h3 := mul_pos hk hk
  grind

-- Dyadic cancellation in terms of log partition values.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem telescope (z0 z1 z2 z3 z4 : R) :
    16*z0-z4 = 8*(2*z0-z1)+4*(2*z1-z2)+2*(2*z2-z3)+(2*z3-z4) := by grind
#print axioms projectedPair
#print axioms weightedRows
#print axioms weightedThreshold
#print axioms trimmedRows
#print axioms radialMoment
#print axioms angularSaving
#print axioms characterTriple
#print axioms kickCost
#print axioms telescope
