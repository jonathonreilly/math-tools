import Init
set_option maxRecDepth 6000
set_option maxHeartbeats 2500000

-- Upper enclosure for exp(-x) for x >= 0 by Taylor's theorem (analytic step by hand).
def poly (x : Rat) (n : Nat) : Rat :=
  let rec loop (a : Rat) : Nat → Rat
    | 0 => a
    | k+1 => loop (1 - a * x / ((k:Rat)+1)) k
  loop 1 n

def endBound (L A Y b : Rat) : Bool :=
  let r := poly (b*Y) 26
  let g := poly ((1-b)*Y) 26
  let U := ((1+r*g)*(1+r/2)/b+(1+r)*Y*g)/(1-g)
  decide (1/2 < b ∧ b < 1 ∧ 1 < (1-b)*Y ∧ 0 < r ∧ r < 1/20 ∧ 0 < g ∧ g < 1/7 ∧
    3*(1+1/L)*U < A)

-- Entries are deductions A times 10000. L is a lower bound for the actual first
-- long length of the leg. y is a lower bound for the exponent on entry.
def schedule (L y : Rat) (steps : List Nat) : Bool :=
  match steps with
  | [] => false
  | a::rest =>
    let A := (a:Rat) / 10000
    let Y := y - A/(L+1)
    let b := (568:Rat)/1000
    decide (1024 ≤ L ∧ 0 < A ∧ A < y ∧ 0 < Y) &&
    endBound L A Y (b-1/(2*L)) && endBound L A Y (b+1/(2*L)) &&
    (if rest.isEmpty then
       decide (17/2 < (b-1/(2*L))*(A+(y-A)*7/4) ∧ (b+1/(2*L))*7/4 ≤ 1)
     else schedule (2*L) (2*y-A) rest)

def startOK (q y : Rat) : Bool :=
  let z := poly (y/2) 25
  decide (0 < z ∧ z < 1 ∧ 0 < q ∧ q*(1+z)^2 < 2*z)

theorem restart256 :
    startOK (62/1000) (6817/1000) = true ∧
    schedule 1024 (6817/1000) [68087,67990,67822,67440,66533,64513,60743,55980] = true
    := by decide +kernel
#print axioms restart256

theorem restart64 :
    startOK (607/10000) (686/100) = true ∧
    schedule 1024 (686/100) [67854,67407,66403,64217,60261,55552] = true
    := by decide +kernel
#print axioms restart64

def geom4 (r : Rat) := 1+r+r^2+r^3
theorem volumeCost :
    0 < poly (17/2) 44 ∧ poly (17/2) 44 < 1/4800 ∧
    16*(geom4 (4/7)+(4/7)^4 * geom4 (7/8))/4800 < 1/100
    := by decide +kernel
#print axioms volumeCost

-- Earlier high-rate receipt supplies A, c, b and s0 for this last row.
theorem shortBox :
    (62/100+1/(4*128):Rat)*(3/2+1/(3*128)) < 1 ∧
    (9:Rat) < (62/100-1/(4*128))*(571/100+(21/10)*9/2) ∧
    16*(geom4 (2/3)+(2/3)^4 * 4)/8000 < 1/100
    := by decide +kernel
#print axioms shortBox
