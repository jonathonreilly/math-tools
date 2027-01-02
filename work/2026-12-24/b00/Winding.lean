import Init
open Std Lean.Grind
namespace Winding
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

private theorem sq (x : R) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · have := OrderedRing.mul_nonneg h h
    grind
  · have hn : 0 ≤ -x := by grind
    have := OrderedRing.mul_nonneg hn hn
    grind

-- Conditional second moment of a dot product of iid unit quaternions.
-- The four diagonal entries sum to one. Off-diagonal squares enter twice.
theorem reflection (a b c d e f g h i j : R) (unit : a+b+c+d=1) :
    1 ≤ 4*(a^2+b^2+c^2+d^2+2*(e^2+f^2+g^2+h^2+i^2+j^2)) := by
  have h1 := sq (4*a-1)
  have h2 := sq (4*b-1)
  have h3 := sq (4*c-1)
  have h4 := sq (4*d-1)
  have h7 := sq e
  have h8 := sq f
  have h9 := sq g
  have h10 := sq h
  have h11 := sq i
  have h12 := sq j
  grind

-- The detour changes only the closing link. Apply this to the two holonomies.
theorem detour (a b c d p q r s : R) (hu : a^2+b^2+c^2+d^2=1)
    (hv : p^2+q^2+r^2+s^2=1) :
    (a-p)^2 ≤ 2*(1-(a*p+b*q+c*r+d*s)) := by
  have := sq (b-q)
  have := sq (c-r)
  have := sq (d-s)
  grind

-- Ratio of the energy of h under the two-update mixture to its variance.
theorem slow (v cost eps rate : R) (hv : 1 ≤ 4*v) (hr : 0 ≤ rate)
    (hc : cost ≤ eps) (h : 2*rate*v ≤ cost) : rate ≤ 2*eps := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hv hr
  grind

-- Purity P, short variance v, doubled correlation c, weight w.
-- A single-mode Bessel bound plus the budget on 1-P blocks a large c.
theorem reject (P v c w : R) (hv : 0 ≤ v) (hc : 0 ≤ c)
    (bessel : P*c ≤ (1-P)*v) (hw : 0 ≤ w)
    (budget : 100*w*(1-P) ≤ 1) : (100*w-1)*c ≤ v := by
  have t1 : c ≤ (1-P)*(v+c) := by grind
  have t2 : 0 ≤ v+c := by grind
  have := OrderedRing.mul_le_mul_of_nonneg_left t1 hw
  have := OrderedRing.mul_le_mul_of_nonneg_right budget t2
  grind

-- From sqrt(P*c) ≤ x+y with x² ≤ local cost times local h variation,
-- y² ≤ residual times the remaining h variance.
theorem split (P c x y L Remainder ell v : R)
    (bound : P*c ≤ (x+y)^2) (hx : x^2 ≤ L*ell)
    (hy : y^2 ≤ Remainder*(v-ell)) :
    P*c ≤ 2*L*ell+2*Remainder*(v-ell) := by
  have := sq (x-y)
  grind

#print axioms reflection
#print axioms detour
#print axioms slow
#print axioms reject
#print axioms split
end Winding
