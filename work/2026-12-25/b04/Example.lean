import Std
namespace DirectEnumeration

-- Enumerate all sixteen outcomes, independently of the abstract Mean lemmas.
def K (x y : Bool) : Rat :=
  if x == y then (if x then 2 else 3) else 1

def total (f : Bool → Rat) := f false + f true
def pairs (f : Bool → Bool → Rat) := total fun x => total (f x)
def four (f : Bool → Bool → Bool → Bool → Rat) :=
  pairs fun x y => pairs (f x y)
def Z := pairs fun x y => K x y ^ 2
def trK := total fun x => K x x
def p (x y : Bool) := K x y ^ 2 / Z
def r (x : Bool) := total (p x)
def s (x : Bool) := K x x / trK
def X (x y z t : Bool) : Rat :=
  let a := (K x y * K z t)^2
  let b := (K x t * K z y)^2
  ((a - b)/(a + b))^2
def m := 1 - (four fun x y z t => K x y * K y z * K z t * K t x) / Z^2
def U := four fun x y z t => r x * r y * r z * r t * X x y z t
def V := four fun x y z t => s x * s y * r z * r t * X x y z t
def A := four fun x y z t => p x y * r z * r t * X x y z t
def coupled := four fun x y z t => p x y * p z t * X x y z t
def L2 := trK^2 / Z

set_option maxHeartbeats 900000
set_option maxRecDepth 4000

theorem marginals : Z = 15 ∧ L2 = 5/3 ∧ r false = 2/3 ∧ s false = 3/5 := by
  decide +kernel
theorem cycle : m = 2/9 := by decide +kernel
theorem independent : U = (4/9)^2 * (35/37)^2 ∧ V = (7/15)^2 * (35/37)^2 := by
  decide +kernel
theorem intermediate : A = 29/135 * (35/37)^2 ∧ coupled = 74/225 * (35/37)^2 := by
  decide +kernel
theorem chain : U ≤ 12*m ∧ m ≤ coupled ∧ coupled ≤ 2*m ∧
    m ≤ 4*A ∧ A ≤ L2*V ∧ A^3 ≤ L2*U := by decide +kernel

#print axioms marginals
#print axioms cycle
#print axioms independent
#print axioms intermediate
#print axioms chain
end DirectEnumeration
