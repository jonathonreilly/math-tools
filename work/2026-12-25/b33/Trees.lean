-- Independent finite audit using sign words. true is a minus sign.
inductive Tree where
  | nil
  | nd (m : Bool) (l r : Tree)
open Tree

def legalRight (m : Bool) : Tree → Bool
  | nil => true
  | nd b _ _ => b != m

def grow (L R : List Tree) : List Tree :=
  [true, false].flatMap fun m =>
    L.flatMap fun l => (R.filter (legalRight m)).map fun r => nd m l r

-- Split the two remaining nodes between the left and right subtrees.
def zeroT := [nil]
def oneT := grow zeroT zeroT
def twoT := grow oneT zeroT ++ grow zeroT oneT
def threeT := grow twoT zeroT ++ grow oneT oneT ++ grow zeroT twoT

def ri : Tree → List Bool
  | nil => []
  | nd m l r => ri r ++ [m] ++ ri l
def po : Tree → List Bool
  | nil => []
  | nd m l r => po l ++ po r ++ [m]

def joint (k i j : Nat) :=
  (threeT.filter fun t =>
    (ri t).count true == k &&
    ((ri t).takeWhile (!·)).length == i &&
    ((po t).takeWhile (!·)).length == j).length

def forget (i j : Nat) := ((List.range 4).map (fun k => joint k i j)).sum
theorem refinement_fails : threeT.length = 22 ∧ joint 1 0 1 = 2 ∧
    joint 1 1 0 = 1 ∧ forget 0 1 = 4 ∧ forget 1 0 = 4 := by
  decide +kernel
#print axioms refinement_fails
