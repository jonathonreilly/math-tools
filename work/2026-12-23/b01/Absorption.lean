import Init
open Std Lean Grind

namespace Absorption
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- x = F(t)/F(0), y = F(2t)/F(0), u is the retained part at 2t.
-- The last two assumptions only use the charge on the side above the floor.
theorem window {x y u g b e r : R} (hg : 0 < g) (hr : r < 1)
    (he : 0 ≤ e) (schwarz : x*x ≤ y)
    (good : u ≤ b*x + e)
    (charge : g*g < y → y ≤ u+r*y)
    (budget : b*g + e ≤ (1-r)*(g*g)) :
    x ≤ g := by
  apply LinearOrder.le_of_not_lt
  intro h
  have hx := Preorder.lt_trans hg h
  have h1 := OrderedRing.mul_lt_mul_of_pos_left h hg
  have h2 := OrderedRing.mul_lt_mul_of_pos_right h hx
  have useCharge := charge (by grind)
  have hxg : 0 < x-g := by grind
  have hc : 0 < 1-r := by grind
  have high := OrderedRing.mul_lt_mul_of_pos_left h hc
  have slope : b ≤ (1-r)*g := by
    apply LinearOrder.le_of_not_lt
    intro bad
    have huge := OrderedRing.mul_lt_mul_of_pos_right bad hg
    have eq : (1-r)*g*g = (1-r)*(g*g) := by grind
    grind
  have side : 0 < (1-r)*x+(1-r)*g-b := by
    have t := OrderedRing.mul_pos hc hx
    grind
  have pos := OrderedRing.mul_pos hxg side
  have ident : (x-g)*((1-r)*x+(1-r)*g-b) =
      (1-r)*(x*x)-b*x-((1-r)*(g*g)-b*g) := by grind
  have sch := OrderedRing.mul_le_mul_of_nonneg_left schwarz (Preorder.le_of_lt hc)
  have eq : (1-r)*y = y-r*y := by grind
  rw [ident] at pos
  grind

#print axioms window
end Absorption
