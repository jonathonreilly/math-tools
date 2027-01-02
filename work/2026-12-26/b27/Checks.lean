import Std

-- First column group of the ancillary mask table, with output still transposed.
def atMasks : List (Nat × Nat × Nat) := [
  (0x4, 0x100, 0x13),
  (0x64, 0x890, 0x1002),
  (0x54, 0x405, 0x102),
  (0x44, 0xd95, 0x2),
  (0x1, 0x1, 0x105),
  (0x101, 0x39b, 0x4),
  (0x501, 0x302, 0x14),
  (0x367, 0x90, 0x1000),
  (0x3002, 0x45, 0x108),
  (0x6002, 0x320, 0x18),
  (0x2002, 0x375, 0x8),
  (0x3057, 0x5, 0x100),
  (0x6507, 0x300, 0x10),
  (0x1000, 0x3046, 0xc08),
  (0x9008, 0x3002, 0xcd8),
  (0x8008, 0x7402, 0xca8),
  (0x301, 0x98, 0x1004),
  (0x9a08, 0x3000, 0x84d0),
  (0xa08, 0x3020, 0xc0d4),
  (0x808, 0xb820, 0xc064),
  (0x20, 0x58c0, 0xa002),
  (0xa8, 0x5040, 0xab02),
  (0xc008, 0x5400, 0xba8),
  (0xc058, 0x400, 0x320),
  (0x4828, 0x5820, 0x8020),
  (0x400, 0x9a02, 0x64),
  (0x88, 0xd048, 0xa602),
  (0x98, 0x9008, 0x7602),
  (0x6a08, 0x20, 0x8090),
  (0xc0a8, 0x5000, 0x8b20),
  (0x8, 0x1000, 0x7bdf),
  (0xc08, 0x9800, 0x7064),
  (0x1110, 0xe, 0x400),
  (0x30a8, 0x40, 0x8900),
  (0x8880, 0xe000, 0x8420),
  (0xc68, 0x800, 0x3020),
  (0x4440, 0xe00, 0x20),
  (0x2220, 0xe0, 0x8000),
  (0x2, 0x10, 0x1009),
  (0xc98, 0x9000, 0x7420),
  (0x4000, 0x5620, 0xa8),
  (0x10, 0x940c, 0x602),
  (0x398, 0x8, 0x5400),
  (0x1288, 0x3048, 0x8400),
  (0x200, 0x30a8, 0xc004),
  (0x8418, 0x9402, 0x420),
  (0x9508, 0x2, 0x450)]

def activeAt (m : Nat × Nat × Nat) (r : Nat) : Bool :=
  let i := r / 256
  let j := (r / 16) % 16
  let k := r % 16
  m.1.testBit i && m.2.1.testBit j && m.2.2.testBit (4*(k%4)+k/4)
def zeroAt (r : Nat) : Bool :=
  let i := r / 256
  let j := (r / 16) % 16
  let k := r % 16
  !(i % 4 == j / 4 && k == 4*(i/4)+j%4)

-- The two columns are ordered according to the signs of the nine powers.
def pairs : List (Nat × Nat × Nat) :=
  [(981,15,19),(1002,26,15),(1023,19,26),(2026,34,26),(2047,26,34),
   (3029,19,34),(3071,34,19),(4053,34,15),(4074,15,34)]
def validPair (e : Nat × Nat × Nat) : Bool :=
  let (r,t,u) := e
  let act := (atMasks.zipIdx.filter (fun m => activeAt m.1 r)).map Prod.snd
  zeroAt r && act == [min t u, max t u]
def variables (r t : Nat) : List Nat :=
  [48*t+r/256,48*t+16+(r/16)%16,48*t+32+r%16]
def place (v : Nat) : List Nat → List Nat
  | [] => [v]
  | x :: xs => if v ≤ x then v :: x :: xs else x :: place v xs

def sides (flip : Bool) : List Nat :=
  (pairs.flatMap fun (r,t,u) => variables r (if flip then u else t)).foldr place []

set_option maxRecDepth 8192
set_option maxHeartbeats 1800000
theorem supportCheck : atMasks.length = 47 ∧ pairs.all validPair = true := by decide
theorem oddCancellation : pairs.length % 2 = 1 ∧ sides true = sides false := by decide

-- Clear the denominator in 60 x/(1-x) ≤ 1/100 for x = 1/8000.
theorem fourAxisBudget : 60 * 100 ≤ 8000 - 1 := by decide
-- In units ξ²/(16 M²), the slab costs at most 1, the linear term saves 14,
-- and the quadratic term costs at most 4. All variables are cleared integers.
theorem insertionBudget (base linear quad scale : Int)
    (h : 0 < scale) (a : base ≤ scale) (b : 14 * scale ≤ linear)
    (c : quad ≤ 4 * scale) : base - linear + quad < 0 := by omega

#print axioms supportCheck
#print axioms oddCancellation
#print axioms fourAxisBudget
#print axioms insertionBudget
