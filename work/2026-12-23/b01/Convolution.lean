import Std
noncomputable section
namespace Circular
-- Cyclic autocorrelations in the additive residue group, with one bit mask per level.
def step (a b : Nat) := ((259 + 259^59 % 4021) * b + 4021 - a) % 4021
def tracesAux (a b : Nat) : Nat → List Nat
  | 0 => []
  | n+1 => a :: tracesAux b (step a b) n
def traces := tracesAux 2 ((259 + 259^59) % 4021) 31
def part (m r : Nat) := (traces.zipIdx.filter fun p => p.2 % m == r).map Prod.fst
def poly (w : Nat) (xs : List Nat) : Nat :=
  List.rec (motive := fun _ => Nat) 0
    (fun a _ acc => 2^(11*((w*a) % 4021)) + acc) xs
def ringMod : Nat := 2^(11*4021)-1
def corr (w : Nat) (xs ys : List Nat) :=
  (poly (360/w) xs * poly (4021 - 360/w) ys) % ringMod
def alt (a b : List Nat) :=
  corr 1 b a + corr 4 a a + corr 3 a b + corr 9 b a + corr 8 b b + corr 5 b a
-- Delete the entire zero-difference coefficient.
def summary (n bound : Nat) :=
  let n' := n - n % 2048
  let unit := ringMod / 2047
  let excess := fun t => ((n' + (1023-t)*unit) &&& (1024*unit))
  (n' % 2047, (excess 0 * 2) % 2047, decide (excess (bound-1) ≠ 0), excess bound)
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000
theorem trCount : traces.eraseDups.length = 31 := by decide +kernel
theorem t0 : summary (corr 1 traces traces) 6 = (930,428,true,0) := by decide +kernel
theorem t1 : summary (alt (part 2 0) (part 2 1)) 5 = (1410,1030,true,0) := by decide +kernel
theorem t2 : summary (alt (part 4 0) (part 4 2)) 3 = (368,254,true,0) := by decide +kernel
theorem t3 : summary (corr 1 (part 2 1) (part 2 0)) 2 = (240,236,true,0) := by decide +kernel
#print axioms trCount
#print axioms t0
#print axioms t1
#print axioms t2
#print axioms t3
end Circular
end
