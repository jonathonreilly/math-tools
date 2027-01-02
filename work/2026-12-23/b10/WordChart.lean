import Init

/- Homogeneous integer identities for the ordered SU(2) chart.
   Trigonometric substitution and the analytic trace estimate are by hand. -/
namespace WordChart

structure Q where
  a : Int
  x : Int
  y : Int
  z : Int

def mul (u v : Q) : Q :=
  ⟨u.a*v.a - u.x*v.x - u.y*v.y - u.z*v.z,
   u.a*v.x + u.x*v.a + u.y*v.z - u.z*v.y,
   u.a*v.y + u.y*v.a + u.z*v.x - u.x*v.z,
   u.a*v.z + u.z*v.a + u.x*v.y - u.y*v.x⟩

def comm (c s d t : Int) :=
  mul (mul (mul ⟨c,s,0,0⟩ ⟨d,0,t,0⟩) ⟨c,-s,0,0⟩) ⟨d,0,-t,0⟩

theorem components (c s d t : Int) :
    comm c s d t =
    ⟨(c^2+s^2)*(d^2+t^2)-2*s^2*t^2, 2*s*c*t^2, -2*s^2*t*d, 2*s*c*t*d⟩ := by
  simp only [comm, mul, Q.mk.injEq]
  grind

theorem rotate (c s a x y z : Int) :
    mul (mul ⟨c,s,0,0⟩ ⟨a,x,y,z⟩) ⟨c,-s,0,0⟩ =
    ⟨(c^2+s^2)*a, (c^2+s^2)*x, (c^2-s^2)*y-2*c*s*z,
      2*c*s*y+(c^2-s^2)*z⟩ := by
  simp only [mul, Q.mk.injEq]
  grind

theorem jacobian (c s d t : Int) :
    2 * ((-4*s*c*t^2)*(4*s*c*t*d) - (-4*s^2*t*d)*(2*(c^2-s^2)*t^2)) =
    -16*s^2*t^3*d*(c^2+s^2) := by
  grind

theorem packingConstant (n v : Int) :
    (4*n)^2 * 2 * v = 32*n^2*v := by
  grind

#print axioms components
#print axioms rotate
#print axioms jacobian
#print axioms packingConstant
end WordChart
