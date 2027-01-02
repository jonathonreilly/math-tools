import Std
open Lean.Grind Std

namespace Pair
variable {R : Type} [CommRing R]

structure Vec (R : Type) where
  x : R
  y : R
  z : R

def dot (u v : Vec R) : R := u.x*v.x + u.y*v.y + u.z*v.z
def cross (u v : Vec R) : Vec R :=
  ⟨u.y*v.z - u.z*v.y, u.z*v.x - u.x*v.z, u.x*v.y - u.y*v.x⟩

def p (u v w z : Vec R) : R := dot u v * dot w z

theorem lagrange (u v w z : Vec R) :
    dot (cross u v) (cross w z) = p u w v z - p u z v w := by
  unfold p cross dot
  dsimp
  grind

theorem gram (a b c : R) :
    let x := 9*a+3*b+3*c
    let y := 3*a+9*b+3*c
    let z := 3*a+3*b+9*c
    30*a = 5*x-(x+y+z) ∧ 30*b = 5*y-(x+y+z) ∧ 30*c = 5*z-(x+y+z) := by
  dsimp
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def ball (u : Vec R) : Prop := dot u u ≤ 1
def bd (m x : R) : Prop := -m ≤ x ∧ x ≤ m

theorem product (u v : Vec R) (hu : ball u) (hv : ball v) :
    (dot u v)^2 + dot (cross u v) (cross u v) ≤ 1 := by
  have h0 : 0 ≤ dot u u := by
    have hx := OrderedRing.sq_nonneg (a := u.x)
    have hy := OrderedRing.sq_nonneg (a := u.y)
    have hz := OrderedRing.sq_nonneg (a := u.z)
    unfold dot
    grind
  unfold ball at hu hv
  have h := OrderedRing.mul_nonneg h0 (show 0 ≤ 1 - dot v v by grind)
  rw [lagrange]
  have he : dot v u = dot u v := by unfold dot; grind
  unfold p
  rw [he]
  grind

theorem dotBound (s t : R) (u v : Vec R)
    (hs : s^2 + dot u u ≤ 1) (ht : t^2 + dot v v ≤ 1) :
    bd 1 (s*t + dot u v) := by
  have bound (a b : R) : 2*(a*b) ≤ a^2 + b^2 ∧ -(a^2+b^2) ≤ 2*(a*b) := by
    have hi := OrderedRing.sq_nonneg (a := a-b)
    have lo := OrderedRing.sq_nonneg (a := a+b)
    grind
  have hs' := bound s t
  have hx := bound u.x v.x
  have hy := bound u.y v.y
  have hz := bound u.z v.z
  unfold bd
  unfold dot at *
  grind

theorem stripe (u v w z : Vec R) (hu : ball u) (hv : ball v)
    (hw : ball w) (hz : ball z) :
    bd 1 (p u v w z + p u w v z - p u z v w) := by
  have h := dotBound _ _ _ _ (product u v hu hv) (product w z hw hz)
  rw [lagrange] at h
  unfold p bd at *
  grind

theorem chooseEnd (a t : R) (h : bd 1 t) :
    ∃ s : R, (s = -1 ∨ s = 1) ∧ a*t ≤ a*s := by
  unfold bd at h
  by_cases ha : 0 ≤ a
  · have e := OrderedRing.mul_nonneg ha (show 0 ≤ 1 - t by grind)
    exact ⟨1, Or.inr rfl, by grind⟩
  · have e := OrderedRing.mul_nonneg (show 0 ≤ -a by grind) (show 0 ≤ t + 1 by grind)
    exact ⟨-1, Or.inl rfl, by grind⟩

theorem ceiling (a b c m x y z : R)
    (ha : bd m a) (hb : bd m b) (hc : bd m c) (hs : bd m (a+b+c))
    (hx : bd 1 (x+y-z)) (hy : bd 1 (x+z-y)) (hz : bd 1 (y+z-x)) :
    a*x + b*y + c*z ≤ m := by
  obtain ⟨i, hi, ei⟩ := chooseEnd (a+b) _ hx
  obtain ⟨j, hj, ej⟩ := chooseEnd (a+c) _ hy
  obtain ⟨k, hk, ek⟩ := chooseEnd (b+c) _ hz
  have h : (a+b)*i + (a+c)*j + (b+c)*k ≤ 2*m := by
    unfold bd at ha hb hc hs
    rcases hi with rfl | rfl <;> rcases hj with rfl | rfl <;> rcases hk with rfl | rfl <;> grind
  grind

theorem four (a b c m : R) (u v w z : Vec R)
    (ha : bd m a) (hb : bd m b) (hc : bd m c) (hs : bd m (a+b+c))
    (hu : ball u) (hv : ball v) (hw : ball w) (hz : ball z) :
    bd m (a*p u v w z + b*p u w v z + c*p u z v w) := by
  have h1 := stripe u v w z hu hv hw hz
  have h2 : bd 1 (p u v w z + p u z v w - p u w v z) := by
    have h := stripe u v z w hu hv hz hw
    have he : dot z w = dot w z := by unfold dot; grind
    unfold p at h ⊢
    rw [he] at h
    exact h
  have h3 : bd 1 (p u w v z + p u z v w - p u v w z) := by
    have h := stripe u w z v hu hw hz hv
    have he : dot z v = dot v z := by unfold dot; grind
    have hf : dot w v = dot v w := by unfold dot; grind
    unfold p at h ⊢
    rw [he,hf] at h
    exact h
  have upper := ceiling a b c m _ _ _ ha hb hc hs h1 h2 h3
  have lower := ceiling (-a) (-b) (-c) m _ _ _
    (by unfold bd at *; grind) (by unfold bd at *; grind)
    (by unfold bd at *; grind) (by unfold bd at *; grind) h1 h2 h3
  unfold bd
  grind

def e : Vec R := ⟨1,0,0⟩
def f : Vec R := ⟨0,1,0⟩

theorem sharp (a b c : R) :
    let score := fun u v w z => a*p u v w z + b*p u w v z + c*p u z v w
    ball (e : Vec R) ∧ ball (f : Vec R) ∧
    score e e f f = a ∧ score e f e f = b ∧ score e f f e = c ∧
    score e e e e = a+b+c := by
  dsimp
  unfold ball p e f dot
  dsimp
  grind

#print axioms gram
#print axioms four
#print axioms sharp
end Pair
