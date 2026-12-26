import Init

/- Only the ordered algebra is formalized. The trace representation, estimates
   on spectra, and the passage to infinite sums are separate hypotheses or
   arguments in coverage.md. No choice of a lattice action is made here. -/
namespace TransferCheck
open Std Lean.Grind

variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- a,b,c,d,e are log partition functions on a face of the size grid.
    Grid points are respectively (1,2),(2,2),(1,4),(2,4),(2,1). -/
theorem rectangle (a b c d e M : R)
    (edge₁ : 2*a - b ≤ M) (edge₂ : 2*e - b ≤ M)
    (positive : c ≤ 2*a) (convex : 3*b ≤ 2*e + d) :
    2*c - d ≤ 3*M := by
  grind

/-- Each entry is a normalized positive eigenvalue paired with the
    fraction of its squared norm outside the tested subspace. -/
def moments (xs : List (R × R)) : R × R × R :=
  match xs with
  | [] => (0, 0, 0)
  | (x,r) :: tail =>
    let (t, l, s) := moments tail
    (t + x, l + x*x*(1-r), s + x*x)

theorem budget (xs : List (R × R)) (u : R)
    (cap : ∀ p ∈ xs, 0 ≤ p.1 ∧ p.1 * p.2 ≤ u) :
    (moments xs).2.2 ≤ (moments xs).2.1 + u * (moments xs).1 := by
  induction xs with
  | nil => simp only [moments]; grind
  | cons p xs ih =>
    obtain ⟨x,r⟩ := p
    have hx : 0 ≤ x ∧ x*r ≤ u := cap (x,r) (by simp)
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hx.2 hx.1
    have hs := ih (fun p hp => cap p (List.mem_cons_of_mem _ hp))
    simp only [moments]
    grind

theorem fourAxis (a b c d e : R)
    (ha : 3000*(2*a-b) ≤ 2) (hb : 3000*(2*b-c) ≤ 2)
    (hc : 3000*(2*c-d) ≤ 2) (hd : 3000*(2*d-e) ≤ 2) :
    100*(16*a-e) ≤ 1 := by
  grind

#print axioms rectangle
#print axioms budget
#print axioms fourAxis
end TransferCheck
