import Std

/- Polynomial certificates in integer arithmetic. The differential operator,
   change of measure, spherical harmonics and integration by parts are hand
   arguments. Coefficient lists start at degree zero. -/
namespace Angular
abbrev Poly := List Int

def plus : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::plus as bs

def times (p : Poly) (c : Int) := p.map (fun x => c*x)

def prod : Poly → Poly → Poly
  | [], _ => []
  | a::as, b => plus (times b a) (0 :: prod as b)

def diffAux : Poly → Int → Poly
  | [], _ => []
  | a::as, n => (a*n)::diffAux as (n+1)
def diff (p : Poly) := diffAux p.tail 1
def pol : Poly := [-2,1,3,2]
def conjL (p : Poly) : Poly :=
  plus (prod [-1,0,1] (diff (diff p)))
    (plus (prod [0,3] (diff p)) (prod [4,-6,-4] p))

-- Weights are 512 times the Haar moments through degree ten.
def m : Poly := [512,0,128,0,64,0,40,0,28,0,21]
def integral (p : Poly) := (List.zipWith (fun x y : Int => x*y) m p).sum
def h := conjL pol
def slope := plus (diff pol) (times pol (-2))
def aa := integral (prod pol pol)
def bb := integral (prod pol h)
def cc := integral (prod h h)
theorem radial :
    h = [-14,7,38,16,-24,-8] ∧ slope = [5,4,0,-4] ∧
    (prod h h).length ≤ m.length ∧
    aa = 1632 ∧ bb = 10048 ∧ cc = 63296 ∧
    integral (prod [1,0,-1] (prod slope slope)) = bb ∧
    108*aa - 43*bb + 4*cc = -2624 ∧ 35*aa - 6*bb = -3168 := by
  decide +kernel

-- The remaining potential times 64 sin^2(theta) after factoring with
-- b = 3/2, a = s/8.  Here u = lambda sin^2(theta).
theorem residual (s u : Int) :
    80 + (16-s^2)*u^2 = 80 + 7*u^2 + (9-s^2)*u^2 := by
  grind
theorem floorSquare (u : Int) :
    (80 + 7*u^2)^2 - 2240*u^2 = (80 - 7*u^2)^2 := by
  grind
theorem determinant (x : Int) :
    (12*x + 179)*(8*x + 13) - 2646*x =
      96*(x-3)*(x-8)+23-2*x := by
  grind
theorem tail (x : Int) :
    96*(x-3)*(x-8)+23-2*x = 96*(x-8)^2 + 478*(x-8)+7 := by
  grind

#print axioms radial
#print axioms residual
#print axioms floorSquare
#print axioms determinant
#print axioms tail
end Angular
