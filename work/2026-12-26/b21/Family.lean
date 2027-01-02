import Init
/- A separate five-state enumeration for the full marginal obstruction.
   Bits select 02,13,34 in place of 01,12,30. The other tails are fixed.
   At a root, its unused bit must be zero. -/
namespace Family
set_option maxRecDepth 8000
set_option maxHeartbeats 2600000
def x (m : Nat) := m%2
def y (m : Nat) := m/2%2
def z (m : Nat) := m/4%2
def dest (m : Nat) : Nat → Nat
  | 0 => 1 + x m
  | 1 => 2 + y m
  | 2 => 4
  | 3 => 4 * z m
  | _ => 1
def reach (r m i : Nat) : Nat → Bool
  | 0 => i == r
  | j+1 => i == r || reach r m (dest m i) j
def trees (r : Nat) := (List.range 8).filter fun m =>
  (r != 0 || x m == 0) && (r != 1 || y m == 0) && (r != 3 || z m == 0) &&
  (List.range 5).all (fun i => reach r m i 4)
theorem roots : (List.range 5).map trees =
    [[2], [0,1,4,5], [0,1,3,4,5], [2,3], [0,1,3,4,5,6,7]] := by decide +kernel

-- The three counts are at most four. No carries in base five.
def code (m : Nat) := x m + 5*y m + 25*z m
def families : List (Nat × Bool) :=
  (trees 0).flatMap fun a => (trees 1).flatMap fun b =>
  (trees 2).flatMap fun c => (trees 3).flatMap fun d =>
  (trees 4).map fun e =>
    (code a + code b + code c + code d + code e,
     decide (z b + y a + x e ≤ 1 + x b + y c + z c))
-- Encode counts in base 512. There are only 280 families, so no carry.
def pack (L : List (Nat × Bool)) := (L.map fun p => 512^p.1).sum
def digit (w k : Nat) := w / (512^k) % 512
def allCodes := List.range 125
def singles := allCodes.filter fun k => digit (pack families) k == 1
def failures := pack (families.filter fun p => !p.2)
theorem separation : families.length = 280 ∧
    (allCodes.filter fun k => digit (pack families) k != 0).length = 50 ∧
    singles.length = 12 ∧
    singles.all (fun k => digit failures k == 0) = true := by decide +kernel

-- Scale all rates on each binary row by a common denominator.
def weight (m : Nat) := (2 - x m)*(2 - y m)*(1 + z m)
def mass (r : Nat) := ((trees r).map weight).sum
def take (r : Nat) (f : Nat → Nat) :=
  ((trees r).map fun m => weight m * f m).sum
theorem separatorValue :
    let A := mass 1
    let B := mass 2
    let C := mass 4
    let pos := take 1 z * B*C + A*B*C + take 4 x * A*B
    let neg := take 1 x * B*C + (take 2 y + take 2 z) * A*C
    0 < A*B*C ∧ 1425*pos = 1438*A*B*C + 1425*neg := by decide +kernel
#print axioms roots
#print axioms separation
#print axioms separatorValue
end Family
