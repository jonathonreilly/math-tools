import Std
open Std Lean.Grind

-- Rows record the constant, the single-left-sign, and the single-right-sign
-- terms after freezing all signs except the two being tested.
structure Row (R : Type) where
  a : R
  b : R
  c : R

section
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

def pass (e v : R) : Nat := if -e ≤ v ∧ v ≤ e then 1 else 0

def wins (e d : R) (r : Row R) : Nat :=
  pass e (r.a+r.b+r.c+d) + pass e (r.a+r.b-r.c-d) +
  pass e (r.a-r.b+r.c-d) + pass e (r.a-r.b-r.c+d)

theorem four_good (e d : R) (r : Row R) (h : 3 < wins e d r) :
    -e ≤ d ∧ d ≤ e := by
  unfold wins pass at h
  split at h <;> split at h <;> split at h <;> split at h <;> try omega
  grind

def totalWins (e d : R) : List (Row R) → Nat
  | [] => 0
  | r :: rs => wins e d r + totalWins e d rs

theorem extract_coefficient (e d : R) (rows : List (Row R))
    (h : 3 * rows.length < totalWins e d rows) : -e ≤ d ∧ d ≤ e := by
  induction rows with
  | nil => simp [totalWins] at h
  | cons r rs ih =>
    rw [List.length_cons, totalWins] at h
    by_cases good : 3 < wins e d r
    · exact four_good e d r good
    · apply ih
      omega

-- With one sign, PSD gives two nonnegative values b+d±c with b≥0.
theorem diagonal_pair (e d b c : R) (hb : 0 ≤ b)
    (h : 1 < pass e (b+d+c) + pass e (b+d-c)) : d ≤ e := by
  unfold pass at h
  split at h <;> split at h <;> try omega
  grind
end

-- (s1+s2)(t1+t2), with s2,t2 frozen in each of the four ways.
def signs2 : List (Row Int) :=
  [⟨1,1,1⟩, ⟨-1,-1,1⟩, ⟨-1,1,-1⟩, ⟨1,-1,-1⟩]

theorem threshold_tight :
    totalWins 0 1 signs2 = 3 * signs2.length ∧ (0 : Int) < 1 ∧
    (pass (0:Int) (2+2) + pass (0:Int) (2-2) = 1) := by
  decide +kernel
#print axioms extract_coefficient
#print axioms diagonal_pair
#print axioms threshold_tight
