import Std

/- Integer polynomials in the quaternion argument. Real expectations are by hand. -/
namespace Relative
structure Q where
  t : Int
  x : Int
  y : Int
  z : Int

def neg (a : Q) : Q := ⟨-a.t, -a.x, -a.y, -a.z⟩
def dot (a b : Q) : Int := a.t*b.t+a.x*b.x+a.y*b.y+a.z*b.z
def prod (a b : Q) : Q :=
  ⟨a.t*b.t-a.x*b.x-a.y*b.y-a.z*b.z,
   a.t*b.x+a.x*b.t+a.y*b.z-a.z*b.y,
   a.t*b.y-a.x*b.z+a.y*b.t+a.z*b.x,
   a.t*b.z+a.x*b.y-a.y*b.x+a.z*b.t⟩

theorem common (p q a : Q) :
    dot (prod p a) (prod q a) = dot p q * dot a a := by
  simp only [dot, prod]
  grind

def lazySum (p q a : Q) : Int :=
  2*dot p q + dot (prod p a) q + dot (prod p (neg a)) q

theorem one (p q a : Q) : lazySum p q a = 2*dot p q := by
  simp only [lazySum, dot, prod, neg]
  grind

/-- Independent lazy sign pairs have total weight 16. -/
def both (p q a b : Q) : Int :=
  2*lazySum p q a + lazySum p (prod q b) a + lazySum p (prod q (neg b)) a

theorem independent (p q a b : Q) : both p q a b = 4*dot p q := by
  simp only [both, one, dot, prod, neg]
  grind

theorem mixture (n k : Int) (p q a b : Q) :
    16*(n-k)*dot p q + k*both p q a b = 4*(4*n-3*k)*dot p q := by
  rw [independent]
  grind

theorem loss (d x : Int) :
    (d^2-x^2)^2 ≤ 2*(d^2+x^2)*(d-x)^2 := by
  have h : 0 ≤ ((d-x)^2)*((d-x)^2) := by
    cases Int.le_total 0 ((d-x)^2) with
    | inl hs => exact Int.mul_nonneg hs hs
    | inr hs => exact Int.mul_nonneg_of_nonpos_of_nonpos hs hs
  have he : 2*(d^2+x^2)*(d-x)^2 = (d^2-x^2)^2+((d-x)^2)*((d-x)^2) := by grind
  omega

end Relative

#print axioms Relative.common
#print axioms Relative.independent
#print axioms Relative.mixture
#print axioms Relative.loss
