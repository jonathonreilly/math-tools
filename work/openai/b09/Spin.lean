import Init

/- All variables are natural numerators. Short trace bounds, operator norm
   bounds and the trial inequality in section 5 are inputs. No floating point. -/
namespace Spin
def scale : Nat := 10^7
def unit12 : Nat := 100000^12
def lower : Nat := 99900^12
def jcap : Nat := 100139^12
def ncap : Nat := 87200^12
def jm : Nat := 10657205 * (unit12 / scale)
def nm : Nat := 2783155 * (unit12 / scale)
def fill (m c r : Nat) := (m / c) * c^r + (m % c)^r
def rest (r : Nat) := 3 * fill nm ncap r + (jm - lower)^r

theorem capped :
    lower < jm ∧
    10000 * (fill jm lower 6 + 3 * fill nm ncap 6) < 9307 * unit12^6 := by
  decide +kernel

-- Inputs x/b and y/c are purities. Check both sides of each exact ceiling.
def ceilingTest (x b y c out : Nat) : Bool :=
  let d := b^2 * c
  let a := x^2 * y
  let top := (d-a)^2 * scale
  let bottom := 2 * a^2
  decide (0 < a ∧ a ≤ d ∧ 0 < out ∧ out < scale ∧
          (out-1)*bottom < top ∧ top ≤ out*bottom)

def pairTest (x b y c p q : Nat) : Bool :=
  ceilingTest x b y c p && ceilingTest y c (scale-p) scale q

def nextRow (p q r s : Nat) : Bool :=
  pairTest (scale-p) scale (scale-q) scale r s

theorem allRows :
  (pairTest (lower^6) ((lower^3 + rest 3)^2)
            (unit12^12) ((jcap^6 + rest 6)^2) 604996 1733812 &&
   nextRow 604996 1733812 686606 1632381 &&
   nextRow 686606 1632381 713616 1447092 &&
   nextRow 713616 1447092 632939 1055161 &&
   nextRow 632939 1055161 375793 445941 &&
   nextRow 375793 445941 84513 54986) = true := by
  decide +kernel

#print axioms capped
#print axioms allRows
end Spin
