import Init
-- Algebraic identities only. i = omitted corner, a,b = remaining
-- first row and column, q = surviving block, m = row/column mass.
open Lean.Grind
theorem subblock {R : Type} [CommRing R] (m i a b q : R)
    (total : i + a + b + q = 4*m) (row : i + a = m) (col : i + b = m) :
    q = 2*m + i := by grind

theorem fourCorners {R : Type} [CommRing R] (a b c d : R) :
    4*(a*a+b*b+c*c+d*d) - (a-b-c+d)*(a-b-c+d) =
    (a+b)*(a+b)+(a+c)*(a+c)+(a-d)*(a-d)+
    (b-c)*(b-c)+(b+d)*(b+d)+(c+d)*(c+d) := by
  grind
#print axioms subblock
#print axioms fourCorners
