import Std

/- Standalone local algebra checks. All counts are exact. No numerical
   evaluation of the source papers or claims about a continuum limit. -/
namespace Reading

-- Row 04. Six times the triangle envelope at binom z 2 + b.
def tri6 (z b : Int) : Int :=
  3*z*(z-1) + 6*b + z*(z-1)*(z-2) + 3*b*(b-1)

theorem triangleSame (z b a : Int) :
    tri6 z b - tri6 z (b-a) - 3*a*(a+1) = 6*a*(b-a) := by
  unfold tri6
  grind

theorem triangleCarry (z b a : Int) :
    tri6 z b - tri6 (z-1) (z-1+b-a) - 3*a*(a+1) =
      6*(a-b)*(z-1-a) := by
  unfold tri6
  grind

-- Row 17. Numerator in the strictly increasing damping contribution.
theorem adjacentRate (k d : Int) :
    k*(d-1)*(d+1)^2 - (k-1)*d*d^2 =
      k*(d^2-d-1) + d^3 := by
  grind

-- (r,a,b) represents (a+b*u) times exp(-r*u).
abbrev Mode := Int × Int × Int
def shift (R : Int) (m : Mode) : Mode :=
  let (r,a,b) := m
  (r, (R-r)*a+b, (R-r)*b)

def saved (f : List Mode) : Int := (f.map fun m => m.2.1).sum

def eliminate (f : List Mode) : List Int → List Int × List Mode
  | [] => ([], f)
  | R :: rs =>
    let tail := eliminate (f.map (shift R)) rs
    (saved f :: tail.1, tail.2)

theorem centerTwo :
    eliminate [(2,1,0),(4,-1,-2)] [4,4,2] =
      ([0,0,4],[(2,0,0),(4,0,0)]) := by decide +kernel

-- Mixed derivative test after dividing by x^2.
theorem wronskianTwo :
    eliminate [(6,-2,4),(8,2,0)] [8,6,6] =
      ([0,0,8],[(6,0,0),(8,0,0)]) := by decide +kernel

-- A = exp(-2u)-exp(-4u), B = -2u exp(-4u), E = exp(-2u).
-- This is the polynomial part of H H_ux - H_x H_u for H = A*x+B*x^2.
theorem mixedTwo (x u E : Int) :
    let A := E-E^2
    let B := -2*u*E^2
    let da := -2*E+4*E^2
    let db := (8*u-2)*E^2
    (A*x+B*x^2)*(da+2*db*x)-(A+2*B*x)*(da*x+db*x^2) =
      x^2*((4*u-2)*E^3+2*E^4) := by
  dsimp
  grind

theorem negativeControl :
    eliminate [(2,-1,0),(4,1,2)] [4,4,2] =
      ([0,0,-4],[(2,0,0),(4,0,0)]) := by decide +kernel

-- The finite-window arithmetic works on rational outward bounds.
-- s = full numerator, v = retained numerator, b = denominator lower bound.
theorem windowGate (s v b : Rat)
    (hs : 0 ≤ s) (tail : 999*s ≤ 1000*v)
    (inside : 125*v ≤ 126*b) : 100*s ≤ 101*b := by
  grind

-- Row 23. Telescoping of one reverse update with omitted nonnegative costs.
theorem roundCharge (b0 b1 z0 z1 i0 i1 : Rat)
    (hb : 0 ≤ b1) (hi : 0 ≤ i0) :
    b1*((z0-i0)-(z1-i1)) + b1*z1 - b0*z0 ≤
      (b1-b0)*z0 + b1*i1 := by
  have h : 0 ≤ b1 * i0 := Rat.mul_nonneg hb hi
  grind

-- The four doublings use the coefficients 8,4,2,1, not four unit costs.
theorem fourAxes (s a b c d : Rat) :
    8*(2*s-a)+4*(2*a-b)+2*(2*b-c)+(2*c-d) = 16*s-d := by
  grind

-- An interpolating energy schedule may use an arbitrary common reference.
-- Per-round detailed balance produces exactly the work for the pre-update state.
theorem reverseStep (old next updated forward backward : Rat)
    (balance : forward-next = backward-updated) :
    updated - old + forward - backward = next - old := by
  grind

-- Cost of working on a subset of paths only, in unnormalized units.
theorem restrictedMass (s b gain : Rat) (hs : 0 ≤ s)
    (low : 1000*gain ≥ 991*s) (high : gain ≤ b) :
    100*s ≤ 101*b := by
  grind

-- Row 25. Quantitative bounds for the selected connected subcollection.
theorem witnessCount (t b j m : Nat)
    (sumJ : 100*j ≤ 100*b+t) (size : t ≤ 3*b+j)
    (unmarked : 2*b ≤ j+2*m) : t ≤ 5*b ∧ t ≤ 12*m := by
  omega

#print axioms triangleSame
#print axioms triangleCarry
#print axioms adjacentRate
#print axioms centerTwo
#print axioms wronskianTwo
#print axioms mixedTwo
#print axioms negativeControl
#print axioms windowGate
#print axioms roundCharge
#print axioms fourAxes
#print axioms reverseStep
#print axioms restrictedMass
#print axioms witnessCount

end Reading
