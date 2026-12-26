import Init

/- Variance and energy arithmetic for a gauge-invariant witness. These
   lemmas take trace identities and integrated estimates as hypotheses. -/
namespace Scan
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

theorem evenVariance (m f s v : R) (low : 0 ≤ m) (high : m ≤ 1)
    (five : 0 ≤ f) (square : s = 1 + m + f) (variance : v = s - m*m) :
    1 ≤ v := by
  have h : 0 ≤ 1-m := by grind
  have hh := OrderedRing.mul_nonneg low h
  grind

-- s is the radial mean of sin², a the spin-one scalar multiplier,
-- and k a uniform upper bound on the concentration parameter.
theorem radial (k s a : R) (hk : 2 ≤ k) (hs : s ≤ 1)
    (parts : 3 ≤ (4+k)*s) (character : 3*a = 3-4*s) :
    -k ≤ (4+k)*a ∧ (4+k)*a ≤ k := by
  have h : 0 ≤ 4+k := by grind
  have b : -1 ≤ 3*a := by grind
  have t := OrderedRing.mul_le_mul_of_nonneg_left b h
  have u : (4+k)*(3*a) = (4+k)*(3-4*s) := congrArg (fun x => (4+k)*x) character
  constructor <;> grind

-- Integrated square difference b on each of n links is at most
-- eight times the average plaquette cost. lip = 1 or 16 (squared).
theorem loopEnergy (b n lip e dir : R)
    (hn : 0 ≤ n) (hl : 0 ≤ lip) (hb : b ≤ 8*n*e)
    (hd : 2*dir ≤ lip*n*b) :
    dir ≤ 4*lip*n*n*e := by
  have p := OrderedRing.mul_nonneg hl hn
  have t := OrderedRing.mul_le_mul_of_nonneg_left hb p
  grind

theorem quotient (g v dir c : R)
    (var : 1 ≤ v) (hg : 0 ≤ g) (gap : g*v ≤ dir) (cost : dir ≤ c) :
    g ≤ c := by
  have p := OrderedRing.mul_le_mul_of_nonneg_left var hg
  grind

#print axioms evenVariance
#print axioms radial
#print axioms loopEnergy
#print axioms quotient
end Scan
