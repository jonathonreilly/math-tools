import Std

namespace Loop

-- If every edge reports its own label, the last edge of a diagonal event
-- cannot report a function of the empty tuple when at least two labels occur.
theorem lastEdge (n : Nat) (hn : 2 ≤ n) :
    ¬ ∃ c : Nat, ∀ i : Nat, i < n → i = c := by
  rintro ⟨c, h⟩
  have h0 := h 0 (by omega)
  have h1 := h 1 (by omega)
  omega

-- Products of two unnormalised alternating tensors.
def ep (i j : Bool) : Int := if i = j then 0 else if i then -1 else 1
abbrev Tensor := Bool → Bool → Bool → Bool → Int
def u : Tensor := fun i j k l => ep i j * ep k l
def v : Tensor := fun i j k l => ep i k * ep j l
def both (f : Bool → Int) : Int := f false + f true
def dot (a b : Tensor) : Int := both fun i => both fun j =>
  both fun k => both fun l => a i j k l * b i j k l

theorem gram : dot u u = 4 ∧ dot v v = 4 ∧ dot u v = 2 := by decide

-- Conjugation by a positive diagonal rescales twice the basis change
-- to an integral matrix. Entrywise absolute values commute with that scaling.
structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq

def sq (m : Mat) : Mat :=
  ⟨m.a*m.a + m.b*m.c, m.a*m.b + m.b*m.d,
   m.c*m.a + m.d*m.c, m.c*m.b + m.d*m.d⟩

def absMat (m : Mat) : Mat :=
  ⟨m.a.natAbs, m.b.natAbs, m.c.natAbs, m.d.natAbs⟩
def tr (m : Mat) := m.a + m.d
def h : Mat := ⟨1, 3, 1, -1⟩
theorem fourSteps : sq h = ⟨4, 0, 0, 4⟩ ∧
    tr (sq (sq h)) = 2 * 2^4 ∧ 2 * tr (sq (sq (absMat h))) = 7 * 2^4 := by decide

#print axioms lastEdge
#print axioms gram
#print axioms fourSteps

end Loop
