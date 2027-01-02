import Std
set_option autoImplicit false

-- Scalar part of (B C) times conjugate(C B). The common imaginary term
-- is a v + b u, and the two opposite terms are u cross v and v cross u.
theorem commutatorScalar {R : Type} [Lean.Grind.CommRing R]
    (a b x y z l m n : R) :
    (a*b - (x*l + y*m + z*n))^2
    + (a*l + b*x + (y*n-z*m))*(a*l + b*x - (y*n-z*m))
    + (a*m + b*y + (z*l-x*n))*(a*m + b*y - (z*l-x*n))
    + (a*n + b*z + (x*m-y*l))*(a*n + b*z - (x*m-y*l))
    = (a^2+x^2+y^2+z^2)*(b^2+l^2+m^2+n^2)
      - 2*((y*n-z*m)^2+(z*l-x*n)^2+(x*m-y*l)^2) := by
  grind

-- The midpoint and difference of two vectors of squared norm r2.
theorem midpointSquares {R : Type} [Lean.Grind.CommRing R]
    (r2 dot : R) :
    4*r2 - (r2 + 2*dot + r2) = r2 - 2*dot + r2 := by
  grind

-- Jensen estimate for the exponent in beta units, with the moment bound
-- already inserted. c bounds beta times the sum of the expected costs.
theorem clippedCost (k c : Rat) (h : c ≤ 2*12*16*k) :
    c ≤ 384*k := by
  grind

-- On the event D > 1/(512 beta^2), r H'(r) >= 3 beta/2,
-- use u = beta^2 D and v = r H'(r)/beta.
theorem goodRotation (u v : Rat) (hu : 512*u ≥ 1) (hv : 2*v ≥ 3) :
    2048*(v*u/2) ≥ 3 := by
  have h := Rat.mul_le_mul_of_nonneg_right hv (show (0 : Rat) ≤ 512*u by grind)
  have rewriteCost : 2048*(v*u/2) = (2*v)*(512*u) := by grind
  rw [rewriteCost]
  grind

-- Marked small fields use 6 different faces per link.
theorem survivors (n cross small good : Nat) (hc : 2*cross < n)
    (hs : 4*small < n) (ht : n ≤ good + cross + small) :
    n < 4*good := by
  omega

-- A_j is the Hellinger loss summed with prefix weights through time T.
-- q bounds the total omitted tail, both measured on one rectangle.
theorem rectangleBudget (a q loss : Rat) (ha : 3200*a ≤ 1)
    (hq : 50000*q ≤ 1) (hl : loss ≤ 2*(a+q)) :
    1501*loss ≤ 1 := by
  grind

theorem logBudget (d0 d1 d2 d3 : Rat)
    (h0 : 1500*d0 ≤ 1) (h1 : 1500*d1 ≤ 1)
    (h2 : 1500*d2 ≤ 1) (h3 : 1500*d3 ≤ 1) :
    100*(8*d0 + 4*d1 + 2*d2 + d3) ≤ 1 := by
  grind

theorem fourDoublings {R : Type} [Lean.Grind.CommRing R]
    (a b c d e : R) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e)=16*a-e := by
  grind

#print axioms commutatorScalar
#print axioms midpointSquares
#print axioms clippedCost
#print axioms goodRotation
#print axioms survivors
#print axioms rectangleBudget
#print axioms logBudget
#print axioms fourDoublings
