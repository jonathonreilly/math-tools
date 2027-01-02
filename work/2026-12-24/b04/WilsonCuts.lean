import Std

/- Rational inequalities used by the deterministic boundary test.
   Geometry and group integration are separate, as explained in the entry. -/
namespace WilsonCuts

theorem sq (x : Rat) : 0 ≤ x^2 := by
  rcases Rat.nonneg_total x with h|h
  · rw [show x^2=x*x by grind]; exact Rat.mul_nonneg h h
  · rw [show x^2=(-x)*(-x) by grind]; exact Rat.mul_nonneg h h

theorem fourEdges (a b c d : Rat) (far : 2 ≤ a+b+c+d) :
    1 ≤ a^2+b^2+c^2+d^2 := by
  have gap : 0 ≤ (a^2+b^2+c^2+d^2) - 1 := by
    rw [show a^2+b^2+c^2+d^2 - 1 =
        ((a-1/2)^2+(b-1/2)^2+(c-1/2)^2+(d-1/2)^2) + (a+b+c+d-2) by grind]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg
      (sq _) (sq _)) (sq _)) (sq _)) ((Rat.le_iff_sub_nonneg _ _).mp far)
  exact (Rat.le_iff_sub_nonneg _ _).mpr gap

theorem packing (x y z : Nat) (hx : 3 ≤ x) (hy : 3 ≤ y) :
    x*y*z ≤ 9*((x/2)*(y/2)*z) := by
  have u : x ≤ 3*(x/2) := by omega
  have v : y ≤ 3*(y/2) := by omega
  have p := Nat.mul_le_mul_right z (Nat.mul_le_mul u v)
  rw [show 3*(x/2)*(3*(y/2))*z = 9*((x/2)*(y/2)*z) by grind] at p
  exact p

theorem margin (volume squares off diag : Rat)
    (hv : 0 ≤ volume) (hp : volume ≤ 9*squares)
    (hf : squares ≤ 2*off) (hn : 128*diag ≤ 3*volume) :
    volume ≤ 32*(off-diag) := by
  grind

#print axioms fourEdges
#print axioms packing
#print axioms margin
end WilsonCuts
