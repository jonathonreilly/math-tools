import Init

/- All chain counts are coefficients at degree s. A clique with r fresh
   vertices has their incoming degrees 1,...,r and one old vertex of
   incoming degree a. Links from the old vertex use row a r; links into
   the b-th fresh vertex from previous fresh vertices use row b (b-1).
   See the library note for the symmetric function argument. -/
namespace Chain

def hit (i s : Nat) : Int := if i = s then 1 else 0

def row (a : Nat) : Nat → Nat → Int
  | 0, _ => 0
  | r+1, s => row a r s + (hit (a+r+1) s - hit (a+r+1) (s+1))

theorem row_sum (a r s : Nat) : row a r s = hit (a+r) s - hit a s := by
  induction r with
  | zero => simp [row]
  | succ r ih =>
    have h : hit (a+r+1) (s+1) = hit (a+r) s := by simp [hit]
    rw [row, ih, h, ← Nat.add_assoc]
    omega

def fresh : Nat → Nat → Int
  | 0, _ => 0
  | r+1, s => fresh r s + hit (r+1) s + row (r+1) r s

def odds : Nat → Nat → Int
  | 0, _ => 0
  | r+1, s => odds r s + hit (2*r+1) s

theorem fresh_sum (r s : Nat) : fresh r s = odds r s := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [fresh, ih, row_sum, odds, show r+1+r = 2*r+1 by omega]
    omega

def rest : Nat → List Nat → Nat → Int
  | _, [], _ => 0
  | a, r::rs, s => fresh r s + row a r s + rest r rs s

def score (rs : List Nat) (s : Nat) : Int := hit 0 s + rest 0 rs s

def adj : Nat → List Nat → Nat → Int
  | _, [], _ => 0
  | a, r::rs, s => hit (a+r) s + adj r rs s

def omitLast : List Nat → Nat → Int
  | [], _ => 0
  | [_], _ => 0
  | a::r::rs, s => hit a s + omitLast (r::rs) s

def bonus : List Nat → Nat → Int
  | [], _ => 0
  | r::rs, s => odds r s + bonus rs s

theorem decompose (a : Nat) (rs : List Nat) (s : Nat) :
    rest a rs s + omitLast (a::rs) s = bonus rs s + adj a rs s := by
  induction rs generalizing a with
  | nil => rfl
  | cons r rs ih =>
    rw [rest, fresh_sum, row_sum, omitLast, bonus, adj]
    have h := ih r
    omega

theorem chain (a b : Nat) (rs : List Nat) (s : Nat) :
    score (a::b::rs) s + omitLast (b::rs) s =
      bonus (a::b::rs) s + adj a (b::rs) s := by
  have h := decompose a (b::rs) s
  rw [omitLast] at h
  rw [score, rest, row_sum, Nat.zero_add, fresh_sum, bonus]
  omega

theorem odds_even (r t : Nat) : odds r (2*t) = 0 := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [odds, ih]
    simp [hit, show 2*r+1 ≠ 2*t by omega]

theorem odds_odd (r t : Nat) :
    odds r (2*t+1) = if t < r then 1 else 0 := by
  induction r with
  | zero => simp [odds]
  | succ r ih =>
    rw [odds, ih]
    unfold hit
    split <;> split <;> split <;> omega

theorem bonus_even (rs : List Nat) (t : Nat) : bonus rs (2*t) = 0 := by
  induction rs with
  | nil => rfl
  | cons r rs ih => simp [bonus, odds_even, ih]

theorem adj_pos (a : Nat) (rs : List Nat) (s : Nat) : 0 ≤ adj a rs s := by
  induction rs generalizing a with
  | nil => exact Int.le_refl 0
  | cons r rs ih =>
    rw [adj]
    have h := ih r
    unfold hit
    split <;> omega

theorem grant (r t : Nat) : hit r (2*t+1) ≤ odds r (2*t+1) := by
  rw [odds_odd]
  unfold hit
  split <;> split <;> omega

theorem covered (rs : List Nat) (t : Nat) :
    omitLast rs (2*t+1) ≤ bonus rs (2*t+1) := by
  induction rs with
  | nil => exact Int.le_refl 0
  | cons a rs ih =>
    rw [bonus]
    have h := grant a t
    cases rs with
    | nil => simp only [omitLast, bonus] at *; unfold hit at h; split at h <;> omega
    | cons b bs => rw [omitLast]; omega

theorem even_score (a b : Nat) (rs : List Nat) (t : Nat) :
    score (a::b::rs) (2*t) =
      adj a (b::rs) (2*t) - omitLast (b::rs) (2*t) := by
  have h := chain a b rs (2*t)
  rw [bonus_even] at h
  omega

theorem odd_score (a b : Nat) (rs : List Nat) (t : Nat) :
    0 ≤ score (a::b::rs) (2*t+1) := by
  have h := chain a b rs (2*t+1)
  have p := adj_pos a (b::rs) (2*t+1)
  have c := covered (a::b::rs) t
  rw [omitLast] at c
  unfold hit at c
  split at c <;> omega

theorem three (a c t : Nat) (ha : 0 < a) (hc : 0 < c) :
    score [a,2*t,c] (2*t) = -1 := by
  rw [even_score]
  have hl : a + 2*t ≠ 2*t := by omega
  have hr : 2*t + c ≠ 2*t := by omega
  simp [adj, omitLast, hit, hl, hr, show a ≠ 0 by omega, show c ≠ 0 by omega]

-- Independent small example: enumerate color words with contents
-- (4,1), (3,1,1), (3,2) and count actual strict ascents.
def asc (w : Nat → Nat) : Nat :=
  (if w 0 < w 1 then 1 else 0) +
  (if w 1 < w 2 then 1 else 0) +
  (if w 1 < w 3 then 1 else 0) +
  (if w 2 < w 3 then 1 else 0) +
  (if w 3 < w 4 then 1 else 0)

def word (i j k : Nat) (v : Nat) : Nat :=
  if v = i then 2 else if v = j then k else 1

def single : Int := ((List.range 5).map fun i => hit (asc (word i i 2)) 2).sum

def two (k : Nat) : Int :=
  ((List.range 5).map fun i => ((List.range 5).map fun j =>
    if (if k = 2 then i < j else i ≠ j) then hit (asc (word i j k)) 2 else 0).sum).sum

set_option maxHeartbeats 850000 in
theorem direct : single + two 3 - 2 * two 2 = -1 := by decide +kernel

#print axioms chain
#print axioms even_score
#print axioms odd_score
#print axioms three
#print axioms direct
end Chain
