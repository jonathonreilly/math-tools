import Init

/- Outward enclosures for the finite arithmetic in the independent chord
   calculation. See verification.md for the real-variable implication.
   All closed inequalities are reduced by the kernel. -/
namespace Nesting
set_option maxRecDepth 8192
set_option maxHeartbeats 20000000

def sc : Nat := 10000000000000000
structure I where
  lo : Nat
  hi : Nat
  ok : Bool := true

def r (n : Nat) (d : Nat := 1) : I :=
  ⟨n*sc/d, (n*sc+d-1)/d, 0 < d⟩

def plus (x y : I) : I := ⟨x.lo+y.lo, x.hi+y.hi, x.ok && y.ok⟩
-- Truncated subtraction, the positive part of the real difference.
def diff (x y : I) : I := ⟨x.lo-y.hi, x.hi-y.lo, x.ok && y.ok⟩
def prod (x y : I) : I :=
  ⟨x.lo*y.lo/sc, (x.hi*y.hi+sc-1)/sc, x.ok && y.ok⟩
def quot (x y : I) : I :=
  ⟨x.lo*sc/y.hi, (x.hi*sc+y.lo-1)/y.lo, x.ok && y.ok && decide (0 < y.lo)⟩
def smaller (x y : I) : I := ⟨min x.lo y.lo, min x.hi y.hi, x.ok && y.ok⟩
instance : Add I := ⟨plus⟩
instance : Sub I := ⟨diff⟩
instance : Mul I := ⟨prod⟩
instance : Div I := ⟨quot⟩
def sq (x : I) := x*x
def cube (x : I) := x*x*x

-- No trust in Newton convergence. Verify the two enclosing squares.
def newton (n : Nat) : Nat → Nat
  | 0 => 10*sc
  | i+1 => let x := newton n i; (x + n/x)/2
def root (x : I) : I :=
  let a := newton (x.lo*sc) 12
  let b := newton (x.hi*sc) 12 + 1
  ⟨a,b,x.ok && decide (a*a ≤ x.lo*sc) && decide (x.hi*sc ≤ b*b)⟩
def piI : I := ⟨31415926535897900,31415926535898000,true⟩
def cutoff := root (r 48) / r 7
def ell := r 28 100
def lam := r 98 100
def base := r 1 - r 1 / piI
def rho (k : I) := (r 2*k)/(k + root (sq k + r 4/piI))
def beta (z : I) := root (r 1 - sq z)

-- arctan by adjacent Horner partial sums, for 0 ≤ x ≤ 1
def poly (x2 : I) (j : Nat) : Nat → I
  | 0 => r 1 (2*j+1)
  | i+1 => r 1 (2*j+1) - x2 * poly x2 (j+1) i
def atanI (x : I) : I :=
  let a := x * poly (sq x) 0 13
  let b := x * poly (sq x) 0 14
  ⟨a.lo,b.hi,a.ok && b.ok && decide (x.hi ≤ sc)⟩
def machin := r 16*atanI (r 1 5) - r 4*atanI (r 1 239)
theorem pi_bounds : (machin.ok && decide (piI.lo ≤ machin.lo) &&
    decide (machin.hi ≤ piI.hi)) = true := by decide +kernel

def asinI (z : I) :=
  let w := z / (r 1 + beta z)
  r 4 * atanI (w / (r 1 + root (r 1 + sq w)))
-- Zeroth, first, second moments of the nonnegative density W
def j0 (z : I) := r 1 - (lam * beta z + r 1 50 / beta z)
def j1 (z : I) := r 51 100 * asinI z - (r 49 100 * z * beta z + r 1 50 * z / beta z)
def j2 (z : I) :=
  let b := beta z
  lam * (r 2 * (r 1 - b) - sq z * b) / r 3 -
    r 1 50 * (sq z / b - r 2*(r 1 - b))

-- Integrate a lower chord of rho(X/h) from a to b, in point-slope form.
def piece (h a b : I) :=
  let mass := j0 b - j0 a
  let moment := (j1 b - j1 a) - a*mass
  let v := rho (a/h)
  v*mass + (rho (b/h) - v)*moment/(b-a)
def chordSum (h a b : I) (n : Nat) : Nat → I
  | 0 => r 0
  | i+1 =>
    let l := a + (b-a)*r i n
    let u := a + (b-a)*r (i+1) n
    chordSum h a b n i + piece h l u
def lastBranch (h : I) :=
  let a := h*base
  if a.hi < cutoff.lo then chordSum h a cutoff 12 12
  else ⟨0,0,a.ok && cutoff.ok && decide (cutoff.hi ≤ a.lo)⟩

def baselinePlusOne (h : I) :=
  let x := h/piI
  let y := smaller cutoff (h*base)
  lam*h/piI + ell*rho (r 1/h) + piI*j2 x/sq h +
    (j1 y - j1 x)/h + lastBranch h

def gain (h : I) :=
  let t := rho (r 1/h)
  let u := smaller base (r 96 100 / h)
  let p := u + r 2*h*t/piI - r 1
  let q := r 2 * root (piI + r 2 * sq h * t) / piI
  let c := smaller (r 134 1000 * cube h) (r 36 100)
  let w := r 2 * p / (r 1 + root (r 1 + r 6*c*sq q*p/ell))
  smaller (c * cube (r 21 100)) (ell * sq ((p-w)/q) + c*cube w)

-- Knots in hundredths. Interior K=12/5, exterior K=2/a^2.
def margin (l u : Nat) (inner : Bool) : I :=
  let a := r l 100
  let b := r u 100
  let addGain := fun h => baselinePlusOne h + if inner then gain h else r 0
  let lower := smaller (addGain a) (addGain b)
  let curvature := if inner then r 12 5 else r 2 / sq a
  lower - (r 1 + curvature*sq (b-a)/r 8)
def passes (l u : Nat) : Bool :=
  let m := margin l u (decide (102 ≤ l ∧ u ≤ 162))
  m.ok && decide (m.lo * 100000 ≥ 9 * sc)

#print axioms pi_bounds
theorem interval_64_74 : passes 64 74 = true := by decide +kernel
#print axioms interval_64_74
theorem interval_74_84 : passes 74 84 = true := by decide +kernel
#print axioms interval_74_84
theorem interval_84_92 : passes 84 92 = true := by decide +kernel
#print axioms interval_84_92
theorem interval_92_98 : passes 92 98 = true := by decide +kernel
#print axioms interval_92_98
theorem interval_98_102 : passes 98 102 = true := by decide +kernel
#print axioms interval_98_102
theorem interval_102_106 : passes 102 106 = true := by decide +kernel
#print axioms interval_102_106
theorem interval_106_110 : passes 106 110 = true := by decide +kernel
#print axioms interval_106_110
theorem interval_110_114 : passes 110 114 = true := by decide +kernel
#print axioms interval_110_114
theorem interval_114_118 : passes 114 118 = true := by decide +kernel
#print axioms interval_114_118
theorem interval_118_122 : passes 118 122 = true := by decide +kernel
#print axioms interval_118_122
theorem interval_122_126 : passes 122 126 = true := by decide +kernel
#print axioms interval_122_126
theorem interval_126_130 : passes 126 130 = true := by decide +kernel
#print axioms interval_126_130
theorem interval_130_134 : passes 130 134 = true := by decide +kernel
#print axioms interval_130_134
theorem interval_134_138 : passes 134 138 = true := by decide +kernel
#print axioms interval_134_138
theorem interval_138_142 : passes 138 142 = true := by decide +kernel
#print axioms interval_138_142
theorem interval_142_146 : passes 142 146 = true := by decide +kernel
#print axioms interval_142_146
theorem interval_146_150 : passes 146 150 = true := by decide +kernel
#print axioms interval_146_150
theorem interval_150_154 : passes 150 154 = true := by decide +kernel
#print axioms interval_150_154
theorem interval_154_158 : passes 154 158 = true := by decide +kernel
#print axioms interval_154_158
theorem interval_158_162 : passes 158 162 = true := by decide +kernel
#print axioms interval_158_162
theorem interval_162_170 : passes 162 170 = true := by decide +kernel
#print axioms interval_162_170
theorem interval_170_190 : passes 170 190 = true := by decide +kernel
#print axioms interval_170_190
theorem interval_190_225 : passes 190 225 = true := by decide +kernel
#print axioms interval_190_225
end Nesting
