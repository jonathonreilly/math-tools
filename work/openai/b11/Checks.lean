import Init
open Lean.Grind

namespace ProofTools
variable {R : Type} [CommRing R]

-- A = squared starting norm, B = mixed product, C = squared increment.
theorem medianSlack (A B C : R) :
    18 * ((A + 2*B + C)^2 - A^2 - 4*A*B) - 9*C*(4*A+4*B+C)
      = 9*((2*B+C)^2 + 4*B^2) := by grind
#print axioms medianSlack

theorem criticalFiber (s : R) :
    (2-s)^2*(1+s) - 4 = s^2*(s-3) := by grind
#print axioms criticalFiber

def positiveConvolution (a b : List Int) : Nat :=
  let atIdx := fun (i : Nat) => (List.range b.length).foldl
    (fun t j => if j ≤ i then t + b[j]?.getD 0 * a[i-j]?.getD 0 else t) (0 : Int)
  ((List.range (a.length + b.length - 1)).map (fun i => (atIdx i).toNat)).sum

theorem projectedProfiles :
    let a := ([-1,1,-1,-1,1,-1] : List Int)
    let b := ([1,-1,-2,-2,-1,1] : List Int)
    positiveConvolution a [1,1] = 0 ∧ positiveConvolution a [1,6,1] = 8 ∧
    positiveConvolution b [1,1] = 2 ∧ positiveConvolution b [1,6,1] = 12 := by decide
#print axioms projectedProfiles

-- Bernoulli certificate. Only the published totals and the final comparisons.
def scaledUp (n b : Nat) : Prop := n ≤ 2 * 250000^2 * b
instance (n b : Nat) : Decidable (scaledUp n b) := inferInstanceAs (Decidable (n ≤ 2 * 250000^2 * b))

theorem printedTotals :
    scaledUp 321268243322644 2571 ∧ scaledUp 96616799870252 773 ∧
    scaledUp 294707669526536 2358 ∧ scaledUp 385792585960684 3087 ∧
    scaledUp 269583307398596 2157 ∧ scaledUp 115717471031956 926 ∧
    scaledUp 125155603107368 1002 ∧ scaledUp 605509501361296 4845 ∧
    scaledUp 618424270356936 4948 ∧ scaledUp 1004504025266456 8037 := by decide
#print axioms printedTotals

theorem improvedSlacks :
    let a := 2400
    let b := 1400
    let c := 500
    let d := 140
    2571*a + 773*b + 2358*c + 3087*d + 4000*a ≤ 8000*a ∧
    773*a + 2157*b + 926*c + 1002*d + 4000*b ≤ 8000*b ∧
    2358*a + 926*b + 4845*c + 4948*d + 4000*c ≤ 25000*c ∧
    3087*a + 1002*b + 4948*c + 8037*d + 4000*d ≤ 100000*d := by decide
#print axioms improvedSlacks

theorem boundarySlack :
    4*(13479110 + 17712712 + 93201124 + 151038620 + 78543848 + 244636976 +
      139986162 + 310091962 + 445177656 + 4861942 + 157995170) +
      8*6984137359 = 250000^2 := by decide
#print axioms boundarySlack

theorem squareRootLift (f l x y : R) :
    4*f*(y+f*l^2-x*l) = 4*f*y - x^2 + (2*f*l-x)^2 := by grind
#print axioms squareRootLift

def borderQuadratic (s t x y z : R) : R :=
  x*(s*y+t*z) + y*(s*x+s*z) + z*(t*x+s*y)

theorem signTest (t s : R) :
    borderQuadratic s t 1 (-2) 1 = 2 * (t - 4 * s) := by
  unfold borderQuadratic
  grind
#print axioms signTest

-- Twice the tail form at B = x+iy, C = c+id, s = iZ, where Z is signed.
def tail (M Z x y c d : R) : R :=
  M*(x^2+y^2) + 2*Z*(y*c-x*d)

theorem laguerreFlux (M Z x y u v c d a b : R)
    (re : a*u-b*v + M*x-Z*d = 0) (im : a*v+b*u + M*y+Z*c = 0) :
    tail M Z x y (c-x) (d-y) - tail M Z (x+u) (y+v) c d =
        (2*a-M)*(u^2+v^2) := by
  unfold tail
  grind
#print axioms laguerreFlux

theorem fourDoublings (a b c d e : R) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by grind
#print axioms fourDoublings

theorem prefixStep (u z z' : R) :
    2*u-z' = 2*(u-z)+(2*z-z') := by grind
#print axioms prefixStep

-- Weighted sufficient condition after clearing a common positive denominator.
theorem threshold (w x y z d : Nat)
    (hw : 3000*w ≤ d) (hx : 3000*x ≤ d) (hy : 3000*y ≤ d) (hz : 3000*z ≤ d) :
    200*(8*w + 4*x + 2*y + z) ≤ d := by omega
#print axioms threshold

end ProofTools

