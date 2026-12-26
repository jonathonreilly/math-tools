import Init

/- Local algebra for the retained-set diagnostic in coverage.md. -/
open Std Lean.Grind
namespace Holonomy
structure Vec (R : Type) where
  x : R
  y : R
  z : R

variable {R : Type} [CommRing R]

def dot (a b : Vec R) := a.x*b.x + a.y*b.y + a.z*b.z
def sq (a : Vec R) := dot a a
def cross (a b : Vec R) : Vec R :=
  ⟨a.y*b.z-a.z*b.y, a.z*b.x-a.x*b.z, a.x*b.y-a.y*b.x⟩
def mix (a : R) (u : Vec R) (b : R) (v : Vec R) : Vec R :=
  ⟨a*u.x+b*v.x, a*u.y+b*v.y, a*u.z+b*v.z⟩
def plus (a b : Vec R) : Vec R := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def minus (a b : Vec R) : Vec R := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩

structure Quat (R : Type) where
  re : R
  im : Vec R

def prod (a b : Quat R) : Quat R :=
  ⟨a.re*b.re-dot a.im b.im,
   plus (mix a.re b.im b.re a.im) (cross a.im b.im)⟩
def distSq (a b : Quat R) := (a.re-b.re)^2 + sq (minus a.im b.im)
def normSq (a : Quat R) := a.re^2 + sq a.im

theorem difference (a b : Quat R) :
    distSq (prod a b) (prod b a) = 4*sq (cross a.im b.im) := by
  simp only [distSq, prod, sq, dot, minus, plus, mix, cross]
  grind

theorem normProd (a b : Quat R) :
    normSq (prod a b) = normSq a * normSq b := by
  simp only [normSq, prod, sq, dot, plus, mix, cross]
  grind

-- For unit products, half the squared distance is the commutator deficit.
variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem deficit (a b : Quat R) (ha : normSq a = 1) (hb : normSq b = 1) :
    1 - ((prod a b).re*(prod b a).re + dot (prod a b).im (prod b a).im)
      = 2*sq (cross a.im b.im) := by
  have h (u v : Quat R) :
      distSq u v = normSq u + normSq v - 2*(u.re*v.re+dot u.im v.im) := by
    simp only [distSq, normSq, sq, minus, dot]
    grind
  have hh := h (prod a b) (prod b a)
  rw [difference, normProd, normProd, ha, hb] at hh
  grind

def rowCost (a b v : Vec R) (x y : R) := sq (mix x (cross a v) y (cross b v))

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem identity (a b v : Vec R) :
    (sq a + sq b)*(sq (cross a v)+sq (cross b v)) - sq (cross a b)*sq v =
      rowCost a b v a.x b.x + rowCost a b v a.y b.y + rowCost a b v a.z b.z +
      (dot a (cross b v))^2 := by
  simp only [rowCost, sq, dot, cross, mix]
  grind

theorem nonneg (v : Vec R) : 0 ≤ sq v := by
  have hx := OrderedRing.sq_nonneg (a := v.x)
  have hy := OrderedRing.sq_nonneg (a := v.y)
  have hz := OrderedRing.sq_nonneg (a := v.z)
  unfold sq dot
  grind

theorem coercive (a b v : Vec R) (ha : sq a ≤ 1) (hb : sq b ≤ 1) :
    (2*sq (cross a b))*sq v ≤ 4*sq (cross a v) + 4*sq (cross b v) := by
  have h := identity a b v
  have hrow (x y : R) : 0 ≤ rowCost a b v x y := nonneg _
  have hx := hrow a.x b.x
  have hy := hrow a.y b.y
  have hz := hrow a.z b.z
  have ht := OrderedRing.sq_nonneg (a := dot a (cross b v))
  have hp : 0 ≤ sq (cross a v) + sq (cross b v) := by
    have := nonneg (cross a v)
    have := nonneg (cross b v)
    grind
  have hs := OrderedRing.mul_le_mul_of_nonneg_right (show sq a + sq b ≤ 2 by grind) hp
  grind

#print axioms difference
#print axioms normProd
#print axioms deficit
#print axioms identity
#print axioms nonneg
#print axioms coercive
end Holonomy
