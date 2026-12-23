import Std

/- A conditional ratio certificate for the two-link test.
   mass, lost are squared norms. moment is the integral with the
   extra factor (1 - s). extra bounds the normalizer correction.
   The estimates on those integrals are hypotheses, proved by hand. -/
open Std Lean.Grind

theorem retained {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (mass lost moment extra : R) (positive : 0 < mass)
    (trial : 3*lost ≤ mass + 4*moment + 3*extra)
    (radial : 40*moment ≤ mass) (small : 100*extra ≤ mass) :
    3*mass < 5*(mass-lost) ∧ mass < 4*(mass-lost) := by
  grind

theorem tailAt100 :
    100 * 50 * 100000 * (2 : Nat)^25 < 5^25 := by
  decide +kernel

/- A finite positive sum version of the averaging step. -/
theorem combine {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (xs : List (R × R)) (h : ∀ p ∈ xs, 3*p.1 ≤ 5*p.2) :
    3*(xs.map Prod.fst).sum ≤ 5*(xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp only [List.map_nil, List.sum_nil] <;> grind
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    grind

#print axioms retained
#print axioms tailAt100
#print axioms combine
