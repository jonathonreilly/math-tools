import Std

/- A four-site positive transfer model. Numbers in "alternative" and
   "physical" are joint weights in units of 1/328, including the guards.
   All finite claims use kernel reduction or arithmetic proofs. -/
namespace Bridge

def t (x y : Bool) : Nat := if x = y then 2 else 1
def square (f : Bool → Bool → Nat) (x y : Bool) :=
  f x false * f false y + f x true * f true y
def trace (f : Bool → Bool → Nat) := f false false + f true true

def z4 := trace (square (square t))
def z8 := trace (square (square (square t)))
def bow (a b x : Bool) := t a x * t x b
def physical (a b x y : Bool) := 4 * bow a b x * bow a b y
def alternative (a b x y : Bool) : Nat :=
  if a = b then
    if x = y then (if x = a then 60 else 0) else 20
  else if x = y then 11 else 21
def marginal (w : Bool → Bool → Bool → Bool → Nat) (x y : Bool) : Nat :=
  w false false x y + w false true x y + w true false x y + w true true x y

theorem same_data (a b x : Bool) :
    alternative a b x false + alternative a b x true =
    physical a b x false + physical a b x true ∧
    alternative a b false x + alternative a b true x =
    physical a b false x + physical a b true x := by
  cases a <;> cases b <;> cases x <;> decide

theorem joint_laws (x y : Bool) :
    marginal alternative x y = z4 ∧
    marginal physical x y = 4 * square t x y ^ 2 ∧
    marginal physical x false + marginal physical x true = 2*z4 := by
  cases x <;> cases y <;> decide

theorem data : z4 = 82 ∧ z8 = 6562 ∧ 800*z8 < 799*z4^2 := by
  decide

-- For a symmetric two-state amplitude with diagonal a and off-diagonal b,
-- 2(Z^2 - Z2) = (2*a^2 - 2*b^2)^2, with subtraction cleared.
theorem binary_identity (a b : Nat) :
    2 * (2*(a^2+b^2))^2 + 8*a^2*b^2 =
      2 * (2*((a^2+b^2)^2+(2*a*b)^2)) + 4*a^4 + 4*b^4 := by
  grind

-- Given a nonnegative loss l/d at least 1/800, its weight eight
-- alone reaches 1/100. Strictness will come from the logarithm.
theorem budget (l d : Nat) (h : d ≤ 800*l) : d ≤ 100*(8*l) := by
  omega

#print axioms same_data
#print axioms joint_laws
#print axioms data
#print axioms binary_identity
#print axioms budget
end Bridge
