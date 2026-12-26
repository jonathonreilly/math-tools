import Init
open Lean.Grind
namespace Engel
variable {R : Type} [CommRing R]

-- Lemma 3.3(c), the first and second coordinates after applying the inverse.
theorem plane (u v w z h k a b t : R) :
    let H := h + t * (u*b - v*a)
    let K := k + t * (w*b - z*a)
    (H * (w + t*K*a) - K * (u + t*H*a) = h*w - k*u + t*(u*z-v*w)*a) ∧
    (H * (z + t*K*b) - K * (v + t*H*b) = h*z - k*v + t*(u*z-v*w)*b) := by
  dsimp
  constructor <;> grind

-- The two coordinates of the induced quadratic response in Lemma 3.3(b).
theorem response (u v w z h k a b : R) :
    let d := a * (h*z-k*v) - b * (h*w-k*u)
    ((u*b-v*a)*(k*a) - (w*b-z*a)*(h*a) = d*a) ∧
    ((u*b-v*a)*(k*b) - (w*b-z*a)*(h*b) = d*b) := by
  dsimp
  constructor <;> grind

def pencil (s t : R) (x : R × R × R) :=
  (s*x.2.1, s*x.2.2 - t*x.1, t*x.2.1)

theorem cube (s t a b c : R) :
    pencil s t (pencil s t (pencil s t (a,b,c))) = (0,0,0) := by
  simp only [pencil, Prod.mk.injEq]
  grind

-- Eq. (6.1) with the two independent projective scalings retained.
def step (a b c u v w z : R) :=
  let d := b*v - c*u
  let g := -a*z - b*w
  (u, v+w, z, b*d, c*d, -a*g, b*g)

theorem scales (a b c u v w z x y : R) :
    let p := step a b c u v w z
    let l := x*x*y
    step (x*a) (x*b) (x*c) (y*u) (y*v) (y*w) (y*z) =
    (y*p.1, y*p.2.1, y*p.2.2.1, l*p.2.2.2.1, l*p.2.2.2.2.1,
     l*p.2.2.2.2.2.1, l*p.2.2.2.2.2.2) := by
  simp only [step, Prod.mk.injEq]
  grind

-- Four normalized transitions. The last ratio is 1/s² when s is invertible.
theorem cycleRows (r s : R) :
    step (-r) 1 r 0 1 s 0 = (0,1+s,0,1,r,-r*s,-s) ∧
    step 0 1 0 1 r (-r*s) (-s) = (1,r*(1-s),-s,r,0,0,r*s) ∧
    step 1 (r*(1-s)) (-s) 1 0 0 s =
      (1,0,s,s*r*(1-s),-s*s,s,-s*r*(1-s)) ∧
    step 1 0 s (r*(1-s)) (-s) 1 (-r*(1-s)) =
      ((1-s)*r,1-s,-(1-s)*r,0,-r*s*s*(1-s),-r*(1-s),0) := by
  simp only [step, Prod.mk.injEq]
  repeat' apply And.intro
  all_goals grind

#print axioms plane
#print axioms response
#print axioms cube
#print axioms scales
#print axioms cycleRows
end Engel
