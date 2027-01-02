import Std
noncomputable section
namespace Circle
def traceAt (i : Nat) := (259 ^ i + 259 ^ (60 - i)) % 4021
def key (j k i l : Nat) :=
  ((traceAt i + 4021 - traceAt l) * (360 / (j*j-k*k))) % 4021
def foldN (f : Nat → Nat) (xs : List Nat) : Nat :=
  List.rec (motive := fun _ => Nat) 0 (fun a _ acc => f a + acc) xs
def pairSum (xs ys : List Nat) (j k : Nat) (f : Nat → Nat) :=
  foldN (fun i => foldN (fun l => if i == l then 0 else f (key j k i l)) ys) xs
def total (xs : List (List Nat)) (f : Nat → Nat) :=
  foldN (fun j => foldN (fun k => pairSum (xs[j]?.getD []) (xs[k]?.getD []) j k f)
    (List.range j)) (List.range xs.length)
-- In each 12-bit lane the count is below 2048 (even the table total is).
-- Digit shifts turn the strict threshold test into a high bit.
-- Reduction modulo 4095 sums the flags, since 4096 = 1 mod 4095.
def ones : Nat := (2^(12*4021) - 1) / 4095
def above (n t : Nat) := ((n + (2047-t)*ones) &&& (2048*ones)) * 2 % 4095
def stats (xs : List (List Nat)) (limit : Nat) :=
  let n := total xs (fun i => 2^(12*i))
  (total xs (fun _ => 1), above n 0, decide (above n (limit-1) > 0), above n limit)
def U := List.range 31
def A := U.filter fun x => x % 2 == 0
def B := U.filter fun x => x % 2 == 1
def C := U.filter fun x => x % 4 == 0
def D := U.filter fun x => x % 4 == 2
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000
theorem check0 : stats [U,U] 6 = (930,428,true,0) := by decide +kernel
theorem check1 : stats [A,B,A,B] 5 = (1410,1030,true,0) := by decide +kernel
theorem check2 : stats [C,D,C,D] 3 = (368,254,true,0) := by decide +kernel
theorem check3 : stats [A,B] 2 = (240,236,true,0) := by decide +kernel
#print axioms check0
#print axioms check1
#print axioms check2
#print axioms check3
end Circle
end
