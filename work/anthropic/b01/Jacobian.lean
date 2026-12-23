import Std
open Lean.Grind
namespace Jacobian
variable {R : Type} [CommRing R]

def map3 (x y z : R) : R × R × R :=
  let u := 1 + x*y
  let w := u^2*z + y^2*(1 + 3*u)
  (u*w, y+3*x*w, 2*x-3*x^2*y-x^3*z)

-- The rows below are the product rule for (u*w, y+3*x*w, 2*x-3*x^2*y-x^3*z).
theorem detRows (x y z : R) :
    let u := 1 + x*y
    let w := u^2*z + y^2*(1 + 3*u)
    let wx := 2*u*y*z+3*y^3
    let wy := 2*u*x*z+2*y*(1+3*u)+3*x*y^2
    let ax := y*w+u*wx
    let ay := x*w+u*wy
    let az := u^3
    let bx := 3*w+3*x*wx
    let by' := 1+3*x*wy
    let bz := 3*x*u^2
    let cx := 2-6*x*y-3*x^2*z
    let cy := -(3*x^2)
    let cz := -(x^3)
    ax*(by'*cz-bz*cy)-ay*(bx*cz-bz*cx)+az*(bx*cy-by'*cx) = -2 := by
  dsimp only
  grind only

theorem resolvent (x y z : R) :
    let (a,b,c) := map3 x y z
    (b-y)^2*(b+2*y)-18*a*(b-y)+27*a^2*c = 0 := by
  simp only [map3]
  grind only

theorem triple :
    let t : Rat × Rat × Rat := (-1/4,0,0)
    map3 0 0 (-1/4 : Rat) = t ∧
    map3 1 (-3/2) (13/2 : Rat) = t ∧
    map3 (-1) (3/2) (13/2 : Rat) = t := by decide +kernel

#print axioms detRows
#print axioms resolvent
#print axioms triple
end Jacobian
