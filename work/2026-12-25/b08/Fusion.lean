import Init
open Lean.Grind

-- D f(n) = (f(n-1) - f(n+1))/n, M is multiplication by x.
-- a,b,c = f(n-2), f(n), f(n+2). Multiply by 2 n (n^2-1).
theorem fusionComm {R : Type} [CommRing R] (n a b c : R) :
    (((n-2)*a+n*b)*(n+1) - (n*b+(n+2)*c)*(n-1)) +
      ((a-b)*(n+1) - (b-c)*(n-1)) =
    ((a-b)+(b-c))*(n*n-1) := by grind

-- p = x + it s, w = i s, w^2 = x^2 - 1.
theorem phaseSplit {R : Type} [CommRing R] (x w t : R) (u : w*w = x*x - 1) :
    1 - (x+w*t)*(x+w*t) = (1-x*x)*(1-t*t) - 2*w*t*(x+w*t) := by
  grind

-- The numerical inequalities used to pay for all rooted walks.
theorem walkCost :
    (120 + 120 + 60 + 20 + 5 + 1 : Nat) * 10 > 27 * 120 ∧
    (17 : Nat)^4 > 8 * 10^4 ∧
    (4 * 400 * 17 * 10^7 : Nat) < 27^8 := by decide

#print axioms fusionComm
#print axioms phaseSplit
#print axioms walkCost
