import Std

/- Finite scalar checks for link-band.md and tilt-window.md. Group integration,
   tree gauges, operator inequalities and probability estimates are premises. -/
open Std Lean.Grind
namespace Band
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A d-dimensional slice of n sites with d times (L-1)n new faces,
-- n-1 seam faces, and the recursive count for the slice.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem faces (d n L : R) :
    d*(L-1)*n + (n-1) + (d-1)*(n-1) = d*(L*n-1) := by grind

-- x is beta times the plaquette defect, l is log beta.
-- a,c are the unscaled logarithms at beta and beta/2.
theorem action (x l v a c : R) (hv : 81 ≤ v)
    (lo : -30*v - (3*v+1)*(63+15*l) ≤ 10*a)
    (hi : 10*c ≤ (3*v-3)*(11-15*l))
    (jensen : v*x ≤ 2*(c-a)) :
    v*x ≤ 51*v+12*l := by grind

-- h is the local squared norm, y the integral of |v|^2/s.
-- r = M^2. Add the contributions inside and outside radius 1/M.
theorem nearFar (a b r h y : R)
    (near : a ≤ 2*r*h) (far : b ≤ 2*r*h) (sum : y = a+b) :
    y ≤ 4*r*h := by grind

-- p is the retained mass. Both weighted Cauchy bounds have this form.
theorem weight (p b k : R) (hb : 0 ≤ b) (hk : 0 ≤ k)
    (cs : p^2 ≤ b*(k*p)) : p ≤ k*b := by
  by_cases bad : k*b < p
  · have nn := OrderedRing.mul_nonneg hk hb
    have pp : 0 < p := by grind
    have := OrderedRing.mul_lt_mul_of_pos_left bad pp
    grind
  · grind

-- A finite-band consequence. z is beta times the retained mass.
theorem exclusion (m z beta : R) (hb : 0 < beta)
    (small : 324*m ≤ beta) (bound : z ≤ 252*m) :
    324*z ≤ 252*beta ∧ 160000*z < 159999*beta := by grind

-- Trial concentration gives 4 gamma E_g[s] <= 3, where s is
-- the squared chord divided by two. Wilson has E[1/s] <= 2+12 beta.
theorem reverse (p g b gamma beta : R) (hg : 0 ≤ gamma) (hb : 0 ≤ beta)
    (split : p ≤ 2*b+g) (cs : 4*gamma*g^2 ≤ 3*(2+12*beta)*g) :
    2*gamma*p ≤ 4*gamma*b+3*(1+6*beta) := by
  have h : 2*gamma*g ≤ 3*(1+6*beta) := by
    by_cases bad : 3*(1+6*beta) < 2*gamma*g
    · have gg : 0 < g := by
        by_cases h : g ≤ 0
        · have := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hg h
          grind
        · grind
      have := OrderedRing.mul_lt_mul_of_pos_right bad gg
      grind
    · grind
  have := OrderedRing.mul_le_mul_of_nonneg_left split hg
  grind

-- a^2 bounds trial mass of the exceptional event. d^2 bounds
-- target mass of its complement. u is the bad-environment probability
-- bound and v is a common one-sided sampling error bound.
theorem separate (p a d u v : R) (trial : a^2 ≤ v) (target : d^2 ≤ u+v)
    (split : p ≤ (a+d)^2) : p ≤ 2*u+4*v := by
  have := OrderedRing.sq_nonneg (a := a-d)
  grind

#print axioms faces
#print axioms action
#print axioms nearFar
#print axioms weight
#print axioms exclusion
#print axioms reverse
#print axioms separate
end Band
