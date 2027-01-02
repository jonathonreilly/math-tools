import Std
-- Ordinates and integral column offsets from Table 1. The drift is applied
-- whenever the index crosses the end of this finite list.
abbrev Point := Int × Int
def cols13 : List Point :=
 [(0,0),(-2,5),(0,10),(0,11),(2,7),(1,1),(1,3),(2,8),(3,6),(1,12),
  (1,4),(0,2),(0,9)]
def cols17 : List Point :=
 [(0,0),(1,6),(2,15),(1,7),(0,8),(0,2),(-2,14),(0,5),(-2,10),(0,3),
  (0,13),(-2,4),(-1,16),(0,1),(0,9),(-1,11),(1,12)]
def cols29 : List Point :=
 [(0,0),(-2,23),(-2,17),(-4,10),(-2,3),(-4,8),(-4,18),(-2,5),(-2,27),(0,9),
  (-2,19),(-1,1),(0,21),(-1,14),(-1,15),(-2,25),(-2,28),(-3,4),(-1,22),
  (-2,7),(-3,24),(-1,12),(-3,20),(-3,2),(-2,16),(-2,11),(-1,13),(0,26),(0,6)]
def loc (v : List Point) (w : Int) (i : Nat) : Point :=
  let p := v[i % v.length]?.getD (0,0)
  (p.1 + w * (i / v.length : Nat), p.2)
def code (m : Nat) (p q : Point) : Nat :=
  let x := q.1 - p.1
  let y := (q.2 - p.2) % (m : Int)
  let dy := if x < 0 ∨ (x = 0 ∧ 2*y > m) then ((m : Int) - y) % m else y
  x.natAbs * m + dy.toNat
def insertN (v : Nat) : List Nat → List Nat
  | [] => [v]
  | x :: xs => if v ≤ x then v :: x :: xs else x :: insertN v xs
def validate (m : Nat) (v : List Point) (w : Int) (missing : List Nat) : Bool :=
  let r := List.range m
  let d := r.flatMap fun i =>
    [code m (loc v w i) (loc v w (i+1)), code m (loc v w i) (loc v w (i+2))]
  let expected := ((List.range (m/2)).map (· + 1)) ++ (r.map (m + ·)) ++ (r.map (2*m + ·))
  v.length == m && v.all (fun p => decide (p.2 ≥ 0)) &&
    ((v.map (fun p => p.2.toNat)).foldr insertN []) == r &&
    ((d ++ missing).foldr insertN []) == expected

set_option maxRecDepth 12000
set_option maxHeartbeats 2400000
def rest (m a : Nat) (extras : List Nat) : List Nat :=
  let tri := [0,a,m-a]
  ((tri ++ extras).map (m + ·)) ++
    ((tri ++ extras.map (fun x => 2*x%m)).map (2*m + ·))
theorem seed13 : validate 13 cols13 2 (rest 13 1 []) = true := by decide
theorem seed17 : validate 17 cols17 1 (rest 17 4 [1]) = true := by decide
theorem seed29 : validate 29 cols29 2 (rest 29 1 [4,10,17,27]) = true := by decide
#print axioms seed13
#print axioms seed17
#print axioms seed29
