import Init
def step (w : List Nat) (ij : Nat × Nat) : List Nat :=
 let x := w[ij.1]!
 let y := w[ij.2]!
 (w.set ij.1 (min x y)).set ij.2 (max x y)
def a := List.foldl step [1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0] [(0, 1), (2, 3), (4, 5), (6, 7), (8, 9), (10, 11), (0, 2), (1, 3), (4, 6), (5, 7), (8, 10), (9, 11), (0, 4), (1, 5), (2, 6), (3, 7)]
def b := List.foldl step a [(11, 12), (3, 11), (6, 9), (7, 12), (5, 10), (1, 6), (3, 8), (0, 3), (9, 11), (7, 10), (4, 8), (2, 5), (1, 3)]
theorem intermediate : a = [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0] ∧ b = [0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 1, 1, 1] := by decide +kernel
#print axioms intermediate
