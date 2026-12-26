import Std

-- Put the tested adjoint direction along e3. A and B are squared
-- lengths of the two imaginary quaternion parts. K is the squared
-- length of their cross product. The two (1 - length) terms also
-- have a nonnegative sign for unit quaternions.
theorem holonomy_square (x y z u w t : Rat) :
    let X := x^2 + y^2
    let Y := u^2 + w^2
    let A := X + z^2
    let B := Y + t^2
    let K := (y*t-z*w)^2 + (z*u-x*t)^2 + (x*w-y*u)^2
    2*(X+Y)-K =
      2*(1-B)*X + 2*(1-A)*Y + (y*t+z*w)^2 +
      (z*u+x*t)^2 + 3*X*Y + (x*u+y*w)^2 := by
  dsimp
  grind

-- The scalar part of the commutator equals the Euclidean inner
-- product of the two unit quaternions UV and VU. Their imaginary
-- parts have common piece h and opposite cross terms c.
theorem commutator_distance (s h₁ h₂ h₃ c₁ c₂ c₃ : Rat)
    (hab : s^2+(h₁+c₁)^2+(h₂+c₂)^2+(h₃+c₃)^2 = 1)
    (hba : s^2+(h₁-c₁)^2+(h₂-c₂)^2+(h₃-c₃)^2 = 1) :
    1-(s^2+(h₁+c₁)*(h₁-c₁)+(h₂+c₂)*(h₂-c₂)+(h₃+c₃)*(h₃-c₃))
      = 2*(c₁^2+c₂^2+c₃^2) := by
  grind

#print axioms holonomy_square
#print axioms commutator_distance
