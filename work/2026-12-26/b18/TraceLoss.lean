import Init

/- The visible Hilbert-Schmidt sum H dominates its diagonal partial sum.
   Each pair stores an eigenvalue t and the squared norm x of its observed
   unit eigenvector. n is half the long time. No spectral input is asserted. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Slab

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

private theorem power_pos (n : Nat) {t : R} (ht : 0 ≤ t) : 0 ≤ t^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact zero_le_one
  | succ n ih => rw [Semiring.pow_succ]; exact mul_nonneg ih ht

theorem geom (n : Nat) (t : R) (ht : 0 ≤ t) :
    ((n:R)+1) * (1-t) * t^n + t^n * t ≤ 1 := by
  induction n with
  | zero => rw [Semiring.pow_zero, Semiring.natCast_zero]; grind
  | succ n ih =>
    have h := natCast_nonneg (R := R) (a := n)
    have h' : 0 ≤ (n:R)+1 := by grind
    have hp := mul_nonneg (mul_nonneg h' (power_pos n ht)) (sq_nonneg (a:=1-t))
    rw [Semiring.natCast_succ, Semiring.pow_succ]
    grind

theorem mode (n : Nat) (t x C : R) (ht : 0 ≤ t) (hc : 0 ≤ C)
    (hx : 1-x ≤ C*(1-t)) :
    ((n:R)+1) * (t^(n+n) - t^(n+n)*x^2) ≤ 2*C*t^n := by
  have h := natCast_nonneg (R := R) (a := n)
  have ht' := power_pos n ht
  have hsq := sq_nonneg (a := 1-x)
  have h1 : 1-x^2 ≤ 2*C*(1-t) := by grind
  have h2 := mul_le_mul_of_nonneg_left h1
    (mul_nonneg (show 0 ≤ (n:R)+1 by grind) (mul_nonneg ht' ht'))
  have hg := geom n t ht
  have hp := mul_nonneg ht' ht
  have h3 : ((n:R)+1)*(1-t)*t^n ≤ 1 := by grind
  have h4 := mul_le_mul_of_nonneg_left h3
    (mul_nonneg (mul_nonneg (show (0:R) ≤ 2 by grind) hc) ht')
  rw [Semiring.pow_add]
  grind

def total (f : R × R → R) : List (R × R) → R
  | [] => 0
  | p :: ps => f p + total f ps

theorem trace_loss (n : Nat) (C H : R) (s : List (R × R)) (hc : 0 ≤ C)
    (h : ∀ p ∈ s, 0 ≤ p.1 ∧ 1-p.2 ≤ C*(1-p.1))
    (hdiag : total (fun p => p.1^(n+n)*p.2^2) s ≤ H) :
    ((n:R)+1) * (total (fun p => p.1^(n+n)) s - H) ≤
      2*C*total (fun p => p.1^n) s := by
  have hp := natCast_nonneg (R := R) (a := n)
  induction s generalizing H with
  | nil => simp only [total] at *; have := mul_nonneg (show 0 ≤ (n:R)+1 by grind) hdiag; grind
  | cons p ps ih =>
    have hm := h p (List.mem_cons_self ..)
    have main := mode n p.1 p.2 C hm.1 hc hm.2
    simp only [total] at hdiag ⊢
    have tail := ih (H - p.1^(n+n)*p.2^2)
      (fun a ha => h a (List.mem_cons_of_mem p ha)) (by grind)
    grind

#print axioms trace_loss
end Slab
