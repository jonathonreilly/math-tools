import Std

/- Real analytic ingredients are separate. The generic polynomial identity below
   works with p'' = -2 and log density V, where p'=a, V'=b, V''=c.
   s = u', t = u''. The last two lines are 4 times a weighted total derivative. -/
open Lean.Grind Std
namespace ShellBudget
variable {R : Type} [CommRing R]

theorem flux_identity (p a b c s t : R) :
    4 * (p*t + (a+p*b)*s)^2 =
      p^2 * (2*t+b*s)^2 + p*(8+p*(b^2-2*c))*s^2 +
      2 * ((2*a^2 - 4*p + 2*p*a*b + p^2*c + b*(2*p*a+p^2*b))*s^2
             + 2*(2*p*a + p^2*b)*s*t) := by
  grind

theorem legendre_derivative (x y : R) :
    (1 - x*x) - (1 - y*y) = -(x+y)*(x-y) := by
  grind

-- Difference of potentials at the middle of a symmetric two-slope mixture.
theorem mixture_center (k : R) :
    8 + 1*((0 : R)^2 - 2*k^2) = 2*(2-k)*(2+k) := by
  grind

-- Spectral branch sum and a gauge singlet in two vector representations.
theorem relative_motion (a b c d e f : R) :
    (a-d)^2+(b-e)^2+(c-f)^2 =
      a^2+b^2+c^2+(d^2+e^2+f^2)-2*(a*d+b*e+c*f) := by
  grind

theorem trace_difference (u v x y z a b c : R) :
    2*(u*v + x*a+y*b+z*c) - 2*(u*v - x*a-y*b-z*c) =
      4*(x*a+y*b+z*c) := by
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- I is the variance, J the integrated coercive part and A the other square.
-- E is the weighted derivative energy, C the integrated mixed term.
theorem integrated_bound (I J A C E : R)
    (pieces : I = A + J) (square : 0 ≤ A) (parts : C = -I)
    (test : 0 ≤ E + 2*C + J) : I ≤ E := by
  grind

-- Cost is charged as two nonnegative terms and may be below either uncompressed estimate.
theorem shell_bound (info recorded residual upgraded : R)
    (chain : info ≤ recorded + residual)
    (control : residual ≤ upgraded) :
    info ≤ recorded + upgraded := by
  grind

theorem four_cuts (z0 z1 z2 z3 z4 c0 c1 c2 c3 : R)
    (h0 : 2*z0-z1 ≤ 2*c0)
    (h1 : 2*z1-z2 ≤ 2*c1)
    (h2 : 2*z2-z3 ≤ 2*c2)
    (h3 : 2*z3-z4 ≤ 2*c3)
    (budget : 200*(8*c0+4*c1+2*c2+c3) ≤ 1) :
    100*(16*z0-z4) ≤ 1 := by
  grind

theorem equal_budget (c0 c1 c2 c3 : R)
    (h0 : 3000*c0 ≤ 1) (h1 : 3000*c1 ≤ 1)
    (h2 : 3000*c2 ≤ 1) (h3 : 3000*c3 ≤ 1) :
    200*(8*c0+4*c1+2*c2+c3) ≤ 1 := by
  grind

theorem patch_units (m : R) (hm : 192000*m ≤ 1) :
    3000 * (64*m) ≤ 1 := by
  grind

#print axioms flux_identity
#print axioms legendre_derivative
#print axioms mixture_center
#print axioms relative_motion
#print axioms trace_difference
#print axioms integrated_bound
#print axioms shell_bound
#print axioms four_cuts
#print axioms equal_budget
#print axioms patch_units
end ShellBudget
