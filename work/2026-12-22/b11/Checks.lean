import Std

/- Algebraic checks for the reading notes. No external dependencies. -/
namespace Reading

-- Integer masses after clearing denominators by a common multiple.
theorem trim_survives (total a t start left cut leftLoss rightLoss : Int)
    (ht : 0 < t) (heq : 4*t = total - 2*a)
    (hs : total - t ≤ start)
    (hl : a + t ≤ left) (hu : left < a + 2*t)
    (hc : 2*cut ≤ t) (hx : leftLoss ≤ cut) (hy : rightLoss ≤ cut) :
    a ≤ left - leftLoss ∧ a ≤ start - left - rightLoss := by
  omega

-- Coordinates are chosen on the two bisectors of the unoriented axes.
theorem bisector (p q x y z : Rat) (hu : p*p + q*q = 1) :
    ((q*x-p*y)^2+z^2) + ((q*x+p*y)^2+z^2) -
      2*q^2*(x^2+y^2+z^2) =
      2*(p^2-q^2)*y^2 + 2*p^2*z^2 := by
  grind

#print axioms trim_survives
#print axioms bisector
end Reading
