import Std

/- A rational comparison forest. At a root the mass is m, the
   displacement m*u and the energy m*u*u. At a branch W is total
   child mass, W*v total child displacement and F total child energy.
   The last coordinate counts curvature + gap - 2(error + slack). -/

namespace Curvature

theorem localBudget (m W u v e h g : Rat)
    (hw : 0 ≤ W) (hu : -1 ≤ u) (hu' : u ≤ 1)
    (he : -e ≤ m*u - W*v) (he' : m*u - W*v ≤ e)
    (hh : 0 ≤ h) (hg : 0 ≤ g) (price : m - W + g ≤ h) :
    m*u*u - W*v*v + g ≤ 2*(W-m) + 2*(e+h) := by
  have a : 0 ≤ 1 + u := by grind
  have b : 0 ≤ 1 - u := by grind
  have c : 0 ≤ e - (m*u - W*v) := by grind
  have d : 0 ≤ e + (m*u - W*v) := by grind
  have p := Rat.mul_nonneg a c
  have q := Rat.mul_nonneg b d
  have sq : 0 ≤ (v-u)*(v-u) := by
    by_cases hvu : 0 ≤ v-u
    · exact Rat.mul_nonneg hvu hvu
    · have huv : 0 ≤ u-v := by grind
      have := Rat.mul_nonneg huv huv
      grind
  have r := Rat.mul_nonneg hw sq
  have s : 0 ≤ W-m+h := by grind
  have t := Rat.mul_nonneg (Rat.mul_nonneg a b) s
  have usq : 0 ≤ u*u := by
    by_cases hzero : 0 ≤ u
    · exact Rat.mul_nonneg hzero hzero
    · have hneg : 0 ≤ -u := by grind
      have := Rat.mul_nonneg hneg hneg
      grind
  have j := Rat.mul_nonneg usq hh
  grind

inductive Forest : Rat → Rat → Rat → Rat → Rat → Prop
  | leaf (m u : Rat) (hm : 0 ≤ m) (hl : -1 ≤ u) (hr : u ≤ 1) :
      Forest m (m*u) (m*u*u) m 0
  | join {m z E L C w y F R B : Rat} :
      Forest m z E L C → Forest w y F R B →
      Forest (m+w) (z+y) (E+F) (L+R) (C+B)
  | branch {W v F L C : Rat} (m u e h g : Rat)
      (sub : Forest W (W*v) F L C)
      (hm : 0 < m) (hw : 0 < W) (hu : -1 ≤ u) (hu' : u ≤ 1)
      (he : -e ≤ m*u - W*v) (he' : m*u - W*v ≤ e)
      (hh : 0 ≤ h) (hg : 0 ≤ g) (price : m - W + g ≤ h) :
      Forest m (m*u) (m*u*u) L (C + (F - W*v*v) + g - 2*(e+h))

theorem totalBudget {m z E L C : Rat} (tree : Forest m z E L C) :
    C + E + 2*m ≤ 3*L := by
  induction tree with
  | leaf m u hm hl hr =>
    have a : 0 ≤ 1 + u := by grind
    have b : 0 ≤ 1 - u := by grind
    have := Rat.mul_nonneg hm (Rat.mul_nonneg a b)
    grind
  | join => grind
  | branch m u e h g sub hm hw hu hu' he he' hh hg price ih =>
    have := localBudget m _ u _ e h g (Rat.le_of_lt hw) hu hu' he he' hh hg price
    grind

#print axioms Curvature.totalBudget
end Curvature
