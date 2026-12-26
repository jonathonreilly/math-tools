import Init

/- Ascending-edge test for the three Schur coefficients.
   A rare color means either a 2 or a 3 in a word otherwise filled with 1.
   The bridge from symmetric functions to rare-color counts is in the note. -/
namespace Ribbon

def hit (s d : Nat) : Int := if s = d then 1 else 0

-- For a pair of rare positions with total incoming degree s and
-- adjacency e, compare the two distinct-color orders to twice the tie.
theorem localCount (s d e : Nat) (edge : e = 0 ∨ e = 1) (valid : e ≤ s) :
    hit (s-e+e) d + hit (s-e) d - 2 * hit (s-e) d =
      if e = 1 then hit s d - hit s (d+1) else 0 := by
  unfold hit
  grind

-- Number of pairs 1 ≤ i < j ≤ top with i+j = target, one term per j.
def pairs : Nat → Nat → Nat
  | 0, _ => 0
  | j+1, t => pairs j t + if j+1 < t ∧ t < 2*(j+1) then 1 else 0

theorem pairs_closed (top t : Nat) :
    pairs top t = min top (t-1) - t/2 := by
  induction top with
  | zero => simp [pairs]
  | succ j ih =>
    rw [pairs, ih]
    split <;> omega

-- Each outer path has positive edge length. In the central clique the
-- incoming degrees are 1 (the entering vertex), then 1,...,m-1.
-- The left path starts with one 0→1 edge. The first right edge is
-- (m-1)→1. Every other path edge has degree sum 2.
def incoming (m l r d : Nat) : Int :=
  hit 0 d + (Int.ofNat (l+r)) * hit 1 d + (if 1 ≤ d ∧ d < m then 1 else 0)

def edgeSums (m l r t : Nat) : Int :=
  (pairs (m-1) t : Int) +
    (if 2 ≤ t ∧ t ≤ m then 1 else 0) +
    hit 1 t + hit m t + (Int.ofNat ((l-1)+(r-1))) * hit 2 t

theorem odd_clique (k l r : Nat) (hk : 2 ≤ k) (hl : 1 ≤ l) (hr : 1 ≤ r) :
    incoming (2*k+1) l r (2*k) +
    edgeSums (2*k+1) l r (2*k) -
    edgeSums (2*k+1) l r (2*k+1) = -1 := by
  unfold incoming edgeSums hit
  have h1 : 1 ≠ 2*k := by omega
  have h2 : 2 ≠ 2*k := by omega
  have h3 : 2 ≠ 2*k+1 := by omega
  have h4 : 1 ≤ 2*k ∧ 2*k < 2*k+1 := by omega
  have h5 : 2 ≤ 2*k ∧ 2*k ≤ 2*k+1 := by omega
  have h6 : 2 ≤ 2*k+1 ∧ 2*k+1 ≤ 2*k+1 := by omega
  simp only [pairs_closed, if_neg h1, if_neg h2, if_neg h3, if_pos h4, if_pos h5,
    if_pos h6, if_neg (show 0 ≠ 2*k by omega),
    if_neg (show 2*k+1 ≠ 2*k by omega), if_neg (show 1 ≠ 2*k+1 by omega),
    if_true, Int.mul_zero]
  omega

-- A second, direct computation on the two examples, from their area
-- sequences. Include each i→j with 0 < j-i ≤ area[i].
def edges (area : List Nat) : List (Nat × Nat) :=
  (List.range area.length).flatMap fun i =>
    (List.range area[i]!).map fun h => (i, i+h+1)

def incomingAt (es : List (Nat × Nat)) (v : Nat) : Nat :=
  (es.filter fun e => e.2 == v).length

def test (area : List Nat) (d : Nat) : Int :=
  let es := edges area
  let a := incomingAt es
  ((List.range (area.length+1)).map fun v => hit (a v) d).sum +
    (es.map fun e => hit (a e.1 + a e.2) d - hit (a e.1 + a e.2) (d+1)).sum

set_option maxHeartbeats 700000 in
theorem examples :
    test [1,4,3,2,1,1] 4 = -1 ∧ test [1,2,1,3,2,1,1] 2 = -1 := by
  decide +kernel

#print axioms localCount
#print axioms pairs_closed
#print axioms odd_clique
#print axioms examples
end Ribbon
