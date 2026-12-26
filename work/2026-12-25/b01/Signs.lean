import Init
namespace Signs
-- Integer pairs suffice for the one-edge witness. Defs. 9 and 11.
abbrev Pair := Int × Int
def score (p : Pair) : Nat :=
  (if p.1 ≥ 0 then 1 else 0) + (if p.2 ≥ 0 then 1 else 0)
def better (p q : Pair) : Prop :=
  score p > score q ∨ (score p = score q ∧ p.1 ≥ q.1 ∧ p.2 ≥ q.2 ∧
    (p.1 > q.1 ∨ p.2 > q.2))
def flip (p : Pair) : Pair := (-p.1,-p.2)
def slack (length : Int) : Pair := (1, length - 2)
theorem oneEdge :
    (¬ ∃ n : Int, (n = 0 ∨ n = 1) ∧ 2 ≤ n) ∧
    better (slack 1) (slack 0) ∧ better (0,0) (slack 1) ∧
    better (0,0) (flip (slack 1)) ∧ ¬ better (flip (slack 1)) (0,0) := by
  constructor
  · omega
  · unfold better score flip slack
    decide
#print axioms oneEdge
end Signs
