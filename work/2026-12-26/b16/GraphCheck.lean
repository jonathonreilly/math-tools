import Std
-- Table 2 transcribed independently of the next-hop certificate.
def rows : List (List Nat) :=
 [[1,2,11,22],[0,3,4,5],[0,6,7,8],[1,9,37,39],[1,10,33,35],
  [1,6,21,32],[2,5,20,31],[2,9,34,36],[2,10,38,40],[3,7,16,28],
  [4,8,17,27],[0,12,13,22],[11,14,15,16],[11,17,18,19],[12,31,33,38],
  [12,20,35,40],[9,12,21,27],[10,13,20,28],[13,21,36,37],[13,32,34,39],
  [6,15,17,25],[5,16,18,30],[0,11,23,24],[22,25,26,27],[22,28,29,30],
  [20,23,34,37],[23,31,36,39],[10,16,23,32],[9,17,24,31],[24,32,35,38],
  [21,24,33,40],[6,14,26,28],[5,19,27,29],[4,14,30,34],[7,19,25,33],
  [4,15,29,36],[7,18,26,35],[3,18,25,38],[8,14,29,37],[3,19,26,40],[8,15,30,39]]
def nb (v : Nat) : List Nat := rows[v]?.getD []
def sane (v : Nat) : Bool :=
  (nb v).length == 4 && (nb v).eraseDups.length == 4 &&
  (nb v).all (fun w => w < 41 && w != v && (nb w).contains v)
def reach : Nat → Nat → Nat → Bool
  | 0, v, w => v == w
  | k+1, v, w => v == w || (nb v).any (fun u => reach k u w)
set_option maxRecDepth 4096
set_option maxHeartbeats 1400000
theorem saneRows : rows.length = 41 ∧ (List.range 41).all sane = true := by decide +kernel
theorem allReach : (List.range 41).all (fun v => (List.range 41).all (reach 3 v)) = true := by decide +kernel
#print axioms saneRows
#print axioms allReach
