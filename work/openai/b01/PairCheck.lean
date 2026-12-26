import Init

namespace PairCheck

structure V (R : Type) where
  x : R
  y : R
  z : R

variable {R : Type} [Lean.Grind.CommRing R]

def dot (a b : V R) := a.x*b.x + a.y*b.y + a.z*b.z
def cross (a b : V R) : V R :=
  ⟨a.y*b.z-a.z*b.y, a.z*b.x-a.x*b.z, a.x*b.y-a.y*b.x⟩
def scale (t : R) (a : V R) : V R := ⟨t*a.x, t*a.y, t*a.z⟩
def flip (n v : V R) : V R :=
  ⟨v.x - 2*dot n v*n.x, v.y - 2*dot n v*n.y, v.z - 2*dot n v*n.z⟩

theorem twoNormals (a b c : V R) :
    cross (cross a b) (cross c b) = scale (-(dot (cross a b) c)) b := by
  simp only [cross, dot, scale, V.mk.injEq]
  grind

theorem oneFlip (n d e : V R) :
    dot (flip n d) e - dot d e = -(2 * dot n d * dot n e) := by
  simp only [dot, flip]
  grind

theorem bothFlips (n m d e : V R) :
    dot (flip n d) (flip m e) - dot d e =
      -(2 * dot n d * dot n e) - 2 * dot m e * dot m d +
        4 * dot n m * dot n d * dot m e := by
  simp only [flip, dot]
  grind

theorem pressureSum (a b c d e : R) :
    8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) = 16*a-e := by
  grind

#print axioms twoNormals
#print axioms oneFlip
#print axioms bothFlips
#print axioms pressureSum
end PairCheck
