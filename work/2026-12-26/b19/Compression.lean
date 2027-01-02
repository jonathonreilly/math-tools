import Init
-- Integers may have either sign. Clearing any common denominator preserves this
-- homogeneous identity. Put w=1, a=mean, b=root mean square in the application.
theorem residual (w a b : Int) :
    5*(w-b)^2 + 24*(b^2-a^2) - 14*w*(b-a) =
    (w-b-(b-a))^2 + (2*(w-b)-3*(b-a))^2 + 34*a*(b-a) := by
  grind
#print axioms residual
theorem certificates :
    1-(1-(12/7:Rat)*(1/500))^4 < 1/72 ∧
    1-(1-(12/7:Rat)*(9/1000))^4 < 607/10000 ∧
    1-(1-(12/7:Rat)*(1/108))^4 < 62/1000 ∧
    1-(1-(12/7:Rat)*(1/10507))^4 < 1/1501 := by decide +kernel
#print axioms certificates
