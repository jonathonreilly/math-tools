import Std

-- Exact 2-by-2 calculation. The matrix acts on column vectors.
-- With probability 1/2 on each point the integral kernel is twice K.
namespace Trial
structure M where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq
structure V where
  x : Int
  y : Int
  deriving DecidableEq
def K : M := ⟨5,9,9,29⟩
def start : V := ⟨1,0⟩
def ax (m : M) (v : V) : V := ⟨m.a*v.x+m.b*v.y,m.c*v.x+m.d*v.y⟩
def dot (v w : V) := v.x*w.x+v.y*w.y
def warm := ax K start
def mul (m n : M) : M :=
  ⟨m.a*n.a+m.b*n.c,m.a*n.b+m.b*n.d,m.c*n.a+m.d*n.c,m.c*n.b+m.d*n.d⟩
def trace4 (m : M) :=
  let q := mul m m
  let t := mul q q
  t.a+t.d
def c1 (v : V) := dot v (ax K v)
def c2 (v : V) := dot (ax K v) (ax K v)
def c3 (v : V) := dot (ax K v) (ax K (ax K v))
-- c1 times the residual, in counting coordinates.
def scaled (v : V) : M :=
  let a := ax K v
  let c := c1 v
  ⟨c*K.a-a.x*a.x,c*K.b-a.x*a.y,c*K.c-a.y*a.x,c*K.d-a.y*a.y⟩
def left (v : V) := 4096 * trace4 (scaled v) * (c2 v)^4
def right (v : V) := (c1 v*c3 v)^4

theorem spectrum : ax K ⟨1,3⟩ = ⟨32,96⟩ ∧ ax K ⟨3,-1⟩ = ⟨6,-2⟩ ∧
    trace4 K = 32^4+2^4 ∧ 4096*(trace4 K - 32^4) < 32^4 := by decide +kernel
theorem raw : (c1 start,c2 start,c3 start) = (5,106,3284) ∧
    7*c1 start*c3 start > 8*(c2 start)^2 ∧ left start > right start :=
  by decide +kernel
theorem prepared : (c1 warm,c2 warm,c3 warm) = (3284,104872,3355472) ∧
    7*c1 warm*c3 warm ≤ 8*(c2 warm)^2 ∧ left warm < right warm :=
  by decide +kernel

#print axioms spectrum
#print axioms raw
#print axioms prepared
end Trial
