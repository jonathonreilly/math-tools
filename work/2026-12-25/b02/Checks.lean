import Std

/- Exact algebra for the Wilson-line note. No measure-theoretic or
   spectral assertion is assumed by the kernel to be an algebraic identity. -/
namespace LocalChecks
section Pins
variable {G : Type} (mul : G → G → G) (inv : G → G)
local infixl:70 " ⋆ " => mul

theorem untangle
    (assoc : ∀ a b c, a ⋆ b ⋆ c = a ⋆ (b ⋆ c))
    (right : ∀ a b, a ⋆ b ⋆ inv b = a)
    (left : ∀ a b, inv a ⋆ (a ⋆ b) = b)
    (x u v y p q : G) (hp : x ⋆ v = p) (hq : u ⋆ y = q) :
    x ⋆ u ⋆ v ⋆ y = p ⋆ inv v ⋆ (u ⋆ v) ⋆ (inv u ⋆ q) := by
  rw [← hp, ← hq, right, left, assoc x u v]

theorem collapse
    (assoc : ∀ a b c, a ⋆ b ⋆ c = a ⋆ (b ⋆ c))
    (x u v y p q : G) (hp : x ⋆ v = p) (hq : u ⋆ y = q)
    (comm : u ⋆ v = v ⋆ u) : x ⋆ u ⋆ v ⋆ y = p ⋆ q := by
  rw [assoc x u v, comm, ← assoc x v u, hp, assoc, hq]
end Pins

structure H where
  w : Int
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

def prod (a b : H) : H :=
  ⟨a.w*b.w - a.x*b.x - a.y*b.y - a.z*b.z,
   a.w*b.x + a.x*b.w + a.y*b.z - a.z*b.y,
   a.w*b.y - a.x*b.z + a.y*b.w + a.z*b.x,
   a.w*b.z + a.x*b.y - a.y*b.x + a.z*b.w⟩
def star (a : H) : H := ⟨a.w, -a.x, -a.y, -a.z⟩
def e (i : Fin 4) : H :=
  match i.val with
  | 0 => ⟨1,0,0,0⟩
  | 1 => ⟨0,1,0,0⟩
  | 2 => ⟨0,0,1,0⟩
  | _ => ⟨0,0,0,1⟩
def sign (i j : Fin 4) : Int := if i = 0 ∨ j = 0 ∨ i = j then 1 else -1

theorem quaternionSigns : ∀ i j : Fin 4,
    prod (prod (star (e i)) (prod (e j) (e i))) (star (e j))
      = ⟨sign i j,0,0,0⟩ := by decide

theorem rowOrthogonality : ∀ i j : Fin 4,
    sign i 0 * sign j 0 + sign i 1 * sign j 1 +
    sign i 2 * sign j 2 + sign i 3 * sign j 3 =
    if i = j then 4 else 0 := by decide

theorem spatial (x y z : Rat) (hs : x+y+z=0) :
    x-y-z=2*x ∧ y-x-z=2*y ∧ z-x-y=2*z := by grind

theorem traceFormula (a b c d : Rat) (hp : a+3*b=1) (hq : c+3*d=1) :
    a*c+3*a*d+3*b*c+b*d=1-8*b*d := by
  have h : (a+3*b)*(c+3*d)=1 := by rw [hp,hq,Rat.one_mul]
  grind

theorem traceBound (t : Rat) (h : 0 ≤ t) (h' : 16*t ≤ 1) :
    4*t ≤ 1-8*t ∧ 1-8*t ≤ (1-4*t)^2 ∧ 0 ≤ 1-4*t := by
  have hn : 0 ≤ t*t := Rat.mul_nonneg h h
  grind

theorem switchingTest (sa sb ca cb : Rat)
    (ha : sa = -1) (hb : sb = 1) (hc : ca = 1) (hd : cb = 1) :
    sb-sa = 2 ∧ cb-ca = 0 := by grind

#print axioms untangle
#print axioms collapse
#print axioms quaternionSigns
#print axioms rowOrthogonality
#print axioms spatial
#print axioms traceFormula
#print axioms traceBound
#print axioms switchingTest
end LocalChecks
