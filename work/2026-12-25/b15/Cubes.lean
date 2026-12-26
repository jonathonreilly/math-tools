import Std
/- Face incidence certificate for a 4D patch. Coordinates packed additively
   with strides 1,5,25,125. Link 0 goes from (1,2,2,2) to (2,2,2,2).
   Each face key records lower corner and two increasing positive strides.
   Path transports and probability estimates are separate hand arguments. -/
namespace Cubes
abbrev Key := Int × Nat × Nat
def origin : Int := 311
def directions : List Int := [5, -5, 25, -25, 125, -125]
def base (i : Int) : Int := origin + min i 0
def side (i : Int) (shift : Int) : Key := (base i + shift, 1, i.natAbs)
def pairs : List (Int × Int) :=
  directions.flatMap fun i =>
    (directions.filter fun j => i.natAbs < j.natAbs).map fun j => (i,j)
def others (ij : Int × Int) : List Key :=
  let (i,j) := ij
  let b := origin + min i 0 + min j 0
  [(b, i.natAbs, j.natAbs), (b+1, i.natAbs, j.natAbs), side i j, side j i]
def faces := directions.map (fun i => side i 0) ++ pairs.flatMap others

theorem counts : pairs.length = 12 ∧ faces.length = 54 := by decide +kernel
theorem disjoint : faces.Nodup := by decide +kernel

-- If s² = 6 + 2(adj + opp) and opp ≥ -3, then 2 adj ≤ s².
theorem pairBudget (sq adj opp : Int) (h : sq = 6 + 2*(adj+opp))
    (lo : -3 ≤ opp) : 2*adj ≤ sq := by omega
-- Chord version of the cost with all denominators cleared.
theorem cost (s adj : Int) (h : 2*adj ≤ s^2) :
    8*(6-s) + 2*(12-adj) ≥ 8*(9-s)-s^2 := by omega
theorem widths : 16*3*4*4*4 = 3072 := by decide
#print axioms counts
#print axioms disjoint
#print axioms pairBudget
#print axioms cost
#print axioms widths
end Cubes
