import Std
/- Algebra for cell rounding on products of compact manifolds.
   The variance tensorization and differential identities are hand proofs. -/
namespace Averaged
open Std Lean.Grind
section
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- W is the integral of K^2 times the local squared slope budget.
-- T uses the square of that budget. The last hypothesis is Cauchy-Schwarz.
theorem cell (B C W T : R) (hb : 0 < B) (hc : 0 ≤ C) (hcb : C ≤ B)
    (var : B^2-C^2 ≤ W) (cs : W^2 ≤ B^2*T) : (B-C)^2 ≤ T := by
  have nd : 0 ≤ B-C := by grind
  have extra := OrderedRing.mul_nonneg hc nd
  have bd : B*(B-C) ≤ W := by grind
  have bnd := OrderedRing.mul_nonneg (show 0 ≤ B by grind) nd
  have sq := OrderedRing.mul_le_mul_of_nonneg_left bd bnd
  have sq' := OrderedRing.mul_le_mul_of_nonneg_right bd (show 0 ≤ W by grind)
  by_cases lt : T < (B-C)^2
  · have hp := OrderedRing.mul_lt_mul_of_pos_left lt (OrderedRing.mul_pos hb hb)
    grind
  · grind

-- Inputs come from two integrations by parts in one coordinate.
theorem moments (d L m2 m4 : R) (dn : 0 ≤ d) (ln : 0 ≤ L)
    (first : 2*m2 ≤ d*L) (second : 2*m4 ≤ (d+2)*L*m2) :
    4*m4 ≤ d*(d+2)*L^2 := by
  have step := OrderedRing.mul_le_mul_of_nonneg_left first
    (OrderedRing.mul_nonneg (show 0 ≤ d+2 by grind) ln)
  grind

-- Compare fourth powers of two unit-ball norms.
theorem fourth (a b e : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (la : a ≤ 1) (lb : b ≤ 1) (delta : a-b ≤ e) (en : 0 ≤ e) :
    a^4-b^4 ≤ 4*e := by
  have aa := OrderedRing.mul_nonneg ha ha
  have bb := OrderedRing.mul_nonneg hb hb
  have eu := OrderedRing.mul_le_mul_of_nonneg_right la en
  have ev := OrderedRing.mul_le_mul_of_nonneg_right lb en
  have p := OrderedRing.mul_le_mul_of_nonneg_right delta ha
  have q := OrderedRing.mul_le_mul_of_nonneg_right delta hb
  have diff : a*a-b*b ≤ 2*e := by grind
  have r := OrderedRing.mul_le_mul_of_nonneg_right diff aa
  have s := OrderedRing.mul_le_mul_of_nonneg_right diff bb
  have u := OrderedRing.mul_le_mul_of_nonneg_right la ha
  have v := OrderedRing.mul_le_mul_of_nonneg_right lb hb
  have u' := OrderedRing.mul_le_mul_of_nonneg_left (show a*a ≤ 1 by grind) en
  have v' := OrderedRing.mul_le_mul_of_nonneg_left (show b*b ≤ 1 by grind) en
  grind
end

-- Q for the square-root matrix of two unbiased signs.
theorem signs {R : Type} [CommRing R] (a b : R) :
    2*(2*(a^2+b^2)^2+2*(2*a*b)^2) =
      2*(2*(a^2+b^2))^2-(2*(a^2-b^2))^2 := by grind

-- 21/10 bounds the arc/chord conversion from four trace bins.
-- (135/4)^(1/4) < 5/2, and 2*(21/(4*2500)+7/2500^2)^2 < 10^(-5).
theorem arithmetic :
    100*2500^2 < (441:Nat)*(2500^2-1) / 4 ∧
    135*2^4 < (4:Nat)*5^4 ∧ 3*21^2 < (7:Nat)*2*10^2 ∧
    2*100000*(21*2500+4*7)^2 < (4*(2500:Nat)^2)^2 ∧
    (1700+25000)*424733 = (267:Nat)*(1700*25000-1700-25000) ∧
    1500*(267*999999 + 16*424733) < (424733:Nat)*999999 ∧
    2*25^2 < (1700:Nat) := by decide +kernel
#print axioms cell
#print axioms moments
#print axioms fourth
#print axioms signs
#print axioms arithmetic
end Averaged
