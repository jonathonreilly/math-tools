import Std

/- Integer checks written for this scan. No evaluation by a native oracle.
   The link from the log series and the boards to the infinite theorem is by hand. -/
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
namespace Audit

-- log 2 = log(4/3) + log(3/2).  log 3 = log(4/3) + 2 log(3/2).
def scale : Nat := 10^114
def lower (n : Nat) : Nat :=
  (List.range 88).foldl (fun a k => a + 2*scale / ((2*k+1)*n^(2*k+1))) 0

-- After 88 terms the error in units of scale from the geometric tail is
-- bounded by 2*scale*n^2 / (n^177*(n^2-1)). There are also 88 floor errors.
theorem tails : 2*scale*5^2 < 5^177*(5^2-1) ∧
                2*scale*7^2 < 7^177*(7^2-1) := by decide +kernel

def L2 : Nat := lower 7 + lower 5
def H2 : Nat := L2 + 178
def L3 : Nat := lower 7 + 2*lower 5
def H3 : Nat := L3 + 267

def sides (p q u v r s : Nat) : Prop :=
  r = p+u ∧ s = q+v ∧ 0 < q ∧ 0 < v ∧ 19*q < 12*p ∧ 5*p < 8*q ∧
  19*v < 12*u ∧ 5*u < 8*v ∧ 1024 ≤ p ∧ 6*p+17 < r ∧ r < p^2 ∧
  (p+q)%3 ≠ 0 ∧ (r+s)%3 = 0

def small (p q u v : Nat) : Prop :=
  let r := p+u
  let s := q+v
  sides p q u v r s ∧ p*v = q*u+1 ∧ 6*p+17+103768466996 = r ∧
  u*H2 < v*L3 ∧ 2*s*(s*H3)+scale < 2*s*(r*L2) ∧ s*(r*H2) < 2*scale+s*(s*L3)

def large (p q u v : Nat) : Prop :=
  let r := p+u
  let s := q+v
  sides p q u v r s ∧ q*u = p*v+1 ∧ 6*p+17+10^49 < r ∧
  v*H3 < u*L2 ∧
  -- Natural logarithms in the statement. The narrower interval printed
  -- in section 4 is false here. It works for division by log 2.
  10^10*s*(r*H2)+6585547366*scale < 10^10*s*(s*L3) ∧
  10^10*s*(s*H3) < 6585547367*scale+10^10*s*(r*L2) ∧
  100*s*(r*H2)+95*H2 < 100*s*(s*L3) ∧
  100*s*(s*H3) < 96*L2+100*s*(r*L2)

theorem slope1 : small 217976794617 137528045312 1193652440098 753110839881 := by
  unfold small sides
  decide +kernel

theorem slope2 : large
  2457612485764860659689096693368334799470374920545
  1550580840017760484596044169668976645517675504708
  45173046105403400676705289194633962382913581355447
  28501018847354252707686303092101337128713039628155 := by
  unfold large sides
  decide +kernel

-- A closed board sa+rb ≤ H. Delete exactly the indicated last points
-- on rows j and s+j. Work in absolute colours a-b modulo 3 throughout.
def board (r s i j l u : Nat) : Int :=
  let H := s*(r+i) + r*j
  let row := fun b =>
    (H-r*b)/s + 1 - (if b = j then 1-l else 0) - (if b = s+j then 1-u else 0)
  let gamma :=
    if row 0 = row 1 + 2 then (row 0-1)%3
    else if row 0 = row 1 + 1 ∧ row 1 = row 2 + 2 ∧ row 2 = row 3 + 2
      then row 0%3 else 3
  let count := fun c : Nat =>
    let total := (List.range (H/r+1)).foldl
      (fun acc b => acc + (row b + 2 - (c+b)%3)/3) 0
    (Int.ofNat total) - (if c = gamma then 1 else 0)
  min (count 0) (min (count 1) (count 2))

def score (r s : Nat) : Int :=
  (List.range 25).foldl (fun z t =>
    let i := t/5
    let j := t%5
    let g := board r s i j
    z + (g 1 1 + g 0 0 - g 1 0 - g 0 1) * 2^(4-i) * 3^(4-j)) 0

theorem window1 : score 46 29 = 236 := by decide +kernel
theorem window2 : score 35 22 = -318 := by decide +kernel
theorem margin :
    1296*(3*243+3*32+2*243) < 236*32*243 := by decide +kernel

-- Six cutoffs. Compute all costs, including the two extreme choices of z.
def cost (r z : Nat) := 2*z + z*(z-1) + (r-z)*(r-z-1)/2
def best (r : Nat) := (List.range (r+1)).foldl (fun a z => min a (cost r z)) 100
theorem costs : (List.range 7).map best = [0,0,1,3,5,8,12] := by decide +kernel

-- Clear 1000 * 250^3 * 253^2 in the lower bound relative to the third cutoff.
theorem surplus :
    (2*1000*250^5 + 8970*250^4*253 + 3725*250^3*253^2 : Nat) >
    20*250^2*253^3 + 5265*250*253^4 + 8765*253^5 + 10*250^3*253^2 := by
  decide +kernel

#print axioms tails
#print axioms slope1
#print axioms slope2
#print axioms window1
#print axioms window2
#print axioms margin
#print axioms costs
#print axioms surplus
end Audit
