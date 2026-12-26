import Init
set_option maxHeartbeats 4000000

-- Khan, Lemma 3.4. A parity word has bits (x0,x1,x2,x3), x0 most significant.
def axis (x : Nat) : Nat :=
  [0,1,3,3,2,1,2,0,0,2,1,2,3,3,1,0][x]?.getD 4
def flipAxis (x i : Nat) : Nat := x ^^^ (2 ^ (3-i))
def selected (x i : Nat) : Nat := if axis x = i then 1 else 0
def boundaryCount (x i j : Nat) : Nat :=
  selected x i + selected x j + selected (flipAxis x j) i + selected (flipAxis x i) j

theorem lines : ∀ x : Fin 16, axis x.val < 4 ∧
    axis (flipAxis x.val (axis x.val)) = axis x.val := by decide
theorem oneOfFour : ∀ x : Fin 16, ∀ i j : Fin 4,
    i.val < j.val → boundaryCount x.val i.val j.val = 1 := by decide

-- Checking the two nonconstant twist evaluations on the changed basis.
-- Coordinates are coefficients in (u,v,z). In mod 2, minus equals plus.
def pairing (m k l : Nat) (a b c d e f : Nat) : Nat :=
  (m*(b*f+c*e) + k*(a*e+b*d) + l*(a*f+c*d)) % 2
theorem twist : ∀ m k l h : Fin 2,
    pairing m k l 2 1 h 0 0 1 = m.val ∧
    pairing m k l 1 0 0 2 1 h = (k.val+h.val*l.val)%2 ∧
    pairing m k l 1 0 0 0 0 1 = l.val := by decide
#print axioms lines
#print axioms oneOfFour
#print axioms twist
