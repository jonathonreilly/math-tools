import Init

namespace Block
-- 0 and 1 are the shared terminals. Each offset starts at x, x1, x2, y, y1, y2.
abbrev Edge := Nat × Nat
def branch (i : Nat) : List Edge :=
  [(0,i),(i,i+4),(i,i+5),(1,i+3),(i+1,i+3),(i+2,i+3),
   (i+1,i+4),(i+1,i+5),(i+2,i+4),(i+2,i+5)]
def edges := branch 2 ++ branch 8
-- Each entry in a piece is an edge index. Starting at a root, each edge
-- must attach to the vertices reached so far. Thus each prefix stays connected.
def grow (seen : List Nat) : List Nat → Bool
  | [] => true
  | i::is =>
    match edges[i]? with
    | none => false
    | some (a,b) => (seen.contains a || seen.contains b) && grow (a::b::seen) is

def arc (k l : Nat) (u v : List Nat) (pieces : List (Nat × List Nat)) : Bool :=
  k < 6 && l < 6 && u.length == k && v.length + l == 5 &&
  grow [0] u && grow [1] v &&
  pieces.all (fun p => p.2.length == 6 && grow [p.1] p.2) &&
  (List.range edges.length).all (fun i => (u ++ v ++ pieces.flatMap Prod.snd).count i == 1)

def step03 := arc 0 3 [] [3,13]
  [(0,[0,1,2,10,11,12]),(5,[4,5,6,7,8,9]),(11,[14,15,16,17,18,19])]
def step30 := arc 3 0 [0,1,2] [3,13,14,15,16]
  [(5,[4,5,6,7,8,9]),(0,[10,11,12,17,18,19])]
theorem witnesses : edges.length = 20 ∧ step03 = true ∧ step30 = true := by decide +kernel
#print axioms witnesses
end Block

namespace Grades
-- Column order is -1, 0, 1. The floor b is an extra candidate in every row.
def budget (l c r b : Int) := max (max (l+1) c) (max (r-1) (b+1))
theorem invariant (l c r b L C R : Int)
    (hl : L ≤ max (max (c-1) (l-1)) (max (r-3) b))
    (hc : C ≤ max (max c (l+1)) (max (r-1) b))
    (hr : R ≤ max (max (l+1) (c+1)) (max (r-1) b)) :
    budget L C R b ≤ budget l c r b := by
  let m := budget l c r b
  have ht : max (l+1) c ≤ m := Int.le_max_left _ _
  have hb : max (r-1) (b+1) ≤ m := Int.le_max_right _ _
  have u : l+1 ≤ m := Int.le_trans (Int.le_max_left _ _) ht
  have v : c ≤ m := Int.le_trans (Int.le_max_right _ _) ht
  have w : r-1 ≤ m := Int.le_trans (Int.le_max_left _ _) hb
  have z : b+1 ≤ m := Int.le_trans (Int.le_max_right _ _) hb
  clear ht hb
  change max (max (L+1) C) (max (R-1) (b+1)) ≤ m
  apply Int.max_le.mpr
  constructor
  · apply Int.max_le.mpr
    constructor
    · clear hc hr
      omega
    · clear hl hr
      omega
  · apply Int.max_le.mpr
    constructor
    · clear hl hc
      omega
    · exact z
#print axioms invariant
end Grades
