import Std
open Lean.Grind Std
namespace Seam

variable {R : Type} [CommRing R]

-- Each column is a scalar component of the four even or odd corner spins.
structure Side (R : Type) where
  a : R
  b : R
  c : R
  d : R

def norm2 (x : Side R) : R := x.a^2 + x.b^2 + x.c^2 + x.d^2

-- Even corners 000,110,101,011. Odd corners 100,010,001,111.
def twist (y : Side R) : Side R :=
  ⟨y.a+y.b+y.c, -y.a+y.b+y.d, -y.a+y.c-y.d, -y.b+y.c+y.d⟩

def dot (x y : Side R) : R := x.a*y.a + x.b*y.b + x.c*y.c + x.d*y.d

theorem orthogonal (y : Side R) : norm2 (twist y) = 3 * norm2 y := by
  unfold norm2 twist
  dsimp
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem twice (r a b : R) (hs : r^2 = 3) :
    2*r*(a*b) ≤ 3*a^2 + b^2 := by
  have h := OrderedRing.sq_nonneg (a := r*a-b)
  have hid : (r*a-b)^2 = r^2*a^2 + b^2 - 2*r*(a*b) := by grind
  rw [hid, hs] at h
  grind

theorem component (r : R) (hs : r^2 = 3) (x y : Side R) :
    2*r*dot x (twist y) ≤ 3*norm2 x + 3*norm2 y := by
  rw [← orthogonal y]
  generalize twist y = z
  have ha := twice r x.a z.a hs
  have hb := twice r x.b z.b hs
  have hc := twice r x.c z.c hs
  have hd := twice r x.d z.d hs
  unfold norm2 dot
  grind


-- One side has four scalar components, each measured at all four sites.
abbrev Spins (R : Type) := Side (Side R)

def energy (x : Spins R) : R :=
  norm2 x.a + norm2 x.b + norm2 x.c + norm2 x.d

def score (x y : Spins R) : R :=
  dot x.a (twist y.a) + dot x.b (twist y.b) +
  dot x.c (twist y.c) + dot x.d (twist y.d)

def units (x : Spins R) : Prop :=
  norm2 (Side.mk x.a.a x.b.a x.c.a x.d.a) = 1 ∧
  norm2 (Side.mk x.a.b x.b.b x.c.b x.d.b) = 1 ∧
  norm2 (Side.mk x.a.c x.b.c x.c.c x.d.c) = 1 ∧
  norm2 (Side.mk x.a.d x.b.d x.c.d x.d.d) = 1

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem unitEnergy (x : Spins R) (h : units x) : energy x = 4 := by
  unfold energy norm2
  unfold units norm2 at h
  dsimp at h
  grind

theorem cube (r : R) (hr : 0 < r) (hs : r^2 = 3)
    (x y : Spins R) (hx : units x) (hy : units y) :
    score x y ≤ 4*r := by
  have ax := component r hs x.a y.a
  have bx := component r hs x.b y.b
  have cx := component r hs x.c y.c
  have dx := component r hs x.d y.d
  have he := unitEnergy x hx
  have ho := unitEnergy y hy
  unfold energy at he ho
  have hi : 2*r*score x y ≤ 24 := by
    unfold score
    grind
  have hu : 2*r*(4*r) = 24 := by grind
  have hp : 0 < 2*r := by grind
  apply Classical.byContradiction
  intro h
  have hlt : 4*r < score x y := by grind
  have hgt := OrderedRing.mul_lt_mul_of_pos_left hlt hp
  grind

def evenBasis : Spins R :=
  ⟨⟨1,0,0,0⟩,⟨0,1,0,0⟩,⟨0,0,1,0⟩,⟨0,0,0,1⟩⟩
def oddBasis (u : R) : Spins R :=
  ⟨⟨u,u,u,0⟩,⟨-u,u,0,u⟩,⟨-u,0,u,-u⟩,⟨0,-u,u,u⟩⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem sharp (u : R) (h : 3*u^2 = 1) :
    units (evenBasis : Spins R) ∧ units (oddBasis u) ∧
    (3*u)^2 = 3 ∧ score evenBasis (oddBasis u) = 4*(3*u) := by
  unfold units score norm2 dot twist evenBasis oddBasis
  dsimp
  grind

#print axioms orthogonal
#print axioms cube
#print axioms sharp
end Seam
