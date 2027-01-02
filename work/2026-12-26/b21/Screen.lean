import Init
/- 11 cells, endpoints in eighths. v = A/V, w = C/W, t = H/W.
   Pin x=2^100, y=x^10 to encode the full list of transformed coefficients.
   Check the low 80 digits one at a time. -/
namespace Screen
set_option maxRecDepth 4000
set_option maxHeartbeats 2400000
def base : Nat := 2^100
def evalQ (a b c d : Int) : Int :=
  let x : Int := base
  let y := x^10
  let V := 8 * (1+x)
  let W := 8 * (1+y)
  let A := a + b*x
  let C := c + d*y
  let H := 2*C-W
  let M := 3164*V^4*W^3 + 1700*A*V^3*H*W^2
    + 80*A*V^3*(5*H^3-3*H*W^2)
    + (121*A^2*V^2+221*A^4)*(3*H^2-W^2)*W
  let L := 2000*(2*V-A)*V^3*W^3
  L^2*V*W-M^2*(V*W-A*C)
def valid : Nat → Nat → Bool
  | 0, n => n == 0
  | k+1, n => decide (n % base < base / 2) && valid k (n / base)
def cell (a b c d : Int) : Bool :=
  let n := evalQ a b c d
  decide (0 ≤ n) && valid 80 n.toNat
theorem digits :
    [cell 0 4 0 8, cell 4 6 0 4, cell 6 8 0 2, cell 6 8 2 4,
     cell 4 6 4 6, cell 4 5 6 8, cell 5 6 6 8, cell 6 7 4 6,
     cell 7 8 4 5, cell 7 8 5 6, cell 6 8 6 8].all id = true := by
  decide +kernel
#print axioms digits
end Screen
