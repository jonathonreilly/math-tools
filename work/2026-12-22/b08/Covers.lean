import Init

namespace Covers
set_option maxRecDepth 4000
set_option maxHeartbeats 2000000

/- Vertices are numbered starting at one as in the tables.
   Bit i of support v says that the block at position i contains v. -/
def support (v : Nat) : List (List Nat) → Nat
  | [] => 0
  | b :: bs => 2 * support v bs + (if b.contains v then 1 else 0)

/- A branch either takes the next vertex and intersects the support,
   or skips the vertex. Success at depth zero requires a common block. -/
def test : List Nat → Nat → Nat → Bool
  | [], k, mask => (k != 0) || (mask != 0)
  | s :: ss, k, mask =>
    if k == 0 then mask != 0 else
    test ss (k-1) (mask &&& s) && test ss k mask

def valid (n k count : Nat) (blocks : List (List Nat)) : Bool :=
  (blocks.length == count) &&
  blocks.all (fun b => b.length == k && b.eraseDups.length == k &&
    b.all (fun v => 1 ≤ v && v ≤ n)) &&
  test (((List.range n).map (· + 1)).map (fun v => support v blocks)) 4 (2^count - 1)

def c17 : List (List Nat) := [
  [3, 4, 7, 8, 11, 12, 15, 16, 17],
  [1, 2, 5, 6, 9, 10, 13, 14, 15],
  [3, 4, 5, 6, 11, 12, 13, 14, 16],
  [1, 2, 3, 4, 9, 10, 11, 12, 17],
  [1, 2, 7, 8, 9, 10, 15, 16, 17],
  [1, 3, 4, 6, 9, 11, 12, 14, 15],
  [1, 2, 3, 6, 9, 10, 11, 13, 16],
  [2, 4, 5, 6, 9, 11, 13, 14, 17],
  [5, 6, 7, 8, 13, 14, 15, 16, 17],
  [2, 3, 4, 5, 10, 11, 12, 13, 15],
  [1, 2, 4, 5, 9, 10, 12, 14, 16],
  [1, 3, 5, 6, 10, 12, 13, 14, 17],
  [1, 2, 3, 4, 5, 6, 15, 16, 17],
  [1, 5, 7, 8, 10, 11, 12, 14, 15],
  [3, 5, 7, 8, 9, 10, 12, 13, 16],
  [1, 4, 7, 8, 9, 12, 13, 14, 17],
  [3, 4, 9, 10, 13, 14, 15, 16, 17],
  [2, 6, 7, 8, 9, 11, 12, 13, 15],
  [1, 2, 3, 6, 7, 8, 12, 14, 16],
  [2, 4, 5, 6, 7, 8, 10, 12, 17],
  [1, 2, 11, 12, 13, 14, 15, 16, 17],
  [1, 3, 4, 6, 7, 8, 10, 13, 15],
  [4, 6, 7, 8, 9, 10, 11, 14, 16],
  [1, 3, 5, 6, 7, 8, 9, 11, 17],
  [5, 6, 9, 10, 11, 12, 15, 16, 17],
  [2, 3, 4, 5, 7, 8, 9, 14, 15],
  [1, 2, 4, 5, 7, 8, 11, 13, 16],
  [2, 3, 7, 8, 10, 11, 13, 14, 17]]

theorem upper17 : valid 17 9 28 c17 = true := by decide +kernel
#print axioms upper17

def c15 : List (List Nat) := [
  [1, 2, 3, 4, 5, 6, 7, 8],
  [1, 2, 3, 4, 6, 13, 14, 15],
  [1, 2, 3, 4, 9, 10, 11, 12],
  [1, 2, 3, 6, 7, 9, 12, 13],
  [1, 2, 5, 6, 9, 10, 13, 14],
  [1, 2, 5, 6, 11, 12, 14, 15],
  [1, 2, 7, 8, 9, 10, 12, 15],
  [1, 2, 7, 8, 11, 12, 13, 14],
  [1, 3, 4, 5, 6, 9, 10, 15],
  [1, 3, 4, 5, 7, 10, 12, 14],
  [1, 3, 5, 7, 9, 11, 13, 15],
  [1, 3, 6, 8, 9, 10, 11, 14],
  [1, 3, 6, 8, 10, 12, 13, 15],
  [1, 4, 5, 8, 9, 12, 13, 14],
  [1, 4, 5, 8, 10, 11, 14, 15],
  [1, 4, 6, 7, 9, 12, 14, 15],
  [1, 4, 6, 7, 10, 11, 13, 14],
  [2, 3, 5, 8, 9, 12, 14, 15],
  [2, 3, 5, 8, 10, 11, 13, 14],
  [2, 3, 6, 7, 10, 11, 14, 15],
  [2, 4, 5, 6, 7, 9, 11, 14],
  [2, 4, 5, 7, 10, 12, 13, 15],
  [2, 4, 6, 8, 9, 11, 13, 15],
  [2, 4, 6, 8, 10, 12, 13, 14],
  [3, 4, 5, 6, 11, 12, 13, 14],
  [3, 4, 7, 8, 9, 10, 13, 14],
  [3, 4, 7, 8, 11, 12, 14, 15],
  [3, 5, 6, 7, 8, 13, 14, 15],
  [3, 9, 10, 11, 12, 13, 14, 15],
  [5, 6, 7, 8, 9, 10, 11, 12]]

theorem upper15 : valid 15 8 30 c15 = true := by decide +kernel
#print axioms upper15

end Covers
