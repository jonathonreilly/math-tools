import Init

namespace Seam
-- A center action at one upper corner on sheet 'flipSheet'. The incoming
-- link has raw sheet 'lower'. Its head in closing c is on lower xor c.
def sign (flipSheet sheet : Bool) : Int := if flipSheet == sheet then -1 else 1

def corner (c target flipSheet lower : Bool) : Int :=
  sign flipSheet (lower ^^ c) * sign flipSheet (lower ^^ target)

theorem cornerRule : ∀ c target flipSheet lower : Bool,
    corner c target flipSheet lower = (if c == target then 1 else -1) := by
  decide +kernel

-- A competing edge can meet both ends of an isolated matched pair only
-- if it has the same unordered endpoints. These are edges of a simple graph.
def on (a b u : Nat) := u = a ∨ u = b
theorem singleEnd (a b i j : Nat) (h : i ≠ j)
    (diff : ¬ ((i = a ∧ j = b) ∨ (i = b ∧ j = a))) (hi : on a b i) :
    ¬ on a b j := by
  unfold on at *
  omega

-- In a periodic coordinate of length L, use the matching (2i,2i+1).
theorem fitting (L i : Nat) (hi : i < L/2) : 2*i < L ∧ 2*i+1 < L := by omega
theorem separate (i j : Nat) (h : i < j) : 2*i+1 < 2*j := by omega
theorem volume (L : Nat) (h : 3 ≤ L) : L ≤ 3*(L/2) := by omega

-- Scalar estimates with a common denominator cleared, in units per matched
-- edge. z = log(one-link integral), b = beta * maximum TV defect.
theorem loss (KL rest ratio energy z b : Int)
    (id : KL = rest + ratio - energy) (h0 : 0 ≤ rest)
    (h1 : 2*z ≤ ratio) (h2 : energy ≤ 24*b) :
    2*z - 24*b ≤ KL := by omega

#print axioms cornerRule
#print axioms singleEnd
#print axioms fitting
#print axioms separate
#print axioms volume
#print axioms loss
end Seam

namespace Constants
-- 4q/9 multiplied by 24 at theta = 3/2 has entries
-- (72,-37,1), (-37,68,-34), (1,-34,24).
def det (a b c d e f : Int) := a*(d*f-e*e)-b*(b*f-e*c)+c*(b*e-d*c)
theorem minors : (72: Int) * 68 - 37*37 = 3527 ∧
    det 72 (-37) 1 68 (-34) 24 = 24*161 := by decide +kernel

-- 2^(10 H(1/10)) = 10^10/9^9. The other inequality tests the two
-- increasing factors (3 - 4/n) and (1 - 20/n) at their left endpoint.
theorem canopy : 10^10 < 2^5 * 9^9 ∧
    4*640*145^2 ≤ 1000*(3*145-4)*(145-20) := by decide +kernel
#print axioms minors
#print axioms canopy
end Constants
