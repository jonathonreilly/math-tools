import Std
/- Four complementary purities, with a common scale to clear denominators.
   The hypotheses are eight times the trace equations, multiplied by two.
   This certificate only checks the scalar elimination and inequalities. -/
namespace FourCuts

theorem eliminate (u p d0 d1 d2 d3 a b c x y z : Rat)
    (h0 : 2 * (u + x + y + z) = 8 * p + d0)
    (h1 : 2 * (u + b + c + z) = 8 * p + d1)
    (h2 : 2 * (u + a + c + y) = 8 * p + d2)
    (h3 : 2 * (u + a + b + x) = 8 * p + d3) :
    4 * (a + b + c + d0) = 16 * p - 4 * u + 3 * d0 + d1 + d2 + d3 := by
  grind

theorem threeChannels (u p d0 d1 d2 d3 m : Rat)
    (hp : u ≤ 3 * p) (h0 : 0 ≤ d0) (h1 : 0 ≤ d1)
    (h2 : 0 ≤ d2) (h3 : 0 ≤ d3)
    (he : 32 * m = 16 * p - 4 * u + 3 * d0 + d1 + d2 + d3) :
    u ≤ 24 * m ∧ (u = 24 * m →
      u = 3 * p ∧ d0 = 0 ∧ d1 = 0 ∧ d2 = 0 ∧ d3 = 0) := by
  grind

theorem orderBound (r L : Int) (cost : -3 ≥ -(5 * L) + (r - 4)) :
    r ≤ 5 * L + 1 := by omega

#print axioms eliminate
#print axioms threeChannels
#print axioms orderBound
end FourCuts
