import Std

/- Scalar part of the comparisons in tools/pinched-step.md and
   tools/mixed-projector.md and the sign tests in tools/flip-support.md.
   All operator, trace, spectral and log hypotheses are external.
   No assertion about the Wilson measure is made here. -/
open Std Lean.Grind
namespace Pressure
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

section Finite
variable [DecidableLE R]
-- Each pair contains diagonal data (a_i,b_i) after diagonalizing A within
-- each eigenspace of B. Here we take a finite list of such pairs.
def pos (x : R) := if x ≤ 0 then 0 else x
def margin (z : R × R) := z.1 - 4 * z.2^2
def cost : List (R × R) → R
  | [] => 0
  | z :: zs => pos (margin z) + cost zs
def test (f : R × R → R) : List (R × R) → R
  | [] => 0
  | z :: zs => f z * margin z + test f zs
def selector (z : R × R) : R := if margin z ≤ 0 then 0 else 1

theorem capTest (f : R × R → R) (hf : ∀ z, 0 ≤ f z ∧ f z ≤ 1)
    (zs : List (R × R)) : test f zs ≤ cost zs := by
  induction zs with
  | nil => simp [test, cost]
  | cons z zs ih =>
    have h₁ := hf z
    have hh : f z * margin z ≤ pos (margin z) := by
      unfold pos
      split
      · exact OrderedRing.mul_nonpos_of_nonneg_of_nonpos h₁.1 (by assumption)
      · have := OrderedRing.mul_le_mul_of_nonneg_right h₁.2 (show 0 ≤ margin z by grind)
        grind
    simp only [test, cost]
    grind

theorem bestTest (zs : List (R × R)) :
    (∀ z : R × R, 0 ≤ selector z ∧ selector z ≤ 1) ∧
    test selector zs = cost zs := by
  constructor
  · intro z
    unfold selector
    split <;> grind
  · induction zs with
    | nil => rfl
    | cons z zs ih =>
      have hh : selector z * margin z = pos (margin z) := by
        unfold selector pos
        split <;> grind
      simp only [test, cost, hh, ih]

-- Totals on the complement of one top eigenvector of B.
def total (i : R × R → R) : List (R × R) → R
  | [] => 0
  | z :: zs => i z + total i zs

theorem tail (zs : List (R × R)) (h : ∀ z ∈ zs, 0 ≤ z.2) :
    0 ≤ total Prod.snd zs ∧
    total Prod.fst zs ≤ 4 * (total Prod.snd zs)^2 + cost zs := by
  induction zs with
  | nil => simp only [total, cost]; grind
  | cons z zs ih =>
    have hb := h z (by simp)
    have rem := ih (fun y hy => h y (by simp [hy]))
    have cross := OrderedRing.mul_nonneg hb rem.1
    have hz : z.1 ≤ 4 * z.2^2 + pos (margin z) := by
      unfold pos margin
      split <;> grind
    simp only [total, cost]
    grind

end Finite

-- Upper bounds on loss after projecting away a trial line.
def Step (b a : R) : Prop :=
  0 ≤ a ∧ 3025 * a ≤ 3025 * 4 * b^2 + 1

-- The dual test for the residual uses the complement of the trial line.
theorem residual (a b p r : R) (ha : 0 ≤ a) (hp : a ≤ p)
    (h : p ≤ 4 * b^2 + r) (hr : 3025 * r ≤ 1) : Step b a := by
  unfold Step
  grind

theorem finiteStep [DecidableLE R] (top : R × R) (zs : List (R × R)) (a : R)
    (hb : ∀ z ∈ zs, 0 ≤ z.2) (ha : 0 ≤ a) (hp : a ≤ total Prod.fst zs)
    (hr : 3025 * cost (top :: zs) ≤ 1) : Step (total Prod.snd zs) a := by
  apply residual a _ _ _ ha hp (tail zs hb).2
  have : 0 ≤ pos (margin top) := by unfold pos; split <;> grind
  simp only [cost] at hr
  grind

-- A stationary example with leakage between 1/10 and 1/8 fails the test.
theorem stationary (p : R) (h₁ : 1 ≤ 10 * p) (h₂ : 8 * p ≤ 1) :
    1 < 3025 * (p - 4 * p^2) := by
  have h := OrderedRing.mul_le_mul_of_nonneg_right h₂ (show 0 ≤ p by grind)
  grind

-- All denominators are cleared. Avoid division and any rounding.
theorem improve (a b n m : R) (s : Step b a) (hb : 0 ≤ b)
    (cap : n * b ≤ 1) (hn : 0 < n) (hm : 0 ≤ m)
    (price : m * (4 * 3025 + n^2) ≤ 3025 * n^2) : m * a ≤ 1 := by
  have hnn := OrderedRing.mul_pos hn hn
  have hnb := OrderedRing.mul_nonneg (Std.le_of_lt hn) hb
  have hsq := OrderedRing.mul_le_mul_of_nonneg_right cap hnb
  have hb2 : n^2 * b^2 ≤ 1 := by grind
  have hscale := OrderedRing.mul_le_mul_of_nonneg_left s.2 (Std.le_of_lt hnn)
  have budget : 3025 * n^2 * a ≤ 4 * 3025 + n^2 := by grind
  have paid := OrderedRing.mul_le_mul_of_nonneg_left budget hm
  by_cases h : 1 < m * a
  · have huge := OrderedRing.mul_lt_mul_of_pos_left h hnn
    grind
  · grind

theorem five (a b c d e f : R) (ha : 0 ≤ a) (h : 8 * a ≤ 1)
    (s₁ : Step a b) (s₂ : Step b c) (s₃ : Step c d)
    (s₄ : Step d e) (s₅ : Step e f) : 3003 * f ≤ 1 := by
  have b₁ := improve b a 8 15 s₁ ha h (by grind) (by grind) (by grind)
  have b₂ := improve c b 15 55 s₂ s₁.1 b₁ (by grind) (by grind) (by grind)
  have b₃ := improve d c 55 600 s₃ s₂.1 b₂ (by grind) (by grind) (by grind)
  have b₄ := improve e d 600 2900 s₄ s₃.1 b₃ (by grind) (by grind) (by grind)
  exact improve f e 2900 3003 s₅ s₄.1 b₄ (by grind) (by grind) (by grind)

theorem stays (a b : R) (ha : 0 ≤ a) (h : 3003 * a ≤ 1)
    (s : Step a b) : 3003 * b ≤ 1 :=
  improve b a 3003 3003 s ha h (by grind) (by grind) (by grind)

theorem chain (x : Nat → R) (h₀ : 0 ≤ x 0) (h₁ : 8 * x 0 ≤ 1)
    (hs : ∀ i, Step (x i) (x (i+1))) (k : Nat) :
    3003 * x (5 + k) ≤ 1 := by
  induction k with
  | zero => exact five _ _ _ _ _ _ h₀ h₁ (hs 0) (hs 1) (hs 2) (hs 3) (hs 4)
  | succ k ih =>
    have prev : 0 ≤ x (5 + k) := by
      rw [show 5 + k = 4 + k + 1 by omega]
      exact (hs (4 + k)).1
    exact stays _ _ prev ih (hs (5 + k))

-- Two mixed moments. The second entry of a pair is now the rescaled
-- reference eigenvalue t_i = b_i / c. The first entry is the mass of A.
def poly (t : R) := 1 - 5 * t^4 + 4 * t^5
def avg (f : R → R) : List (R × R) → R
  | [] => 0
  | z :: zs => z.1 * f z.2 + avg f zs

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem expansion (zs : List (R × R)) :
    avg poly zs = total Prod.fst zs - 5 * avg (fun t => t^4) zs
      + 4 * avg (fun t => t^5) zs := by
  induction zs with
  | nil => simp only [avg, total]; grind
  | cons z zs ih =>
    simp only [avg, total, ih]
    unfold poly
    grind

theorem lower (t : R) (ht : 0 ≤ t) : (1-t)^2 ≤ poly t := by
  have t₂ := OrderedRing.mul_nonneg ht ht
  have t₃ := OrderedRing.mul_nonneg t₂ ht
  have f : 0 ≤ 2*t + 3*t^2 + 4*t^3 := by grind
  have := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := 1-t)) f
  unfold poly
  grind

theorem far (t : R) (ht : 0 ≤ t) (h : 36*t ≤ 35) :
    1 ≤ 1296 * poly t := by
  have hs := OrderedRing.mul_nonneg (show 0 ≤ 35 - 36*t by grind)
    (show 0 ≤ 35 - 36*t by grind)
  have := lower t ht
  grind

theorem small (t : R) (ht : 0 ≤ t) (h : 7*t ≤ 1) :
    3003 ≤ 3025 * poly t := by
  have mul := OrderedRing.mul_le_mul_of_nonneg_right h ht
  have t₂ := OrderedRing.mul_nonneg ht ht
  have cap : 49 * (t*t) ≤ 1 := by grind
  have mul₂ := OrderedRing.mul_le_mul_of_nonneg_right cap t₂
  have t₅ := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg t₂ t₂) ht
  unfold poly
  grind

theorem avgLower (zs : List (R × R)) (m n : R)
    (h : ∀ z ∈ zs, 0 ≤ z.1 ∧ m ≤ n * poly z.2) :
    m * total Prod.fst zs ≤ n * avg poly zs := by
  induction zs with
  | nil => simp only [avg, total]; grind
  | cons z zs ih =>
    have q := h z (by simp)
    have := OrderedRing.mul_le_mul_of_nonneg_left q.2 q.1
    have rest := ih (fun t ht => h t (by simp [ht]))
    simp only [total, avg]
    grind

-- x is the largest eigenvalue of B. 9 t_i ≤ 10 b_i for c ≥ 9/10.
-- The sum of x and any other eigenvalue is at most one.
theorem mixed (top : R × R) (zs : List (R × R)) (x : R)
    (norm : total Prod.fst (top :: zs) = 1)
    (data : ∀ z ∈ top :: zs, 0 ≤ z.1 ∧ 0 ≤ z.2 ∧ 9*z.2 ≤ 10*x)
    (rest : ∀ z ∈ zs, 9*z.2 ≤ 10*(1-x))
    (test : 3025 * avg poly (top :: zs) ≤ 1) :
    7 < 8*x ∧ 3003 * total Prod.fst zs ≤ 1 := by
  have hx : 7 < 8*x := by
    by_cases bad : 8*x ≤ 7
    · have ht := avgLower (top :: zs) 1 1296 (by
        intro z hz
        have hd := data z hz
        exact ⟨hd.1, far z.2 hd.2.1 (by grind)⟩)
      have hn : 1 ≤ 1296 * avg poly (top :: zs) := by rw [norm] at ht; grind
      grind
    · grind
  have ht := avgLower zs 3003 3025 (by
    intro z hz
    have hd := data z (by simp [hz])
    have hr := rest z hz
    exact ⟨hd.1, small z.2 hd.2.1 (by grind)⟩)
  have hd := data top (by simp)
  have l := lower top.2 hd.2.1
  have hq := OrderedRing.sq_nonneg (a := 1-top.2)
  have nn := OrderedRing.mul_nonneg hd.1 (show 0 ≤ poly top.2 by grind)
  simp only [avg] at test
  exact ⟨hx, by grind⟩

-- Product trial. After n independent factors of local loss d the
-- squared overlap z = (1-d)^n satisfies z * (1+n*d) ≤ 1.
def budget (d : R) : Nat → R
  | 0 => 0
  | n+1 => budget d n + d

theorem productLoss (d : R) (hd : 0 ≤ d) (hu : d ≤ 1) (n : Nat) :
    0 ≤ budget d n ∧ 0 ≤ (1-d)^n ∧ (1-d)^n * (1+budget d n) ≤ 1 := by
  induction n with
  | zero =>
      simp only [budget]
      grind
  | succ n ih =>
      have h := OrderedRing.mul_nonneg ih.1 hd
      have h₂ := OrderedRing.mul_nonneg hd hd
      have z := OrderedRing.mul_nonneg ih.2.1 (show 0 ≤ 1-d by grind)
      have old : (1-d) * (1+budget d n+d) ≤ 1+budget d n := by grind
      have step := OrderedRing.mul_le_mul_of_nonneg_left old ih.2.1
      simp only [budget, Semiring.pow_succ]
      grind

theorem productTest (d : R) (hd : 0 ≤ d) (hu : d ≤ 1) (n : Nat)
    (cheap : 3025 * (1-(1-d)^n) ≤ 1) : 3024 * budget d n ≤ 1 := by
  have h := productLoss d hd hu n
  have hz : 3024 ≤ 3025 * (1-d)^n := by grind
  have := OrderedRing.mul_le_mul_of_nonneg_right hz h.1
  grind

-- t is purity, w is minus its logarithm. logBound is an analytic premise.
theorem one (a t w : R) (ha : 3003 * a ≤ 1)
    (purity : (1-a)^2 ≤ t) (hw : 0 ≤ w) (logBound : w*t ≤ 1-t) :
    3001 * w ≤ 2 := by
  have hsq := OrderedRing.sq_nonneg (a := a)
  have ht : 3001 ≤ 3003 * t := by grind
  have aux := OrderedRing.mul_le_mul_of_nonneg_right ht hw
  grind

theorem telescope (z₀ z₁ z₂ z₃ z₄ : R)
    (a : 3001 * (2*z₀-z₁) ≤ 2) (b : 3001 * (2*z₁-z₂) ≤ 2)
    (c : 3001 * (2*z₂-z₃) ≤ 2) (d : 3001 * (2*z₃-z₄) ≤ 2) :
    100 * (16*z₀-z₄) < 1 := by
  grind

#print axioms capTest
#print axioms bestTest
#print axioms finiteStep
#print axioms stationary
#print axioms chain
#print axioms expansion
#print axioms mixed
#print axioms productTest
#print axioms one
#print axioms telescope

-- A centre involution interchanges the two sign spaces under an odd
-- plaquette multiplier. Haar and operator estimates enter as premises.
theorem oneFlip (x p beta : R) (hb : 256 ≤ beta)
    (entropy : 16 * beta * (1-x) ≤ 3 * beta + 16 * 68)
    (odd : 4*x ≤ 1 + 15*p) :
    1 ≤ 15*p ∧ 1 < 3025*p := by
  have hx : 1 ≤ 2*x := by
    by_cases h : 2*x < 1
    · have h₀ := OrderedRing.mul_lt_mul_of_pos_left h (show 0 < beta by grind)
      grind
    · grind
  grind

-- This numerical inequality bounds the Hamming-ball exponential base.
theorem volumeBase : (17 : Nat)^8 < 2 * 16^8 := by decide

-- a² bounds the product of the sign fraction and ball size.
-- d² bounds the probability outside the ball. p is the retained mass.
theorem manyFlip (a d p : R) (ha : 0 ≤ a) (hd : 0 ≤ d)
    (cap : 16*a^2 ≤ 1) (tail : 16*d^2 ≤ 1) (trial : p ≤ (a+d)^2) :
    4*p ≤ 1 ∧ 1 < 3025*(1-p) := by
  have h := OrderedRing.sq_nonneg (a := a-d)
  have := OrderedRing.mul_nonneg ha hd
  grind

#print axioms oneFlip
#print axioms volumeBase
#print axioms manyFlip
end Pressure
