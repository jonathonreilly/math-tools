import Init

/- Bit i of a truth table stands for subset i of the fifteen denominators below.
   Positive reciprocal weights are measured in units of 1/120. -/
set_option maxRecDepth 4096
set_option maxHeartbeats 1500000

def allSets : Nat := (1 <<< 32768) - 1
def containsIdx (i : Nat) : Nat :=
  let b : Nat := 1 <<< (1 <<< i)
  allSets / (b+1) * b

def weights : List Nat := [60,40,30,24,20,15,12,10,8,6,5,4,3,2,1]

/- Subsets with at least k choices from the consecutive interval [i,i+n). -/
def many : Nat → Nat → Nat → Nat
  | _, _, 0 => allSets
  | _, 0, _+1 => 0
  | i, n+1, k+1 =>
    many (i+1) n (k+1) ||| (containsIdx i &&& many (i+1) n k)

/- Subsets admitting a subcollection of the listed suffix totaling s. -/
def reaches (i : Nat) (s : Nat) : List Nat → Nat
  | [] => if s = 0 then allSets else 0
  | w :: ws =>
    if s = 0 then allSets
    else if s > w + ws.sum then 0
    else reaches (i+1) s ws |||
      (if w ≤ s then containsIdx i &&& reaches (i+1) (s-w) ws else 0)

/- An Egyptian-fraction identity has a unique largest weight. -/
def forbidden (i : Nat) : List Nat → Nat
  | [] => 0
  | w :: ws =>
    (containsIdx i &&& reaches (i+1) w ws) ||| forbidden (i+1) ws

def covers (n r : Nat) : Prop :=
  (many 0 n (n+1-r) &&& forbidden 0 (weights.take n)) = many 0 n (n+1-r)

theorem prefixMasks :
    covers 5 1 ∧ covers 8 2 ∧ covers 9 3 ∧ covers 10 4 ∧
    covers 12 5 ∧ covers 13 6 ∧ covers 14 7 ∧ covers 15 8 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#print axioms prefixMasks
