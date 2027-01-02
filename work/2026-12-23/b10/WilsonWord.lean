import Init

/- Integer polynomial identities. Real normalization and integration are separate. -/
namespace WilsonWord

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

def bar (u : Q) : Q := ⟨u.a, -u.x, -u.y, -u.z⟩
def n (u : Q) : Int := u.a^2 + u.x^2 + u.y^2 + u.z^2
def cross2 (u v : Q) : Int :=
  (u.y*v.z-u.z*v.y)^2 + (u.z*v.x-u.x*v.z)^2 + (u.x*v.y-u.y*v.x)^2

def word (u v : Q) := mul (mul (mul u v) (bar u)) (bar v)

theorem word_defect (u v : Q) :
    n u * n v - (word u v).a = 2 * cross2 u v := by
  simp only [word, mul, bar, n, cross2]
  grind

def iAxis (d t : Int) : Q := ⟨d^2-t^2, 2*d*t, 0, 0⟩
def jAxis (d t : Int) : Q := ⟨d^2-t^2, 0, 2*d*t, 0⟩

theorem axis_norms (d t : Int) :
    n (iAxis d t) = (d^2+t^2)^2 ∧ n (jAxis d t) = (d^2+t^2)^2 := by
  simp only [n, iAxis, jAxis]
  grind

theorem orthogonal (d s e t : Int) :
    (d^2+s^2)^2 * (e^2+t^2)^2 - (word (iAxis d s) (jAxis e t)).a =
    32*d^2*s^2*e^2*t^2 := by
  rw [← (axis_norms d s).1, ← (axis_norms e t).2, word_defect]
  simp only [cross2, iAxis, jAxis]
  grind

theorem parallel_axes (d s e t : Int) :
    (d^2+s^2)^2 * (e^2+t^2)^2 - (word (iAxis d s) (iAxis e t)).a = 0 := by
  rw [← (axis_norms d s).1, ← (axis_norms e t).1, word_defect]
  simp only [cross2, iAxis]
  grind

#print axioms word_defect
#print axioms axis_norms
#print axioms orthogonal
#print axioms parallel_axes
end WilsonWord
