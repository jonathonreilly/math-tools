import Std

/- Adjoining two incident edges to the same plaquette.
Coordinates of P are (w,x,y,z).  A left multiplication by an imaginary
quaternion is followed by a negative right multiplication. -/
namespace WilsonCheck
variable {R : Type} [Lean.Grind.CommRing R]

structure Q (R : Type) where
  w : R
  x : R
  y : R
  z : R

def left (a b c : R) (p : Q R) : Q R :=
  ⟨-(a*p.x+b*p.y+c*p.z),
   p.w*a + b*p.z - c*p.y,
   p.w*b + c*p.x - a*p.z,
   p.w*c + a*p.y - b*p.x⟩

def negRight (p : Q R) (a b c : R) : Q R :=
  ⟨p.x*a+p.y*b+p.z*c,
   -p.w*a - p.y*c + p.z*b,
   -p.w*b - p.z*a + p.x*c,
   -p.w*c - p.x*b + p.y*a⟩

def add (p q : Q R) : Q R :=
  ⟨p.w+q.w,p.x+q.x,p.y+q.y,p.z+q.z⟩

def mixed (p : Q R) (a b c : R) : Q R :=
  add (add (negRight (left 1 0 0 p) 0 c (-b))
           (negRight (left 0 1 0 p) (-c) 0 a))
           (negRight (left 0 0 1 p) b (-a) 0)

theorem contraction (p : Q R) (a b c : R) :
    mixed p a b c =
    ⟨-2*(a*p.x+b*p.y+c*p.z), -2*p.w*a, -2*p.w*b, -2*p.w*c⟩ := by
  simp only [mixed, add, left, negRight, Q.mk.injEq]
  grind

theorem unitResponse (p : Q R) (a b c : R) (h : a*a+b*b+c*c=1) :
    a*(mixed p a b c).x+b*(mixed p a b c).y+c*(mixed p a b c).z = -2*p.w := by
  rw [contraction]
  grind

#print axioms contraction
#print axioms unitResponse
end WilsonCheck
