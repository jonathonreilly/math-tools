import Std

-- Cleared numerator in family 003, 7/8 paper, endpoint lemma.
-- Independent square using the leading coefficient of the quadratic.
-- This certificate is a polynomial identity, with no analytic inputs.
theorem endpoint_identity (y d : Rat) :
    let A := 51 + 131*y + 94*y^2 + 32*y^3
    let B := 237 + 377*y + 26*y^2
    let j := 185 + 170*y + (-138 + 12*y + 96*y^2)*d
    let p := 7 + 18*y + 8*y^2
    let P := 2*j*(1 + (3 + 8*y)*d) - 78*(5 - 6*d)*d*p
    51*A*P - 147*A =
      (17*(12*A*d - B)^2 + 299187*y + 1405801*y^2 +
       1895828*y^3 + 543388*y^4) := by
  dsimp
  grind

#print axioms endpoint_identity
