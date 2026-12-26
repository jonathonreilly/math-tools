import Init

/- Exact scalar and matrix signs in family 348. Homogeneous evaluation at
   (u₁,u₂,u₃) = (base,base^11,1). See verification.md for the coefficient
   size bound, degree and the relation to the real inequalities. -/
namespace Coupling
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000

def base : Nat := 2^224
def x : Int := Int.ofNat base
def y : Int := Int.ofNat (base^11)
def t : Int := 2*(x+y+1)
def bias : Nat := ((base^121-1)/(base-1))*(base/2)
def pack (p : Int) := (p + Int.ofNat bias).toNat
def digit (p k : Nat) := (p / (base^k)) % base
def mag (d : Nat) := d - base/2 + (base/2 - d)
def strict (p : Int) (d : Nat) :=
  (List.range (d+1)).all fun i => decide (base/2 < digit (pack p) i)

-- Vertices in half-units. The final homogeneous variable has value 1.
abbrev Point := Int × Int
def O : Point := (0,0)
def A : Point := (1,1)
def S : Point := (2,0)
def C : Point := (2,2)
def U : Point := (4,0)
def W : Point := (0,4)
def E : Point := (2,1)
def B : Point := (3,1)
def evalAt (f : Int → Int → Bool) (p q r : Point) :=
  f (p.1*x+q.1*y+r.1) (p.2*x+q.2*y+r.2)

-- 36κ and its two derivatives in shifted variables, homogeneous degrees 4 and 3.
def k (a s : Int) :=
  -948*(a-s)*t^3+(-387*a^2+122*a*s-405*s^2)*t^2+
  9*((-63*s^3+21*a*s^2+183*a^2*s+208*a^3)*t+
     61*s^4+46*a*s^3+101*a^2*s^2+79*a^3*s-41*a^4)
def kv (a s : Int) :=
  -948*t^3+(-774*a+122*s)*t^2+
  9*((21*s^2+366*a*s+624*a^2)*t+46*s^3+202*a*s^2+237*a^2*s-164*a^3)
def kb (a s : Int) :=
  948*t^3+(122*a-810*s)*t^2+
  9*((-189*s^2+42*a*s+183*a^2)*t+244*s^3+138*a*s^2+202*a^2*s+79*a^3)

def theta (v b : Int) :=
  let d := 2*t-v-b
  d^2*(2*t-d)*(210*t+5*d)+(v-b)^2*(16*t^2+720*d*t-586*d^2)-4*(v-b)^4
def r (v : Int) := t^2+6*v*t+v^2
def bigK (v b : Int) := 4*t^2+v^2+b^2
def diagB (v b : Int) :=
  let a := v-t
  let s := b-t
  let X := 3*(8*t-3*(v-b))^2*(-70*t^2+100*v*t-25*v^2-5*b^2)
        + 544*(6*(a^2+s^2)+32*a*(2*t-v-b))*t^2
  5*(216*v*bigK v b*theta v b*(t+v)*t-
    r v*(158*1728*v*t^6+bigK v b*(v*(9*X+48*kv a s*t)+32*k a s*t)))
def mixedB (v b : Int) :=
  3*t*(25*b*r v+16*v*r b)*
    (bigK v b*(kb (v-t) (b-t)+kb (b-t) (v-t))-72*158*t^5)

-- A nonzero coefficient must be positive definite. Check the zero locations too.
def allCoeffs (n : Nat) (f : Nat → Nat → Bool) :=
  (List.range (n+1)).all fun i => (List.range (n+1-i)).all fun j => f i j
def matrix (n : Nat) (d₁ d₂ m : Int) (zero : Nat → Nat → Bool) :=
  let p := pack d₁
  let q := pack d₂
  let s := pack m
  allCoeffs n fun i j =>
    let h := i+11*j
    let l := digit p h
    let u := digit q h
    let z := mag (digit s h)
    if zero i j then l == base/2 && u == base/2 && z == 0
    else decide (base/2 < l ∧ base/2 < u ∧ z*z < (l-base/2)*(u-base/2))
def never : Nat → Nat → Bool := fun _ _ => false
def testB (n : Nat) (zero : Nat → Nat → Bool) (v b : Int) :=
  let f := t^(n-9)
  matrix n (f*diagB v b) (f*diagB b v) (f*mixedB v b) zero
theorem bOAS : evalAt (testB 9 never) O A S = true := by decide +kernel
theorem bASE : evalAt (testB 9 never) A S E = true := by decide +kernel
theorem bACE : evalAt (testB 10 (fun i j => i == 0 && j == 10)) A C E = true := by decide +kernel
theorem bSBE : evalAt (testB 9 never) S B E = true := by decide +kernel
theorem bCBE : evalAt (testB 10 (fun i j => i+j == 10 && 9 ≤ i)) C B E = true := by decide +kernel
theorem bSUB : evalAt (testB 9 never) S U B = true := by decide +kernel

-- A, all four factors in each product brought to a common denominator.
def testA (v b : Int) :=
  let d := 2*t-v-b
  let m := 45*(8*t-3*(v-b))^2
  let pk := 300*m+272*2880*d*t
  let pl := 35*m*v
  let p0 := pk+51*2880*v*t
  let yy := m*(42*t^2+3*b^2+10*v^2)-4896*(6*(v^2+b^2-(v+b)*t)-26*d*t)*t^2
  let aa := 5*yy+m*(300*v*t+140*v^2)+272*2880*d*v*t^2
  let ab := m*(75*v*t+35*v^2)+68*2880*d*v*t^2
  let g := 80*k (v-t) (b-t)*t
  matrix 8 (t*p0*(v*aa-5*g)-2*v^2*(pk*t)^2)
    (t*p0*(v*yy-g)-2*v^2*pl^2) (t*p0*v*ab-2*v^2*pk*t*pl) never

theorem aOSC : evalAt testA O S C = true := by decide +kernel
theorem aOCW : evalAt testA O C W = true := by decide +kernel
theorem aSCU : evalAt testA S C U = true := by decide +kernel

def scalar (n : Nat) (p : Int) (zero : Nat → Nat → Bool) :=
  allCoeffs n fun i j =>
    let d := digit (pack p) (i+11*j)
    if zero i j then d == base/2 else decide (base/2 < d)
def lv (v b : Int) := 612*(2*t-v-b)*v*t^2-k (v-t) (b-t)
def testL (v b : Int) := scalar 6 (t^2*lv v b) (fun i j => i == 0 && j == 6)
def testF (zero : Nat → Nat → Bool) (v b : Int) :=
  let a := v-t
  let s := b-t
  let d := 2*t-v-b
  let e := 158*9*(4*t^2-d^2)*(v-b)^2*t^2+
    1836*d*(v^2*a^2+b^2*s^2)*t+6*(a*v*k a s+s*b*k s a)+12*d^2*lv b v
  scalar 9 (t*(4096*(4*t^2-3*v*b)*e-360*(theta v b)^2)) zero

theorem lOCU : evalAt testL O C U = true := by decide +kernel
theorem fOSC : evalAt (testF (fun i j => decide (i+j ≤ 2))) O S C = true := by decide +kernel
theorem fSCU : evalAt (testF (fun i j => decide (7 ≤ j) || (i == 0 && j == 6))) S C U = true := by decide +kernel

-- Univariate rows. The degree is the homogeneous degree before setting u₂=1.
def firstPair (v : Int) :=
  let z := x+1
  let a := 2025*v*z+180*v^2
  let l := 2520*v*z-1080*v^2
  let c := 7616*z^2-a-l
  strict c 2 && strict (4*c*((5440*z^2-a)*(2*z-v)+2176*v*z^2)-(2*z-v)*(2*a+l)^2) 5

def lastFour (u z : Int) (which : Nat) :=
  let a := 51456*(z^2+u^2)
  let g := 10368*(z^2+u^2)*u^2+24300*(z+u)^2*z^2+10800*(z+u)*(z^3-u^3)
  let h := 10368*(z^2+u^2)*z^2+675*(17*z^2+19*u^2)*(z+u)^2-10800*(z+u)*(z^3-u^3)
  let l := (z+u)^2*(51300*z^2+28350*u^2)+28800*(z+u)*(z^3+u^3)
  let w := l^2-4*a*(z^2*g+u^2*h)
  if which == 0 then strict g 4 && strict h 4
  else if which == 1 then strict (-w) 8
  else strict (64*a^2*u^2*g*h*z^2-w^2) 16

theorem smallV : firstPair x = true := by decide +kernel
theorem largeV : firstPair (2*x+1) = true := by decide +kernel
theorem gh : lastFour x (x+1) 0 = true := by decide +kernel
theorem smallU : lastFour x (16*(x+1)) 1 = true := by decide +kernel
theorem largeU : lastFour (16*x+1) (16*(x+1)) 2 = true := by decide +kernel

#print axioms bOAS
#print axioms bASE
#print axioms bACE
#print axioms bSBE
#print axioms bCBE
#print axioms bSUB
#print axioms aOSC
#print axioms aOCW
#print axioms aSCU
#print axioms lOCU
#print axioms fOSC
#print axioms fSCU
#print axioms smallV
#print axioms largeV
#print axioms gh
#print axioms smallU
#print axioms largeU
end Coupling
