import Std

/- The algebra after reducing the Haar second moments to signed coordinate axes.
   Coordinates are arbitrary real-like scalars in a commutative ring.
   Pairs in phaseCube represent a + b * sqrt(-3). -/
namespace Square
open Lean.Grind
variable {R : Type} [CommRing R]
structure Q (R : Type) where
  a : R
  b : R
  c : R
  d : R

def barLeft (x y : Q R) : Q R :=
  ⟨x.a*y.a+x.b*y.b+x.c*y.c+x.d*y.d,
   x.a*y.b-x.b*y.a-x.c*y.d+x.d*y.c,
   x.a*y.c+x.b*y.d-x.c*y.a-x.d*y.b,
   x.a*y.d-x.b*y.c+x.c*y.b-x.d*y.a⟩

def axes (f : Q R → R) : R :=
  f ⟨1,0,0,0⟩ + f ⟨-1,0,0,0⟩ +
  f ⟨0,1,0,0⟩ + f ⟨0,-1,0,0⟩ +
  f ⟨0,0,1,0⟩ + f ⟨0,0,-1,0⟩ +
  f ⟨0,0,0,1⟩ + f ⟨0,0,0,-1⟩

theorem contraction (v : Q R) :
    axes (fun c => c.a * (barLeft c v).a) = 2*v.a := by
  simp [axes, barLeft]
  grind

theorem threeLinks (a p : Q R) :
    axes (fun b => b.a * axes (fun c =>
      c.a * (barLeft c (barLeft b (barLeft a p))).a)) =
        4 * (a.a*p.a + a.b*p.b + a.c*p.c + a.d*p.d) := by
  simp only [contraction]
  simp [axes, barLeft]
  grind

def prod (x y : Int × Int) : Int × Int :=
  (x.1*y.1-3*x.2*y.2,x.1*y.2+x.2*y.1)

theorem phaseCube : prod (prod (1,1) (1,1)) (1,1) = (-8,0) := by decide

/- A forest term cannot use all three links below degree three.
   At degree three, only the square-free term uses them all. -/
theorem firstTerm (i j k : Nat) (hi : 0 < i) (hj : 0 < j) (hk : 0 < k)
    (d : i+j+k ≤ 3) : i = 1 ∧ j = 1 ∧ k = 1 := by omega

#print axioms contraction
#print axioms threeLinks
#print axioms phaseCube
#print axioms firstTerm
end Square
