import Init
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

-- A separate check of the logical steps from the table in section 5 of 05752.
-- The four numbers are zero-prefix lengths. A zero shift orders in the
-- opposite direction. A positive shift moves the excess above the offset.
def leftHeight (x y q : Nat) : Nat :=
  if q = 0 then max x y else min x (y+q)
def rightHeight (x y q : Nat) : Nat :=
  if q = 0 then min x y else max y (x-q)

structure Heights where
  a : Nat
  b : Nat
  c : Nat
  d : Nat

def ac (q : Nat) (s : Heights) : Heights :=
  ⟨leftHeight s.a s.c q, s.b, rightHeight s.a s.c q, s.d⟩
def ad (q : Nat) (s : Heights) : Heights :=
  ⟨leftHeight s.a s.d q, s.b, s.c, rightHeight s.a s.d q⟩
def bd (q : Nat) (s : Heights) : Heights :=
  ⟨s.a, leftHeight s.b s.d q, s.c, rightHeight s.b s.d q⟩
def bc (q : Nat) (s : Heights) : Heights :=
  ⟨s.a, leftHeight s.b s.c q, rightHeight s.b s.c q, s.d⟩
def ab (q : Nat) (s : Heights) : Heights :=
  ⟨leftHeight s.a s.b q, rightHeight s.a s.b q, s.c, s.d⟩
def cd (q : Nat) (s : Heights) : Heights :=
  ⟨s.a, s.b, leftHeight s.c s.d q, rightHeight s.c s.d q⟩
def merge (s : Heights) : Heights :=
  s |> ad 12 |> cd 0 |> bc 0 |> ad 8 |> ac 4 |> bd 4
    |> ad 2 |> ad 0 |> bc 0 |> bc 2 |> cd 0 |> ab 0
    |> cd 1 |> ab 1 |> ac 1 |> bd 1 |> ad 1 |> bc 0
def correct (a b c d : Nat) : Bool :=
  let z := a+b+c+d
  let s := merge ⟨a,b,c,d⟩
  s.a == (z+3)/4 && s.b == (z+2)/4 && s.c == (z+1)/4 && s.d == z/4
def through (f : Nat → Bool) : Nat → Bool
  | 0 => f 0
  | n+1 => f (n+1) && through f n
def band (a : Nat) : Bool :=
  through (fun b => through (fun c => through (correct a b c) c) b) (min 12 a)
def test : Bool := through band 13

theorem band0 : band 0 = true := by decide +kernel
theorem band1 : band 1 = true := by decide +kernel
theorem band2 : band 2 = true := by decide +kernel
theorem band3 : band 3 = true := by decide +kernel
theorem band4 : band 4 = true := by decide +kernel
theorem band5 : band 5 = true := by decide +kernel
theorem band6 : band 6 = true := by decide +kernel
theorem band7 : band 7 = true := by decide +kernel
theorem band8 : band 8 = true := by decide +kernel
theorem band9 : band 9 = true := by decide +kernel
theorem band10 : band 10 = true := by decide +kernel
theorem band11 : band 11 = true := by decide +kernel
theorem band12 : band 12 = true := by decide +kernel
theorem band13 : band 13 = true := by decide +kernel
theorem logicalMerge : test = true := by
  simp only [test, through, Nat.reduceAdd, band0, band1, band2, band3, band4, band5, band6, band7, band8, band9, band10, band11, band12, band13, Bool.and_self]
#print axioms logicalMerge

theorem extractAt (f : Nat → Bool) (n : Nat) (h : through f n = true)
    (i : Nat) (hi : i ≤ n) : f i = true := by
  induction n with
  | zero =>
    have hz : i = 0 := by omega
    subst i
    exact h
  | succ n ih =>
    rw [through, Bool.and_eq_true] at h
    by_cases e : i = n + 1
    · exact e.symm ▸ h.1
    · exact ih h.2 (by omega)

theorem allHeights (a b c d : Nat) (ha : a ≤ 13) (hb : b ≤ 12)
    (hab : b ≤ a) (hbc : c ≤ b) (hcd : d ≤ c) : correct a b c d = true := by
  have first := extractAt band 13 logicalMerge a ha
  unfold band at first
  have second := extractAt _ _ first b (by omega)
  have third := extractAt _ _ second c hbc
  exact extractAt _ _ third d hcd
#print axioms allHeights
