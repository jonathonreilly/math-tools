import Std

/- A slice is summarized by its hidden coordinate x.
   The measure of an observed event is m. Its hidden first two moments
   are 0 and m. The formalization starts at this moment hypothesis. -/
namespace Probe
open Lean.Grind
variable {R : Type} [CommRing R]
def kernel (a x y : R) := 1 + a*x*y

structure Slice (R : Type) [CommRing R] where
  mass : R
  avg : (R → R) → R
  scale : ∀ (c : R) (f : R → R), avg (fun y => c * f y) = c * avg f
  moments : ∀ c d e : R, avg (fun y => c + d*y + e*y*y) = mass*(c+e)

theorem splice (s : Slice R) (a b x z : R) :
    s.avg (fun y => kernel a x y * kernel b y z) =
    s.mass * kernel (a*b) x z := by
  have h : (fun y => kernel a x y * kernel b y z) =
      (fun y => (1:R) + (a*x+b*z)*y + (a*b*x*z)*y*y) := by
    funext y
    unfold kernel
    grind
  rw [h, s.moments]
  unfold kernel
  grind

theorem close (s : Slice R) (a : R) :
    s.avg (fun y => kernel a y y) = s.mass * (1+a) := by
  have h : (fun y => kernel a y y) = (fun y => (1:R) + 0*y + a*y*y) := by
    funext y
    unfold kernel
    grind
  rw [h, s.moments]

def chain (a : R) (tail : List (Slice R)) (x z : R) : R :=
  match tail with
  | [] => kernel a x z
  | t :: ts => t.avg (fun y => chain a ts x y * kernel a y z)

theorem chainEval (a : R) (tail : List (Slice R)) (x z : R) :
    chain a tail x z = (tail.map Slice.mass).prod * kernel (a^(tail.length+1)) x z := by
  induction tail generalizing z with
  | nil =>
    simp only [chain, List.map_nil, List.prod_nil, List.length_nil]
    grind
  | cons t ts ih =>
    let b := a^(ts.length+1)
    let w := (ts.map Slice.mass).prod
    have h : (fun y => chain a ts x y * kernel a y z) =
        (fun y => w * (kernel b x y * kernel a y z)) := by
      funext y
      rw [ih]
      unfold w b
      grind
    simp only [chain, h, t.scale, splice, List.map_cons, List.prod_cons, List.length_cons]
    unfold w b
    rw [Semiring.pow_succ a (ts.length+1)]
    grind

theorem observedTrace (a : R) (s : Slice R) (tail : List (Slice R)) :
    s.avg (fun x => chain a tail x x) =
    (tail.map Slice.mass).prod * s.mass * (1+a^(tail.length+1)) := by
  simp only [chainEval, s.scale, close]
  grind

theorem ratios :
    (1:Rat) + (1/4)*(1/4) = (17/25)*(1+1/4)*(1+1/4) ∧
    (1:Rat) + 0*0 = (1+0)*(1+0) ∧
    (8:Rat)/25 > 1/100 := by decide +kernel

#print axioms splice
#print axioms close
#print axioms chainEval
#print axioms observedTrace
#print axioms ratios
end Probe
