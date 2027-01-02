-- Finite part of 2612.40199, Lemma 4.1. Only Lean core is used.
-- Number 59 represents the hole, otherwise coordinates are in 0,...,58.
namespace Seed
abbrev Row := List Nat
def X : Row := [1,0,58,34,25]
def Z : Row := [0,1,25,34,58]
def H : Row := [59,36,0,0,23]
def R : List Row := [[0,0,6,51,22], [0,0,5,31,34], [0,0,11,6,42]]
def C : List Nat := [2,3,5,6,7,9,13,15,16,18,20,23,25]
def rotations (u : Row) := (List.range 5).map fun j => u.drop j ++ u.take j
def neg (x : Nat) := (59-x)%59
def base : List Row :=
  rotations H ++
  (R.flatMap fun r => rotations r ++ rotations (r.map neg)) ++
  ((0 :: (C ++ C.map neg)).map fun x => List.replicate 5 x)
def get (u : Row) (i : Nat) := u[i]?.getD 60
def det (i j : Nat) :=
  (get X i * get Z j + 59*59 - get X j * get Z i) % 59
-- Alternating three-column minor. Its kernel on ordinary triples is
-- exactly the projected translation plane by the independent pair test.
def form (i j k : Nat) (r : Row) :=
  (det j k * get r i + det k i * get r j + det i j * get r k) % 59
def image (i j k : Nat) : List Nat :=
  (base.filter fun r => get r i < 59 && get r j < 59 && get r k < 59).map (form i j k)
def mask (l : List Nat) := l.foldl (fun bits x => bits ||| (1 <<< x)) (0 : Nat)
def check (i j k : Nat) : Bool :=
  let s := image i j k
  s.length == 59 && mask s == 2^59-1
theorem structureOK :
    (base.length == 62 &&
    base.all (fun r => r.length == 5 && r.all (· ≤ 59) && (r.count 59 ≤ 1)) &&
    (List.range 5).all (fun i =>
      (base.filter fun r => get r i == 59).length == 1 &&
      (List.range 5).all (fun j => i == j || det i j != 0))) = true := by decide +kernel
theorem projectionsOK :
    ((List.range 5).all fun i =>
      (List.range 5).all fun j =>
        (List.range 5).all fun k =>
          !(decide (i < j ∧ j < k)) || check i j k) = true := by decide +kernel
#print axioms structureOK
#print axioms projectionsOK
end Seed
