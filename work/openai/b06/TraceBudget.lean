import Init

/- Algebra after the analytic estimates in coverage.md.
   No assumption about Wilson measures is discharged here. -/
open Std Lean.Grind
namespace TraceBudget
variable {R : Type} [CommRing R]

theorem telescope (a b c d e : R) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by grind

theorem anchor (a b c : R) :
    256*a-c = 16*(16*a-b)+(16*b-c) := by grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- A finite list of spectral weights (including the constant mode).
-- w = λ^t, p = λ^v, a = mass of an L²-normalized mode on G,
-- r = squared coefficient of the normalized indicator of G.
structure Mode (R : Type) where
  w : R
  p : R
  a : R
  r : R

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
def total (f : Mode R → R) : List (Mode R) → R
  | [] => 0
  | x :: xs => f x + total f xs

-- The premise on each mode follows by restricting the Dirichlet integral
-- to G × G and applying the retained Poincaré inequality there.
theorem sumModes (xs : List (Mode R)) (γ : R)
    (h : ∀ x ∈ xs, 0 ≤ x.w ∧ γ*(x.a-x.r) ≤ 1-x.p) :
    γ*(total (fun x => x.w*x.a) xs - total (fun x => x.w*x.r) xs)
      ≤ total Mode.w xs - total (fun x => x.w*x.p) xs := by
  induction xs with
  | nil => simp [total]; grind
  | cons x xs ih =>
    have ⟨hw, hgap⟩ := h x (by simp)
    have htail := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
    have hhead := OrderedRing.mul_le_mul_of_nonneg_left hgap hw
    simp only [total]
    grind

-- The projection term is a conditional return probability.
theorem projection {g m r : R} (hg : 0 < g) (hm : g*m = r) (hr : r ≤ g) :
    m ≤ 1 := by
  apply Classical.byContradiction
  intro h
  have h' : 1 < m := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h' hg
  grind

-- E is the integrated Dirichlet form on the retained edges.
theorem traceStep {s s' b m γ E : R} (hγ : 0 ≤ γ) (hm : m ≤ 1)
    (lower : γ*((1-b)*(1+s)-m) ≤ E) (upper : E ≤ s-s') :
    s' ≤ (1-γ*(1-b))*s + γ*b := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hm hγ
  grind

-- A common contraction q with no division in the statement.
theorem barrier {s s' b m γ E q z : R}
    (hγ : 0 ≤ γ) (hm : m ≤ 1) (lower : γ*((1-b)*(1+s)-m) ≤ E)
    (upper : E ≤ s-s') (hs : 0 ≤ s) (hb : 6001*b ≤ 1)
    (hq : 0 ≤ q) (he : 6001*(1-q) = 6000*γ) (hz : 6000*s ≤ 1+z) :
    6000*s' ≤ 1+q*z := by
  have hstep := traceStep hγ hm lower upper
  have h1 : 0 ≤ 1+s := by grind
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hb h1
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left h2 hγ
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left hz hq
  have h5 : 6001*(1-q)*s = 6000*γ*s := congrArg (· * s) he
  grind

theorem iterate (S B M E : Nat → R) (γ q z : R) (n : Nat)
    (hγ : 0 ≤ γ) (hq : 0 ≤ q) (he : 6001*(1-q) = 6000*γ)
    (init : 6000*S 0 ≤ 1+z)
    (input : ∀ i, i < n → M i ≤ 1 ∧ γ*((1-B i)*(1+S i)-M i) ≤ E i ∧
     E i ≤ S i-S (i+1) ∧ 0 ≤ S i ∧ 6001*B i ≤ 1) :
    6000*S n ≤ 1+q^n*z := by
  induction n with
  | zero => simpa [Semiring.pow_zero, Semiring.one_mul]
  | succ n ih =>
    have hprev := ih (fun i hi => input i (Nat.lt_succ_of_lt hi))
    obtain ⟨hm, hl, hu, hs, hb⟩ := input n (Nat.lt_succ_self n)
    have out := barrier hγ hm hl hu hs hb hq he hprev
    rw [Semiring.pow_succ]
    grind

theorem finish {u w : R} (h : 6000*u ≤ 1+w) (hw : w ≤ 1) :
    3000*u ≤ 1 := by grind

theorem budget (d e f g s t u v : R)
    (hd : d ≤ 2*s) (he : e ≤ 2*t) (hf : f ≤ 2*u) (hg : g ≤ 2*v)
    (hs : 3000*s ≤ 1) (ht : 3000*t ≤ 1) (hu : 3000*u ≤ 1) (hv : 3000*v ≤ 1) :
    100*(8*d+4*e+2*f+g) ≤ 1 := by grind

-- Exponents relative to log R. The first line uses log R₁.
theorem schedule {a b c d : R}
    (ha : 4*a = 7) (hb : 4*b = 5) (hc : 40*c = 37) (hd : 4*d = 1) :
    16*(d*a)-8 = -1 ∧ 5 < 3*a ∧ 4 < 5*c ∧ c < 1 ∧
    80*(1-d) = 48*b ∧ 80*c-48 = 26 ∧ 80*(1+d-c) = 26 ∧
    26-80*(b*d) = 1 := by
  have h1 := congrArg (· * a) hd
  have h2 := congrArg (· * d) hb
  grind

-- Deterministic lower energy bound for an autocorrelation attraction.
-- V = (L+R)^3 and d is the diagonal value of its kernel.
theorem lowerEnergy {V W N d u c : R} (hv : 0 < V)
    (hc : 2*c = 2*u+d) (hcs : N^2 ≤ V*(2*W+N*d)) :
    0 ≤ 2*(W-u*N)+V*c^2 := by
  have h1 := OrderedRing.sq_nonneg (a := N-V*c)
  have h2 := congrArg (fun x => V*N*x) hc
  have h3 : 0 ≤ V*(2*(W-u*N)+V*c^2) := by grind
  apply Classical.byContradiction
  intro h
  have h4 : 2*(W-u*N)+V*c^2 < 0 := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h4 hv
  grind

-- Here d is the tail exponent σ, b is the first range jump and
-- e = 1-(1-d)/q is the subsequent pressure error exponent.
theorem rotatedSchedule {q b d e : R} (hq : 1 < q)
    (hd : d < 1) (hmargin : (q+1)*d < 1) (hb : b*(1-d) = q)
    (he : q*e = q-(1-d)) :
    0 < 1-b*d ∧ 0 < e-q*d := by
  have h1 := congrArg (· * d) hb
  have h2 : 0 < q-1 := by grind
  have h3 : 0 < 1-(q+1)*d := by grind
  have h4 := OrderedRing.mul_lt_mul_of_pos_left h3 h2
  have h5 : 0 < (1-d)*(1-b*d) := by grind
  have h6 : 0 < q*(e-q*d) := by grind
  constructor
  · apply Classical.byContradiction
    intro h
    have := OrderedRing.mul_nonpos_of_nonneg_of_nonpos
      (show 0 ≤ 1-d by grind) (show 1-b*d ≤ 0 by grind)
    grind
  · apply Classical.byContradiction
    intro h
    have := OrderedRing.mul_nonpos_of_nonneg_of_nonpos
      (show 0 ≤ q by grind) (show e-q*d ≤ 0 by grind)
    grind

#print axioms telescope
#print axioms anchor
#print axioms sumModes
#print axioms projection
#print axioms traceStep
#print axioms barrier
#print axioms iterate
#print axioms finish
#print axioms budget
#print axioms schedule
#print axioms lowerEnergy
#print axioms rotatedSchedule
end TraceBudget
