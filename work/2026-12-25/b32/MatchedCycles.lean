/-
Local transfer stress test. Standard Lean prelude only.
"walk m n x" counts length n walks from x to zero modulo m.
There are two distinguishable holds and one step in each direction.
-/
namespace MatchedCycles

def walk (m : Int) : Nat → Int → Nat
  | 0, x => if m ∣ x then 1 else 0
  | n+1, x => walk m n (x-1) + 2 * walk m n x + walk m n (x+1)

theorem noWrap {m x : Int} (h : -m < x) (k : x < m) :
    (m ∣ x) ↔ x = 0 := by
  constructor
  · rintro ⟨j, rfl⟩
    by_cases j0 : j = 0
    · simp [j0]
    have mp : 0 < m := by omega
    by_cases jp : 0 < j
    · have t := Int.mul_le_mul_of_nonneg_left (show 1 ≤ j by omega) (Int.le_of_lt mp)
      omega
    · have t := Int.mul_le_mul_of_nonneg_left (show j ≤ -1 by omega) (Int.le_of_lt mp)
      omega
  · intro h0
    simp [h0]

theorem shortReturn (m : Int) (n : Nat) (x : Int)
    (lo : -m + ↑n < x) (hi : x + ↑n < m) :
    walk (2*m) n x = walk m n x := by
  induction n generalizing x with
  | zero =>
    have a : (m ∣ x) ↔ x = 0 := noWrap (by omega) (by omega)
    have b : (2*m ∣ x) ↔ x = 0 := noWrap (by omega) (by omega)
    simp only [walk, a, b]
  | succ n ih =>
    simp only [walk]
    rw [ih (x-1) (by omega) (by omega),
      ih x (by omega) (by omega), ih (x+1) (by omega) (by omega)]

-- A choice of any two shares and the hidden class fixes the last share.
theorem share (a b h : Int) :
    ∃ c : Int, 0 ≤ c ∧ c < 8 ∧ (a + b + c) % 8 = h % 8 ∧
      ∀ c' : Int, 0 ≤ c' → c' < 8 → (a + b + c') % 8 = h % 8 → c' = c := by
  refine ⟨(h-a-b)%8, by omega, by omega, by omega, ?_⟩
  intro c' h₁ h₂ h₃
  omega

-- An even circulant row on eight points is (a,b,c,d,e,d,c,b).
structure Row where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat

def sq (v : Row) : Row :=
  let ⟨a,b,c,d,e⟩ := v
  ⟨a*a + 2*(b*b+c*c+d*d) + e*e, 2*(a*b+b*c+c*d+d*e),
   b*b+d*d+2*(a*c+b*d+c*e), 2*(a*d+b*c+b*e+c*d), 2*(a*e+2*b*d+c*c)⟩

def row (v : Row) (i : Nat) : Nat :=
  match i % 8 with
  | 0 => v.a
  | 1 | 7 => v.b
  | 2 | 6 => v.c
  | 3 | 5 => v.d
  | _ => v.e

def conv (v : Row) (k : Nat) : Nat :=
  let f := fun i => row v i * row v (k+8-i)
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

theorem squareRow (v : Row) (i : Nat) (h : i < 8) :
    row (sq v) i = conv v i := by
  obtain ⟨a,b,c,d,e⟩ := v
  have cases : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by omega
  rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [sq, conv, row] <;> grind

def powTwo : Nat → Row → Row
  | 0, v => v
  | k+1, v => sq (powTwo k v)

-- Multipliers 8 D² are left in the two matrices and cancel in the ratio.
def D : Nat := 256
def u : Nat := D*D - 1
def fast : Row := ⟨4*u+1, 2*u+1, 1, 1, 1⟩
def slow : Row := ⟨4*u+1, 1, 2*u+1, 1, 1⟩
def num (r : Row) : Nat := (8 * (powTwo 8 r).a)^2
def den (r : Row) : Nat := 8 * (powTwo 9 r).a

set_option maxRecDepth 4096 in
theorem fastBound : 0 < den fast ∧ den fast ≤ num fast ∧
    (3200 * D^3) * num fast < (3200 * D^3 + 1) * den fast := by
  decide +kernel

set_option maxRecDepth 4096 in
theorem slowBound : 0 < den slow ∧ 3 * den slow < 2 * num slow := by
  decide +kernel

#print axioms shortReturn
#print axioms share
#print axioms squareRow
#print axioms fastBound
#print axioms slowBound

end MatchedCycles
