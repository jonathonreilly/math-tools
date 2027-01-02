import Std

/- Exact algebra and finite comparisons for the transfer tests.
   All variables in the polynomial lemmas are rational.
   There are no declarations for Wilson measures or a continuum limit. -/
namespace Slab

theorem rectangular (a b c d e : Rat) :
    8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) = 16*a-e := by
  grind

theorem pairing (f g t : Rat) (h : (f+g)*t = f-g) :
    (f+g)^2*t^2 = (f-g)^2 := by
  have h2 := congrArg (fun x : Rat => x*x) h
  grind

theorem upperTest (n d : Rat) (h : 3001*n ≤ d) :
    1500*(2*n) ≤ d-n := by
  grind

theorem lowerTest (n d : Rat) (h : d < 2999*n) :
    d+n < 1500*(2*n) := by
  grind

-- K has diagonal 11 and off-diagonal 8.
-- The two matrices below are the signed minors and their entrywise moduli.
def dot3 (a b c x y z : Int) := a*x+b*y+c*z
def tr4 (a b c d e f : Int) : Int :=
  let u := dot3 a b c a b c
  let v := dot3 b d e b d e
  let w := dot3 c e f c e f
  let x := dot3 a b c b d e
  let y := dot3 a b c c e f
  let z := dot3 b d e c e f
  u*u+v*v+w*w+2*(x*x+y*y+z*z)

def odd4 := tr4 57 24 (-24) 57 24 57
def abs4 := tr4 57 24 24 57 24 57
def even4 : Int := 729^4+2*81^4+3*9^4

theorem signTest :
    11*11-8*8 = (57 : Int) ∧ 11*8-8*8 = (24 : Int) ∧
    odd4 = 2*81^4+9^4 ∧ abs4 = 105^4+2*33^4 ∧
    2*even4 = (tr4 11 8 8 11 8 11)^2 + 27^8+2*3^8 ∧
    3001*odd4 ≤ even4 ∧ even4 < 2999*abs4 := by decide

-- Orthogonal splitting into the constant curl coordinate and its complement.
theorem curl (a b c d : Rat) :
    4*(5*(a^2+b^2+c^2+d^2)+(a+b+c+d)^2) =
    9*(a+b+c+d)^2 + 5*((a-b)^2+(a-c)^2+(a-d)^2+
                        (b-c)^2+(b-d)^2+(c-d)^2) := by
  grind

theorem gradientCancel (a b c d : Rat) :
    (b-a)+(c-b)+(d-c)+(a-d) = 0 := by
  grind

theorem paired (u v : Rat) :
    9*(9*u^2+9*v^2-2*u*v) = 80*u^2+(9*v-u)^2 := by
  grind

theorem meanBound (x y : Rat) (hx : x ≤ 10) (hy : y ≤ 10) :
    2*(9*x+y) ≤ 80*(5/2) := by
  grind

theorem separator :
    (4:Nat)*9*20 = 9*80 ∧
    (20:Nat)^3*1000^2 < 573^2*29^3 ∧
    (9:Nat)^3*319999^2*1000^2 > 575^2*320000^2*13^3 ∧
    (400:Nat)^2*2 = 320000 := by decide

-- f is the number of selected patches, b the maximum number with uncontrolled frames.
-- Units for the sum of conditional means are thousandths.
theorem countLow (n f b s : Rat) (hf : n ≤ f) (hb : 4000*b ≤ n)
    (hs : s ≤ 573*f + 1000*b) : 4*s + 3*n ≤ 4*574*f := by
  grind

theorem countHigh (n f b s : Rat) (hf : n ≤ f) (hb : 4000*b ≤ n)
    (hs : 575*f - 1000*b ≤ s) : 4*574*f + 3*n ≤ 4*s := by
  grind

theorem price (u v p m : Rat) (h : 1 ≤ u+v) (hu : u ≤ 1/2)
    (hv : v^2 ≤ 4*p*m) : 1 ≤ 16*p*m := by
  have h0 : 0 ≤ v - 1/2 := by grind
  have haux := Rat.mul_nonneg h0 h0
  grind

#print axioms rectangular
#print axioms pairing
#print axioms upperTest
#print axioms lowerTest
#print axioms signTest
#print axioms curl
#print axioms gradientCancel
#print axioms paired
#print axioms meanBound
#print axioms separator
#print axioms countLow
#print axioms countHigh
#print axioms price

end Slab
