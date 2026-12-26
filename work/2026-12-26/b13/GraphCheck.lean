-- Direct finite walk check for the disputed pair in 2612.08018v1, introduction.
-- Vertices are increasing lists. No use of any distance formula.
abbrev V := List Nat
def circle : V := (List.range 14).map Nat.succ

def choose : Nat → V → List V
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => ((choose k xs).map (x :: ·)) ++ choose (k+1) xs

def stable (s : V) : Bool :=
  s.length == 6 && s.all (fun i => circle.contains i) &&
  (s.zip s.tail).all (fun ij => ij.1 + 1 < ij.2) &&
  !(s.contains 1 && s.contains 14)

def disjoint (s t : V) := s.all (fun i => !(t.contains i))
def neighbors (s : V) := (choose 6 (circle.filter (fun i => !(s.contains i)))).filter stable
def common (s t : V) := (neighbors s).any (fun x => disjoint x t)

def a : V := [1,3,5,7,9,12]
def b : V := [2,4,7,9,11,14]
def route : List V := [a,[2,4,6,8,10,14],[1,3,5,7,11,13],
                        [2,4,6,9,12,14],[1,3,5,8,10,13],b]

def atMostFour (s t : V) : Bool :=
  s == t || disjoint s t || common s t ||
  (neighbors s).any (fun x =>
    (neighbors t).any (fun y => disjoint x y || common x y))

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem walkFive : route.length = 6 ∧ route.head? = some a ∧
    route.getLast? = some b ∧ route.all stable = true ∧
    (route.zip route.tail).all (fun xy => disjoint xy.1 xy.2) = true := by
  decide +kernel
theorem excludeShort : atMostFour a b = false := by decide +kernel
#print axioms walkFive
#print axioms excludeShort
