import Init

/- The scalar part of the Hodge deficit estimate. No analytic imports.
   E is a real inner product space in the application. Only the
   displayed polarization identity and nonnegative squares are used.
   Parameter R can be any linearly ordered commutative ring. -/
namespace Deficit
open Lean.Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
variable {E : Type} [Sub E]

theorem two_tests (sq : E → R) (pair : E → E → R)
    (pos : ∀ x, 0 ≤ sq x)
    (polar : ∀ x y, sq (x - y) = sq x + sq y - 2 * pair x y)
    (minus : ∀ x y z, pair (x - y) z = pair x z - pair y z)
    (a A B : E) (orth : pair A B = 0) :
    sq a ≤ sq (a - A) + sq (a - B) := by
  have h := pos ((a - A) - B)
  rw [polar, minus, orth] at h
  rw [polar a B]
  grind

/- U is the squared mass of all other coefficients, V the weighted
   mass of the distinguished coefficient, and d the integrated loss.
   k is the number of other diagonal coefficients. -/
theorem gain (sq : E → R) (pair : E → E → R)
    (pos : ∀ x, 0 ≤ sq x)
    (polar : ∀ x y, sq (x - y) = sq x + sq y - 2 * pair x y)
    (minus : ∀ x y z, pair (x - y) z = pair x z - pair y z)
    (a A B : E) (orth : pair A B = 0)
    (k U V d : R) (hk : 0 ≤ k) (hv : 0 ≤ V)
    (nearA : sq (a - A) ≤ k * U) (nearB : sq (a - B) ≤ V)
    (loss : U + V ≤ d) :
    sq a + U ≤ (k + 1) * d := by
  have h := two_tests sq pair pos polar minus a A B orth
  have hu : U ≤ d := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hu hk
  grind

/- a,b are the two half-kernel products. The submeasure c is
   dominated by both squared products on precisely the same event. -/
theorem common (a b c : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : c ≤ a*a) (hd : c ≤ b*b) :
    (a-b)*(a-b) ≤ a*a+b*b-2*c := by
  have h : c ≤ a*b := by
    by_cases p : a ≤ b
    · have q := OrderedRing.mul_le_mul_of_nonneg_left p ha
      grind
    · have q := OrderedRing.mul_le_mul_of_nonneg_left (show b ≤ a by grind) hb
      grind
  grind

theorem log_budget (x t : R) (small : 1501*x ≤ 1)
    (log_bound : t*(1-x) ≤ x) : 1500*t ≤ 1 := by
  have h : 0 < 1-x := by grind
  apply Classical.byContradiction
  intro hn0
  have hn : 1 < 1500*t := by grind
  have hmul := OrderedRing.mul_lt_mul_of_pos_left hn h
  grind

theorem four_shapes (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) : 100*(8*a+4*b+2*c+d) ≤ 1 := by
  grind

#print axioms two_tests
#print axioms gain
#print axioms common
#print axioms log_budget
#print axioms four_shapes
end Deficit
