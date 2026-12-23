import Init

/- Ordered-ring calculations for an overlap budget.
   The conditional moments and the passage from integrals to those moments
   are hypotheses. No Wilson estimate is postulated as an axiom. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Overlap

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def major (r t : R) := 3 * (1 - r^2) * t^2 + 2 * r^3 * t

theorem below (r t : R) (hr : 0 ≤ r) (ht : 0 ≤ t) :
    major t t ≤ major r t := by
  have h := mul_nonneg (mul_nonneg ht (sq_nonneg (a := t-r)))
    (show 0 ≤ t + 2*r by grind)
  unfold major
  grind

theorem above (r t : R) (hr : 0 ≤ r) (hu : r ≤ 1) (ht : 1 ≤ t) :
    major 1 t ≤ major r t := by
  have h₀ : 0 ≤ t := by grind
  have h₁ := mul_nonneg (mul_nonneg h₀ (sq_nonneg (a := 1-r)))
    (show 0 ≤ 1 + 2*r by grind)
  have h₂ := mul_nonneg (mul_nonneg h₀ (show 0 ≤ t-1 by grind))
    (mul_nonneg (show 0 ≤ 1-r by grind) (show 0 ≤ 1+r by grind))
  unfold major
  grind

/- y1 and y2 are the next first and second moments under the
   subprobability transition. w is the next expected potential. -/
theorem charge (x r y1 y2 e f w a h d : R)
    (hr : 0 ≤ r) (hu : r ≤ 1) (hx : r ≤ x) (hd : 0 ≤ d)
    (m1 : y1 ≤ (1-d)*x+f) (m2 : y2 ≤ x^2+e)
    (bound : w ≤ 3*(1-r^2)*y2 + 2*r^3*y1)
    (loss : h ≤ a + r^4) :
    w + 2*d*h ≤ major r x + 3*(1-r^2)*e + 2*r^3*f + 2*d*a := by
  have h₁ := mul_le_mul_of_nonneg_left m1 (mul_nonneg hr (sq_nonneg (a := r)))
  have h₂ := mul_le_mul_of_nonneg_left m2
    (mul_nonneg (show 0 ≤ 1-r by grind) (show 0 ≤ 1+r by grind))
  have h₃ := mul_le_mul_of_nonneg_left loss hd
  have h₄ := mul_le_mul_of_nonneg_left hx (mul_nonneg hd (mul_nonneg hr (sq_nonneg (a := r))))
  unfold major
  grind

def total (c : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => total c n + c n

theorem telescope (A W c : Nat → R) (d : R) (n : Nat) (start : A 0 = 1)
    (step : ∀ i, i < n → W (i+1) + 2*d*(A i - A (i+1)) ≤ W i + c i) :
    W n + 2*d*(1 - A n) ≤ W 0 + total c n := by
  induction n with
  | zero => rw [start, total]; grind
  | succ n ih =>
    have hp := ih (fun i hi => step i (Nat.lt_succ_of_lt hi))
    have hl := step n (Nat.lt_succ_self n)
    rw [total]
    grind

theorem four (d u v w z a b c e : R)
    (hd : 0 < d)
    (h1 : 2*d*u ≤ a) (h2 : 2*d*v ≤ b)
    (h3 : 2*d*w ≤ c) (h4 : 2*d*z ≤ e)
    (budget : 101 * (8*a+4*b+2*c+e) ≤ 2*d) :
    101 * (8*u+4*v+2*w+z) ≤ 1 := by
  apply Classical.byContradiction
  intro hh
  have h := mul_lt_mul_of_pos_left (show 1 < 101*(8*u+4*v+2*w+z) by grind) hd
  grind

/- A sufficient loss bound using an unnormalised triangular discrimination.
   p = u^2, q = v^2. Multiply through by p+q before integrating. -/
theorem triangular (u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    (u-v)^2*(u^2+v^2) ≤ (u^2-v^2)^2 := by
  have h := mul_nonneg (mul_nonneg hu hv) (sq_nonneg (a := u-v))
  grind

/- A symmetric two-state half slab with diagonal a, off-diagonal b.
   The trace of the fourth power is computed via the entries of its square. -/
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem binary (a b : R) :
    (2*(a^2+b^2))^2 - 2*((a^2+b^2)^2+(2*a*b)^2) = 2*(a^2-b^2)^2 := by
  grind

theorem drop (d A B : R) (h : B ≤ (1-d)*A) :
    d*A ≤ A-B := by
  grind

/- The input (1-h)*l ≤ h is the scalar bound for l = -log(1-h).
   Its analytic proof is separate. -/
theorem perAxis (h l : R) (hl : 0 ≤ l) (cap : 101*h ≤ 1)
    (logBound : (1-h)*l ≤ h) : 100*l ≤ 101*h := by
  have hp := mul_le_mul_of_nonneg_right cap hl
  grind

theorem pressure (u v w z l m n o : R)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) (hz : 0 ≤ z)
    (hl : 0 ≤ l) (hm : 0 ≤ m) (hn : 0 ≤ n) (ho : 0 ≤ o)
    (cap : 101*(8*u+4*v+2*w+z) ≤ 1)
    (bu : (1-u)*l ≤ u) (bv : (1-v)*m ≤ v)
    (bw : (1-w)*n ≤ w) (bz : (1-z)*o ≤ z) :
    100*(8*l+4*m+2*n+o) ≤ 1 := by
  have a := perAxis u l hl (by grind) bu
  have b := perAxis v m hm (by grind) bv
  have c := perAxis w n hn (by grind) bw
  have e := perAxis z o ho (by grind) bz
  grind

/- A state whose first moment is preserved cannot fund a strict drift
   by charging a smaller source than the gain claimed for it. -/
theorem preserved (d x f : R) (h : x ≤ (1-d)*x + f) : d*x ≤ f := by
  grind

#print axioms below
#print axioms above
#print axioms charge
#print axioms telescope
#print axioms four
#print axioms triangular
#print axioms binary
#print axioms drop
#print axioms perAxis
#print axioms pressure
#print axioms preserved
end Overlap
