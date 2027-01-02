import Std
/- The sharper estimate. x is the largest excited ratio at short time,
   b the sum of excited ratios, c the sum of their squares, t the sum
   of their tenth powers, d the long-period logarithmic defect. -/
open Lean.Grind
section
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

theorem boxTen (a b c d : R) (ha : 4096*a ≤ 2) (hb : 4096*b ≤ 2)
    (hc : 4096*c ≤ 2) (hd : 4096*d ≤ 2) :
    4096 * (8*a+4*b+2*c+d) ≤ 30 ∧ 100 * (8*a+4*b+2*c+d) < 1 := by grind
end

/- Strict margins for the two-point obstruction at nine steps.
   Multiply through by 196^2 and 196^18 respectively. -/
theorem nineFails : 2*81*196 + 81^2 < 196^2 ∧
    196^18 < 3000*81^9*(196^9-81^9) := by decide +kernel

#print axioms boxTen
#print axioms nineFails
