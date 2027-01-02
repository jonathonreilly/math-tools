import Std

-- Rational implications only. The eigenvalue bounds and the trace
-- representation of the edge sign average are analytic inputs.
namespace PeriodicCycles

theorem purity (R e : Rat) (he : 0 ≤ e) (h0 : 32/33 ≤ R)
    (h1 : R ≤ 1-e) (h2 : R ≤ (1-e)^2 + e^2) : e ≤ 1/64 := by
  have h : 0 ≤ (1/33-e)*e := Rat.mul_nonneg (by grind) he
  grind

theorem neutral (b : Rat) (h : b * (63/64) ≤ 1) :
    b ≤ 64/63 := by grind

theorem rootTest : (9:Nat)^16 < 63*7^16 := by decide

theorem charged (l a r b fail : Rat)
    (ha : 0 ≤ a) (hau : a ≤ 1) (hr : r ≤ 7/9)
    (hb : 0 ≤ b) (hu : b ≤ 64/63) (hf : 1/7 ≤ fail)
    (hl : l ≤ a + r*(1-a)) (hc : l*a ≤ b*(1-2*fail)) :
    l < 19/20 := by
  have h0 : 0 ≤ (1-a)*(7/9-r) := Rat.mul_nonneg (by grind) (by grind)
  have h1 : 0 ≤ b*(fail-1/7) := Rat.mul_nonneg hb (by grind)
  have hh : l*a ≤ 320/441 := by grind
  apply Classical.byContradiction
  intro bad
  have h2 : 31/40 ≤ a := by grind
  have h3 : 0 ≤ (l-19/20)*a := Rat.mul_nonneg (by grind) ha
  grind

theorem powerBudget : 3200 * 8 * 64 * 19^240 < (63:Nat) * 20^240 := by decide

theorem telescope (x0 x1 x2 x3 x4 : Rat)
    (a : 2*x0-x1 ≤ 2/3200) (b : 2*x1-x2 ≤ 2/3200)
    (c : 2*x2-x3 ≤ 2/3200) (d : 2*x3-x4 ≤ 2/3200) :
    16*x0-x4 < 1/100 := by grind

theorem triangle : 6 * ((3:Nat)^15 + 1) < 7 * (3^15 - 1) := by decide

#print axioms purity
#print axioms neutral
#print axioms rootTest
#print axioms charged
#print axioms powerBudget
#print axioms telescope
#print axioms triangle
end PeriodicCycles
