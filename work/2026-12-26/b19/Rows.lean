import Init
set_option maxRecDepth 5000
set_option maxHeartbeats 2500000

-- Degree n Taylor polynomial of exp(-x) via nested multiplication.
def approxExp (x : Rat) (n : Nat) : Rat :=
  let rec loop (a : Rat) : Nat → Rat
    | 0 => a
    | k+1 => loop (1 - a * x / ((k:Rat)+1)) k
  loop 1 n

def endpoint (A Y b s : Rat) : Bool :=
  let r := approxExp (b*Y) 24
  let g := approxExp ((1-b)*Y) 24
  let U := ((1+r*g)*(1+r/2)/b+(1+r)*Y*g)/(1-g)
  decide (1/2 < b ∧ b < 1 ∧ 1 < (1-b)*Y ∧ 0 < r ∧ r < 1/20 ∧ 0 < g ∧ g < 1/7 ∧
    3*(1+1/(2*s))*U < A)
def row (s q c A b : Rat) : Bool :=
  let Y := A+2*c-A/(2*s+1)
  let z := approxExp ((A+2*c)/2) 25
  decide (2 ≤ s ∧ 0 < q ∧ 0 < c ∧ 0 < A ∧ 0 < Y ∧ 0 < z ∧ z < 1 ∧
    q*(1+z)^2 < 2*z) && endpoint A Y (b-1/(4*s)) s && endpoint A Y (b+1/(4*s)) s

theorem highRate : row 128 (1/72) (21/10) (571/100) (62/100) = true := by decide +kernel
#print axioms highRate
theorem wide : row 512 (62/1000) (3/1000) (6811/1000) (568/1000) = true := by decide +kernel
#print axioms wide

theorem middle : row 512 (607/10000) (3/100) (68/10) (57/100) = true := by decide +kernel
#print axioms middle

def returnTest (s A c b k : Rat) : Bool :=
  let t := b + 1/(4*s)
  let v := (b - 1/(4*s))*(A+c*3*k/2)
  decide (t * (3/2) < 1 ∧ 9 < v ∧ 2 ≤ k)

theorem returns :
    returnTest 128 (571/100) (21/10) (62/100) 4 = true ∧
    returnTest 512 (68/10) (3/100) (57/100) 256 = true ∧
    returnTest 512 (6811/1000) (3/1000) (568/1000) 2048 = true ∧
    1 - approxExp (1/16) 5 < 607/10000 ∧
    0 < approxExp 9 44 ∧ approxExp 9 44 < 1/8000 ∧
    (64:Rat)*(1+(2/3)^4)/8000 < 1/100 := by decide +kernel
#print axioms returns
