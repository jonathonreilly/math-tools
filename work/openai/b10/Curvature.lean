import Std
open Lean.Grind

/- Exact algebra of the SK curvature certificate over any characteristic-zero
   field. R K v B j z L are independent. The analytic and sign assumptions
   needed to integrate the certificate are separate from this identity. -/
namespace Curvature
variable {A : Type} [Field A] [IsCharP A 0]

def correction (R K v b j : A) : A :=
  (v/13 - 19/8*R)*b^2 +
  b*(53/12*v^2 + 19/8*K*v + (2331/10000+73/24)*R*v + 87/2500*j*v) +
  4663/5000*v^2*j + 6853/10000*v^3 - 1051/400*K*v^2 - 1073/500*R*v^2

-- Derivatives in the five independent coordinates, before b = B + 2v.
def divergence (R K v b j z L : A) : A :=
  let a : A := 1/13
  let k : A := 19/16
  let C : A := 53/24
  let u : A := 2331/10000 + 73/24
  let h : A := 87/2500
  let x : A := 4663/5000
  let y : A := 6853/10000
  let m : A := -(1051/400)
  let n : A := -(1073/500)
  let dR := -2*k*b^2 + b*u*v + n*v^2
  let dK := 2*k*b*v + m*v^2
  let dv := a*b^2 + b*(4*C*v + 2*k*K + u*R + h*j) +
    2*x*v*j + 3*y*v^2 + 2*m*K*v + 2*n*R*v
  let db := 2*(a*v - 2*k*R)*b + 2*C*v^2 + 2*k*K*v + u*R*v + h*j*v
  let dj := b*h*v + x*v^2
  2*R*v*dR + (2*v*K+R*j)*dK - R*b*dv - (z+b*v)*db +
    (-j*v+K*b-L)*dj + (v+R-K)*correction R K v b j

def slack (R K v B j : A) : A :=
  223/160000*R^2*v^2 + 4007/240000*R^2*v*B +
  1097/120000*R^2*B^2 + 83/80000*R*K*v^2 +
  3343/24000*R*K*v*B + 16259/23400000*R*v^3 +
  30179/5460000*R*v^2*B + 26/625*R*v^2*j +
  107/15000*R*v*B^2 + 3/2500*R*v*B*j +
  121/32500*R*B^3 + 11/10000*R*B^2*j +
  579/20000*K^2*v^2 + 207/2500*K^2*v*B +
  911/975000*K*v^3 + 349/420000*K*v^2*B +
  5011/5000*K*v^2*j + 133/130000*K*v*B^2 +
  87/2500*K*v*B*j + 1661507/1521000000*v^4 +
  633799/621075000*v^3*B + 10657/1690000*v^2*B^2

set_option maxHeartbeats 4000000 in
theorem certificate (R K v B j z L : A) :
    let b := B + 2*v
    let Q := v*b/13 + 53/24*v^2 + 19/16*K*v - 19/8*R*b + 73/48*R*v
    let T := 2331/10000*R*v + 87/2500*j*v
    z^2 - 12*R*v*b^2 + 6*v^4 =
      (z+Q)^2 + (z+b*v-2*R*b)*T +
      337/10000*R*j*(b-7*v)^2 +
      183/2500*R*B*(b-7/3*v)^2 +
      411/10000*K*v*(b-9/2*v)^2 +
      11461/5000*v*B*(K+R/4-v/7)^2 +
      647/10000*(v*b-14/5*v^2-13/4*K*v+4/3*R*v)^2 +
      divergence R K v b j z L + L*(4663/5000*v^2+87/2500*b*v) +
      slack R K v B j := by
  dsimp only [divergence, correction, slack]
  grind => ring

theorem margin : (1521000000 : Nat) < 1661507 * 1000 := by decide
#print axioms certificate
#print axioms margin
end Curvature
