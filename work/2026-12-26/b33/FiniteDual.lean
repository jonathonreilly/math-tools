import Std

/- Independent integer checks for the truncated two-atom test.
   Scale each summand by Q before rounding. Every division in the
   lower bound rounds down. Upper summands include one unit extra.
   The real-variable implications are proved separately in the note. -/
namespace FiniteDual
set_option maxHeartbeats 1500000
set_option maxRecDepth 5000

def Q : Nat := 100000000
def D : Nat := 10000
def h (k : Nat) := 2*k+1
def num (k : Nat) := 2081*(h k)^2 + 686*64
def den (k : Nat) := 1000*((h k)^2+64)

def sumTo (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => f n + sumTo f n

def headLB (x : Nat) :=
  sumTo (fun k => (Q*64*num k*D^2)/(den k*((h k)^2*D^2+4*x^2))) 64
def tailLB (x : Nat) :=
  (Q*16*2081*63*(16384*D^2-(65*D^2+4*x^2))) / (1000*4096*16384*D^2)
def lhs (x : Nat) := headLB x + tailLB x

def k12 (x : Nat) :=
  sumTo (fun k => (Q*15*h k*D^2)/((h k)^2*D^2+4*x^2)) 12

-- 10! times the even Taylor polynomial through order 10,
-- with z = (157*x)/(50*D), clearing denominators.
def cosNum (x : Nat) :=
  let a := 157*x
  let b := 50*D
  3628800*b^10 + 1814400*a^2*b^8 + 151200*a^4*b^6 +
    5040*a^6*b^4 + 90*a^8*b^2 + a^10

def rhs (x : Nat) :=
  k12 x + 12 + 1 + (Q*2947*3628800*(50*D)^10)/(100*cosNum x)

def costUB :=
  sumTo (fun k => 1 + (Q*8*(num k)^2)/((h k)^2*(den k)^2)) 64 +
  1 + (Q*2*2081^2*63)/(1000^2*4096)

theorem constants :
    (20*355*100*Q < 113*(2947*Q+100*k12 0)) ∧
    (100*113*k12 0 > 355*(100*costUB+371*Q)) ∧
    (400*lhs (20*D) > 541*Q) := by decide +kernel
#print axioms constants

def chain (stop : Nat) : Nat → List Nat → Bool
  | x, [] => x == stop
  | x, y :: rest => decide (x < y) && decide (rhs x < lhs y) && chain stop y rest

theorem box00 : chain 781 0 [195, 292, 341, 390, 438, 487, 536, 585, 634, 683, 732, 781] = true := by decide +kernel
#print axioms box00
theorem box01 : chain 1562 781 [829, 878, 927, 976, 1024, 1073, 1122, 1171, 1268, 1366, 1464, 1562] = true := by decide +kernel
#print axioms box01
theorem box02 : chain 2929 1562 [1659, 1757, 1854, 1952, 2049, 2147, 2245, 2343, 2440, 2538, 2734, 2929] = true := by decide +kernel
#print axioms box02
theorem box03 : chain 6250 2929 [3125, 3320, 3515, 3710, 3906, 4101, 4296, 4687, 5077, 5468, 5859, 6250] = true := by decide +kernel
#print axioms box03
theorem box04 : chain 20312 6250 [7031, 7812, 8593, 9375, 10156, 10937, 12500, 14062, 15625, 17187, 18750, 20312] = true := by decide +kernel
#print axioms box04
theorem box05 : chain 27734 20312 [21093, 21875, 22656, 23437, 24218, 25000, 25781, 26171, 26562, 26952, 27343, 27734] = true := by decide +kernel
#print axioms box05
theorem box06 : chain 30663 27734 [28125, 28515, 28906, 29101, 29296, 29491, 29687, 29882, 30077, 30272, 30468, 30663] = true := by decide +kernel
#print axioms box06
theorem box07 : chain 32323 30663 [30859, 31054, 31250, 31445, 31640, 31737, 31835, 31933, 32031, 32128, 32226, 32323] = true := by decide +kernel
#print axioms box07
theorem box08 : chain 33495 32323 [32421, 32518, 32616, 32714, 32812, 32909, 33007, 33104, 33202, 33299, 33397, 33495] = true := by decide +kernel
#print axioms box08
theorem box09 : chain 34179 33495 [33593, 33690, 33739, 33788, 33837, 33886, 33935, 33984, 34032, 34081, 34130, 34179] = true := by decide +kernel
#print axioms box09
theorem box10 : chain 34765 34179 [34228, 34277, 34326, 34375, 34423, 34472, 34521, 34570, 34618, 34667, 34716, 34765] = true := by decide +kernel
#print axioms box10
theorem box11 : chain 35351 34765 [34813, 34862, 34911, 34960, 35009, 35058, 35107, 35156, 35204, 35253, 35302, 35351] = true := by decide +kernel
#print axioms box11
theorem box12 : chain 35937 35351 [35399, 35448, 35497, 35546, 35594, 35643, 35692, 35741, 35790, 35839, 35888, 35937] = true := by decide +kernel
#print axioms box12
theorem box13 : chain 36522 35937 [35985, 36034, 36083, 36132, 36180, 36229, 36278, 36327, 36375, 36424, 36473, 36522] = true := by decide +kernel
#print axioms box13
theorem box14 : chain 37109 36522 [36571, 36620, 36669, 36718, 36766, 36815, 36864, 36913, 36962, 37011, 37060, 37109] = true := by decide +kernel
#print axioms box14
theorem box15 : chain 37695 37109 [37157, 37206, 37255, 37304, 37353, 37402, 37451, 37500, 37548, 37597, 37646, 37695] = true := by decide +kernel
#print axioms box15
theorem box16 : chain 38281 37695 [37743, 37792, 37841, 37890, 37938, 37987, 38036, 38085, 38134, 38183, 38232, 38281] = true := by decide +kernel
#print axioms box16
theorem box17 : chain 39062 38281 [38329, 38378, 38427, 38476, 38524, 38573, 38622, 38671, 38768, 38866, 38964, 39062] = true := by decide +kernel
#print axioms box17
theorem box18 : chain 40234 39062 [39159, 39257, 39354, 39452, 39549, 39647, 39745, 39843, 39940, 40038, 40136, 40234] = true := by decide +kernel
#print axioms box18
theorem box19 : chain 41991 40234 [40331, 40429, 40527, 40625, 40722, 40820, 41015, 41210, 41406, 41601, 41796, 41991] = true := by decide +kernel
#print axioms box19
theorem box20 : chain 45312 41991 [42187, 42382, 42577, 42772, 42968, 43163, 43359, 43750, 44140, 44531, 44921, 45312] = true := by decide +kernel
#print axioms box20
theorem box21 : chain 54687 45312 [45702, 46093, 46484, 46875, 47656, 48437, 49218, 50000, 50781, 51562, 53125, 54687] = true := by decide +kernel
#print axioms box21
theorem box22 : chain 150000 54687 [56250, 57812, 59375, 62500, 65625, 68750, 75000, 81250, 87500, 100000, 125000, 150000] = true := by decide +kernel
#print axioms box22
theorem box23 : chain 200000 150000 [200000] = true := by decide +kernel
#print axioms box23
end FiniteDual
