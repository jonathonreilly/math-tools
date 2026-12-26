import Std

/- At fixed internal variables each pair consists of a boundary factor and
   its constant floor. The retained part splits at the first floor.
   No hypothesis of independence of the spatial slice measure is used. -/
namespace Residual
open Std Lean.Grind
variable {R : Type} [CommRing R]

def full : List (R × R) → R
  | [] => 1
  | (w, _) :: t => w * full t

def rest : List (R × R) → R
  | [] => 1
  | (w, b) :: t => (w-b) * rest t

def seen : List (R × R) → R
  | [] => 0
  | (w, b) :: t => b * full t + (w-b) * seen t

theorem split (l : List (R × R)) : full l = seen l + rest l := by
  induction l with
  | nil => simp only [full, seen, rest]; grind
  | cons h t ih =>
    obtain ⟨w,b⟩ := h
    simp only [full, seen, rest]
    rw [ih]
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
open OrderedRing

theorem residualBound (q : R) (l : List (R × R))
    (h : ∀ f ∈ l, 0 ≤ f.1 - f.2 ∧ f.1 - f.2 ≤ q*f.1) :
    0 ≤ rest l ∧ rest l ≤ q^l.length * full l := by
  induction l with
  | nil =>
    simp only [full, rest, List.length_nil, Semiring.pow_zero, Semiring.one_mul]
    exact ⟨zero_le_one, le_refl _⟩
  | cons p t ih =>
    obtain ⟨w,b⟩ := p
    have hb : 0 ≤ w-b ∧ w-b ≤ q*w := h (w,b) (by simp)
    have ht := ih (fun f hf => h f (List.mem_cons_of_mem _ hf))
    have hqw : 0 ≤ q*w := by grind
    simp only [rest, full, List.length_cons, Semiring.pow_succ]
    constructor
    · have hn := mul_le_mul_of_nonneg_left ht.1 hb.1
      rw [Semiring.mul_zero] at hn
      exact hn
    · have h₁ := mul_le_mul_of_nonneg_right hb.2 ht.1
      have h₂ := mul_le_mul_of_nonneg_left ht.2 hqw
      have he : q*w*(q^t.length * full t) = q^t.length * q * (w*full t) := by grind
      rw [← he]
      grind

/- t is the full trace, z the discarded trace, s the retained
   squared Hilbert-Schmidt norm, p the full squared norm.
   The analytic projection inequalities are premises. -/
theorem compression (t z s p : R) (ht : 0 ≤ t)
    (hz : 6001*z ≤ t) (hs : 3000*(t-z)*(t-z) ≤ 3001*s)
    (hp : s ≤ p) :
    3000*6000^2*t*t ≤ 3001*6001^2*p := by
  have h₀ : 0 ≤ 6000*t := by grind
  have h₁ : 6000*t ≤ 6001*(t-z) := by grind
  have h₂ := mul_le_mul_of_nonneg_left h₁ h₀
  have h₃ := mul_le_mul_of_nonneg_right h₁ (show 0 ≤ 6001*(t-z) by grind)
  grind

theorem logBudget :
    (8+4+2+1 : Rat) * (2*(6001/6000-1) + (3001/3000-1)) = 1/100 := by
  decide +kernel

#print axioms split
#print axioms residualBound
#print axioms compression
#print axioms logBudget
end Residual
