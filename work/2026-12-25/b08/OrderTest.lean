import Init

-- Vertex quadruple around a corner, from face heights (SW, SE, NW, NE).
-- Encode c by 0, a by 1, b by 2, nonadmissible by 3.
def wt (sw se nw ne : Nat) : Nat :=
  match (sw - se, nw - sw, nw - ne, ne - se) with
  | (0,0,0,0) | (1,1,1,1) => 1
  | (1,0,1,0) | (0,1,0,1) => 2
  | (1,0,0,1) | (0,1,1,0) => 0
  | _ => 3

-- Center ranges over {1,2}, N=W=2 and S=E=1.
-- Row order = increasing diagonal height, column order = increasing center.
def table2 (f : Nat → Nat → Nat) := [f 0 1, f 0 2, f 1 1, f 1 2]
theorem cornerFactors :
    table2 (fun i h => wt (1+i) 1 2 h) = [0,2,2,0] ∧
    table2 (fun i h => wt h 1 2 (1+i)) = [0,2,2,0] ∧
    table2 (fun i h => wt 2 h (2+i) 2) = [0,1,1,0] ∧
    table2 (fun i h => wt 1 i h 1) = [0,1,1,0] := by
  decide +kernel

-- Sign of the mixed product on a four-link plaquette.
-- 'true' represents +1. A and B are fixed choices of order direction.
def ferromagnetic (a b c d : Bool) : Bool := (a == b) == (c == d)
theorem flips (a b : Bool) :
    ferromagnetic a b true true ≠ ferromagnetic a b true false := by
  cases a <;> cases b <;> decide +kernel
#print axioms cornerFactors
#print axioms flips
