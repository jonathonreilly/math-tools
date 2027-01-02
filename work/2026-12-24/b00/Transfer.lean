import Init
open Std Lean.Grind
namespace Transfer
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- a is squared norm, b is sum of squared projection norms,
-- z is squared norm of the sum of the two projected vectors.
theorem projection_loss (a b z c : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (cs : b^2 ≤ a*z) (overlap : z ≤ (1+c)*b) :
    (1-c)*a ≤ 2*a-b := by
  have hz := OrderedRing.mul_le_mul_of_nonneg_left overlap ha
  by_cases h : b = 0
  · have h1 : 0 ≤ (1+c)*a := by
      exact OrderedRing.mul_nonneg (by grind) ha
    grind
  · apply Classical.byContradiction
    intro h2
    have h3 : 0 < b - (1+c)*a := by grind
    have h4 : 0 < b := by grind
    have := OrderedRing.mul_pos h3 h4
    grind

-- One physical rectangle. e bounds the sum of the two projection losses.
theorem purity_budget (v p c e : R) (hv : 0 ≤ v) (hp : p+v=1)
    (hc : 8*c ≤ 3) (h : (1-c)*v ≤ e) (he : 2402*e ≤ 1) :
    0 < p ∧ 1500*(1-p) ≤ p := by
  have := OrderedRing.mul_le_mul_of_nonneg_right hc hv
  grind

theorem telescope (z0 z1 z2 z3 z4 : R) :
    16*z0-z4 = 8*(2*z0-z1)+4*(2*z1-z2)+2*(2*z2-z3)+(2*z3-z4) := by grind

theorem box_budget (d0 d1 d2 d3 : R) (h0 : 1500*d0 ≤ 1)
    (h1 : 1500*d1 ≤ 1) (h2 : 1500*d2 ≤ 1) (h3 : 1500*d3 ≤ 1) :
    100*(8*d0+4*d1+2*d2+d3) ≤ 1 := by grind

theorem two_axis_obstruction (t a b v : R) (ta : t*a ≤ 15*v)
    (tb : t*b ≤ 15*v) : t*(a+b) ≤ 30*v := by grind

theorem spin_cost (j : Nat) (h : 1 ≤ j) : 2 ≤ j*(j+1) := by
  exact Nat.mul_le_mul h (Nat.succ_le_succ h)

theorem strut_cutoff (u t d n : Nat) (h : u ≤ 3*t)
    (hd : 2*d=u+t) (hn : t ≤ 2*n) : d ≤ 4*n := by omega

theorem connected_cutoff (u t d n loops : Nat) (h : u+2*loops=t+2)
    (hd : 2*d=u+t) (hn : t ≤ 2*n) : d ≤ 2*n+1 := by omega

theorem commuting_count : (1 + 3*(2^4-1) + (3^4-1) : Nat) = 6*21 := by decide

#print axioms projection_loss
#print axioms purity_budget
#print axioms telescope
#print axioms box_budget
#print axioms two_axis_obstruction
#print axioms spin_cost
#print axioms strut_cutoff
#print axioms connected_cutoff
#print axioms commuting_count
end Transfer
