import Std
/- Finite non-square factor and a ring of odd period. The Gaussian
   integral, Haar projection and general Hilbert space identities are
   not formalized. Rectangular sums are deliberately explicit. -/
namespace HalfStep

inductive Mid where
| left
| right
| extra
deriving DecidableEq

def b (x : Bool) : Mid → Nat
  | .left => if x then 1 else 2
  | .right => if x then 2 else 1
  | .extra => 1
def gram (k : Bool → Mid → Nat) (x y : Bool) :=
  k x .left * k y .left + k x .right * k y .right + k x .extra * k y .extra
def t := gram b
def a (x : Bool) (z : Mid) := t x false * b false z + t x true * b true z
def product (u v : Bool → Bool → Nat) (x y : Bool) :=
  u x false * v false y + u x true * v true y
def t3 := product (product t t) t
def trace (u : Bool → Bool → Nat) := u false false + u true true
def marked (p q x : Bool) (z : Mid) :=
  (t p x * t q x) * (b p z * b q z)
def weight (x : Bool) (z : Mid) :=
  marked false false x z + marked false true x z +
  marked true false x z + marked true true x z

theorem transfer (x y : Bool) :
    t x y = (if x = y then 6 else 5) ∧ gram a x y = t3 x y := by
  cases x <;> cases y <;> decide +kernel
theorem guard (x : Bool) (z : Mid) : weight x z = a x z ^ 2 := by
  cases x <;> cases z <;> decide +kernel
theorem traces :
    trace (gram a) = 1332 ∧ trace (product (gram a) (gram a)) = 1771562 ∧
    11^3+1 = 1332 ∧ 11^6+1 = 1771562 := by decide +kernel

-- Centered two-profile expansion and Gaussian exponent cancellation.
theorem centered (s t : Int) : (s-1)*(t-1) + s + t = s*t + 1 := by grind
theorem exponent (beta dot : Int) :
    beta * (2 + 2*dot) - 4*beta = 2*beta*(dot-1) := by grind
#print axioms transfer
#print axioms guard
#print axioms traces
#print axioms centered
#print axioms exponent
end HalfStep
