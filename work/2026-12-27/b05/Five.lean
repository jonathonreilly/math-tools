import Init
-- In the non-root graph the edge order is 01 02 03 04 12 13 14 23 24 34.
-- The ten masks are the induced triples in lexicographic order.
def triples : List Nat := [19,37,73,134,266,524,176,336,608,896]
def independentThree (g : Nat) := triples.any (fun m => (g &&& m) == 0)
def triangleFree (g : Nat) := triples.all (fun m => (g &&& m) != m)
def two (x : Nat) : Bool :=
  let y := x &&& (x - 1)
  y != 0 && (y &&& (y - 1)) == 0
def regularTwo (g : Nat) :=
  [15,113,402,676,840].all fun m => two (g &&& m)
def suspects : List Nat :=
  (List.range 1024).filter (fun g => regularTwo g && triangleFree g)
set_option maxRecDepth 4096
set_option maxHeartbeats 1000000
theorem six_label_test :
    suspects.length = 12 ∧ suspects.filter independentThree = [] := by
  decide +kernel
#print axioms six_label_test
