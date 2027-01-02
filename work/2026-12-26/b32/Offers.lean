import Init

/- Row 24, pp. 4–5. Four-variable homogeneous polynomials in radix 2^64.
   See Offers.md for the bound, interpretation and relation to the real inequality. -/
namespace Offers
set_option maxRecDepth 4000
set_option maxHeartbeats 3000000
def base : Nat := 2^64
def ones : Nat := (base^2197 - 1) / (base-1)
def guardDigits : Nat := ones * (2^63)
def good (x : Int) : Bool :=
  ((Int.ofNat guardDigits + x).toNat &&& guardDigits) == guardDigits
def negativePart (x : Int) : Int :=
  let positiveFlags := ((Int.ofNat guardDigits + x).toNat &&& guardDigits) >>> 63
  let negMask := (ones - positiveFlags) * (base - 1)
  Int.ofNat (((Int.ofNat guardDigits - x).toNat &&& negMask) &&& (guardDigits - ones))

def numerator (r q w u x j k : Int) : Int :=
  let t := x+j+k
  let y := x+j
  let q1 := r+q
  let w1 := r+w
  let l := q1+u
  let d := q1*(r*x+q*t)+w*(q1*y+u*t)
  let p := (r*u+q*q1+w*u)*t+w*q1*y+r*q1*(x-3*(t+y))
  (l*w1*p+4*r*r*(q1*w1*(t-j)+(l*w1+q1*q1)*j))*d+4*r*r*q1*q1*l*(r*x+q*t)*x

def pass (r q w u : Int) : Bool :=
  let n := numerator r q w u
  let a := n 1 0 0
  let c := n 0 1 0
  let e := n 0 0 1
  let bneg := negativePart (n 1 1 0 - a - c)
  let dneg := negativePart (n 1 0 1 - a - e)
  let f := n 0 1 1 - c - e
  good a && good c && good e && good f &&
  good (4*a*c-bneg*bneg) && good (4*a*e-dneg*dneg) && good (4*a*f-2*bneg*dneg)

def allRows (a b c d : Int) : Bool :=
  pass a (a+b) (a+b+c) d &&
  pass (a+b+c) a (a+b+c+d) b &&
  pass (a+b) a (a+b+c) (b+d) &&
  pass (a+b+c+d) a (a+b) c &&
  pass (a+b+c+d) a (a+b+d) (b+c) &&
  pass (a+b+c+d) a (a+b) (b+c+2*d) &&
  pass (a+b+c) a (a+b) (b+2*c+d)

theorem negativeControl :
    good (Int.ofNat (base ^ 2028) - 1) = false ∧
    negativePart (Int.ofNat base - 3 - 7 * Int.ofNat (base ^ 13)) =
      3 + 7 * Int.ofNat (base ^ 13) := by decide +kernel
theorem coefficients :
    allRows 1 (Int.ofNat base) (Int.ofNat (base^13)) (Int.ofNat (base^169)) = true :=
  by decide +kernel
#print axioms coefficients
#print axioms negativeControl
end Offers
