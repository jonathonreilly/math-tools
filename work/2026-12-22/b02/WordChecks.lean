import Init
namespace WordChecks
set_option maxRecDepth 8192
set_option maxHeartbeats 1200000

def pal (s : List Char) : Bool := s == s.reverse

/- For prefix size i+1, past[k] is the optimal cost before a suffix of length k+1.
   The sentinel i+2 loses to the one-letter extension. -/
def row (s : List Char) (bound : Nat) : List Nat :=
  ((List.range s.length).foldl (fun (past : List Nat) i =>
    let best := (List.range (min bound (i+1))).foldl (fun acc k =>
      if pal ((s.drop (i-k)).take (k+1)) then min acc ((past[k]?.getD (i+2))+1) else acc)
      (i+2)
    best :: past) [0]).reverse

def costs (s : List Char) := row s s.length
def high (d : List Nat) := d.foldl max 0
def cost (s : List Char) := (costs s).getLast?.getD 0

def block (b : String) (table : List Nat) : Bool :=
  let w := ((List.replicate 6 b.toList).flatten).take 33
  let d := row w 4
  b.toList.length == 6 &&
  (List.range 6).all (fun i => !(pal ((w.drop i).take 5)) && !(pal ((w.drop i).take 6))) &&
  d == table && high (d.take 24) ≤ 8 &&
  [24,25,26,27].all (fun i => d[i+6]?.getD 0 == d[i]?.getD 0 + 2)

def d1 := [0,1,2,1,2,2, 3,3,3,4,4,5, 4,5,5,5,6,6, 6,7,7,7,8,8, 8,9,9,9,10,10, 10,11,11,11]
def d2 := [0,1,1,2,2,2, 3,3,4,3,4,4, 4,5,5,5,6,6, 6,7,7,7,8,8, 8,9,9,9,10,10, 10,11,11,11]
def d3 := [0,1,2,2,1,2, 3,3,2,3,4,3, 4,4,5,5,5,6, 6,7,6,7,7,7, 8,8,8,9,9,9, 10,10,10,11]
def d4 := [0,1,2,1,2,2, 3,2,3,4,4,3, 4,5,4,5,5,6, 6,6,7,7,8,7, 8,8,8,9,9,9, 10,10,10,11]
theorem first : block "010110" d1 = true := by decide +kernel
theorem second : block "001101" d2 = true := by decide +kernel
theorem third : block "100101" d3 = true := by decide +kernel
theorem fourth : block "101100" d4 = true := by decide +kernel

def base (n : Nat) : Bool :=
  let j := 3*n-3
  let pair := if n%2 == 0 then [d1,d3] else [d2,d4]
  pair.all (fun d => high (d.take (j+1)) == n-1)

theorem initialMax : [5,6,7,8].all base = true := by decide +kernel

def witness (a b : String) (n : Nat) : Bool :=
  high ((costs a.toList).take a.toList.length) == n-1 &&
  high (costs b.toList) == n-1 && cost (a.toList.reverse ++ b.toList) == 2*n-1

theorem small :
    cost "0".toList = 1 ∧ costs "0010011".toList = [0,1,1,2,2,1,2,2] ∧
    cost "010011".toList = 3 ∧ witness "110100" "00101" 3 = true ∧
    witness "1001101001" "011001011" 4 = true := by decide +kernel
theorem endpoints :
    cost "ab".toList = 2 ∧ cost "abcbad".toList = 2 ∧ cost "cbad".toList = 4 ∧
    cost "abc".toList = 3 := by decide +kernel

#print axioms first
#print axioms second
#print axioms third
#print axioms fourth
#print axioms initialMax
#print axioms small
#print axioms endpoints
end WordChecks
