import Init

open Std Lean.Grind Lean.Grind.OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- Polynomial steps of the retained-axes estimate, with positive denominators cleared. -/
namespace Axes

theorem modeTwo (s : R) (hs : 0 ≤ s) (hu : s ≤ 1) :
    -1 ≤ 3*s - 1 ∧ 3*s - 1 ≤ 2*s := by grind

theorem modeThreeUpper (t : R) (h : 0 ≤ t) (hu : t ≤ 1) :
    t * (5*t^2 - 3) ≤ 2*t^2 := by
  have := mul_nonneg (mul_nonneg h (show 0 ≤ 1-t by grind)) (show 0 ≤ 5*t+3 by grind)
  grind

theorem modeThreeCritical (t : R) (h : 5*t^2 = 1) :
    (t*(5*t^2-3))^2 ≤ 1 := by
  rw [h]
  grind

theorem modeFour (s : R) (h : 0 ≤ s) (hu : s ≤ 1) :
    -4 ≤ 35*s^2-30*s+3 ∧
    (2*s ≤ 1 → 35*s^2-30*s+3 ≤ 4) ∧
    (1 ≤ 2*s → 35*s^2-30*s+3 ≤ 8*s) := by
  refine ⟨?_, ?_, ?_⟩
  · have := sq_nonneg (a := 7*s-3)
    grind
  · intro ha
    have := mul_nonneg h (show 0 ≤ 1-2*s by grind)
    grind
  · intro ha
    have := mul_nonneg (show 0 ≤ 1-s by grind) (show 0 ≤ 35*s-3 by grind)
    grind

theorem modeFiveCritical (s : R) (hu : s ≤ 1) (h : 21*s^2-14*s+1 = 0) :
    s*(63*s^2-70*s+15)^2 ≤ 16 := by
  have eq : 63*s^2-70*s+15 = 12-28*s := by grind
  rw [eq]
  have := congrArg (fun x : R => s*x) h
  grind

theorem modeFiveUpper (t : R) (h : 1 ≤ 2*t^2) (ht : 0 ≤ t) (hu : t ≤ 1) :
    t*(63*t^4-70*t^2+15) ≤ 8*t^2 := by
  have hb : 0 ≤ 63*t^3+63*t^2-7*t-15 := by
    have := mul_nonneg ht (sq_nonneg (a := t))
    grind
  have := mul_nonneg (mul_nonneg ht (show 0 ≤ 1-t by grind)) hb
  grind

theorem highModes (s : R) (h : 0 ≤ s) (hu : s ≤ 1) :
    (2*s ≤ 1 → 5+3*s+3*s^2+5*s^3 ≤ 8) ∧
    (1 ≤ 2*s → 5+3*s+3*s^2+5*s^3 ≤ 16*s) := by
  constructor
  · intro ha
    have ha' : 0 ≤ 1-2*s := by grind
    have h2 := mul_nonneg h ha'
    have h3 := mul_nonneg (sq_nonneg (a := s)) ha'
    grind
  · intro ha
    have h2 := sq_nonneg (a := 2*s-1)
    have hb : 0 ≤ 5*s^2+8*s-5 := by grind
    have := mul_nonneg (show 0 ≤ 1-s by grind) hb
    grind

theorem capSplit (d : R) (hu : d ≤ 1) :
    (7*d ≤ 2 → 1 ≤ 2*(1-d)^2) ∧
    (2 ≤ 7*d → 3 ≤ 5*d*(3-3*d+d^2)) := by
  constructor
  · intro ha
    have := sq_nonneg (a := 7*d-2)
    grind
  · intro ha
    have hs := sq_nonneg (a := 1-d)
    have hb : 0 ≤ 49*(1-d)^2 + 35*(1-d)+25 := by grind
    have := mul_nonneg (show 0 ≤ 7*d-2 by grind) hb
    grind

#print axioms modeTwo
#print axioms modeThreeUpper
#print axioms modeThreeCritical
#print axioms modeFour
#print axioms modeFiveCritical
#print axioms modeFiveUpper
#print axioms highModes
#print axioms capSplit
end Axes
