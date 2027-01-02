import Std
namespace Six
abbrev V := Int × Int × Int
abbrev Pick := V × V × V

def a : V := (36,1,-3)
def b : V := (36,-1,-3)
def c : V := (36,0,6)
def d : V := (-1,36,-3)
def e : V := (1,36,-3)
def f : V := (0,36,6)
def dot (u v : V) : Int := u.1*v.1 + u.2.1*v.2.1 + u.2.2*v.2.2

def per2 (u v w z : V) : Int := dot u w * dot v z + dot u z * dot v w
def per3 (s t : Pick) : Int :=
  let (u,v,w) := s
  let (x,y,z) := t
  dot u x * per2 v w y z + dot u y * per2 v w x z + dot u z * per2 v w x y

structure Cut where
  pos : Pick
  neg : Pick
  wt : Int

def first : Cut := ⟨(a,b,c),(d,e,f),648⟩
def cuts : List Cut := [first, ⟨(a,b,d),(c,e,f),-216⟩,
    ⟨(a,b,e),(c,d,f),-216⟩, ⟨(a,b,f),(c,d,e),-216⟩,
    ⟨(a,c,d),(b,e,f),-215⟩, ⟨(a,c,e),(b,d,f),-217⟩,
    ⟨(a,c,f),(b,d,e),-216⟩, ⟨(a,d,e),(b,c,f),216⟩,
    ⟨(a,d,f),(b,c,e),215⟩, ⟨(a,e,f),(b,c,d),217⟩]

def same (i j : Cut) := per3 i.pos j.pos * per3 i.neg j.neg
def opp (i j : Cut) := per3 i.pos j.neg * per3 i.neg j.pos
def row (i : Cut) := (cuts.map fun j => same i j + opp i j).sum
def action (i : Cut) := (cuts.map fun j => j.wt * (same i j - opp i j)).sum
def normSq := 2 * (cuts.map fun i => i.wt * i.wt).sum
def energy := 2 * (cuts.map fun i => i.wt * action i).sum

set_option maxRecDepth 4000
set_option maxHeartbeats 1800000

theorem numbers :
    row first = 170632390400000514432 ∧ normSq = 1679624 ∧
    energy - row first * normSq = 14310030965356311552 := by
  decide +kernel

theorem strictExcess : 25000000 * energy > 25000001 * row first * normSq := by
  obtain ⟨h,k,l⟩ := numbers
  rw [h,k] at l ⊢
  omega

#print axioms numbers
#print axioms strictExcess
end Six
