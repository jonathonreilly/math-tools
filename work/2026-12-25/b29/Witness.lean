import Init
namespace Witness
set_option maxRecDepth 8000
set_option maxHeartbeats 1500000
def rows : List (List Nat) := [[1, 2, 3, 5, 8, 11, 15, 16, 18], [0, 4, 6, 7, 9, 10, 12, 14, 21], [0, 4, 6, 7, 9, 10, 12, 14, 20], [0, 4, 6, 7, 10, 12, 13, 14, 17], [1, 2, 3, 5, 8, 13, 15, 18, 20], [0, 4, 6, 7, 10, 12, 17, 19, 21], [1, 2, 3, 5, 8, 15, 16, 19, 21], [1, 2, 3, 5, 8, 11, 13, 18, 20], [0, 4, 6, 7, 9, 10, 14, 18, 20], [1, 2, 8, 11, 15, 16, 17, 19, 21], [1, 2, 3, 5, 8, 11, 14, 18, 20], [0, 7, 9, 10, 13, 14, 18, 19, 20], [1, 2, 3, 5, 15, 16, 17, 19, 21], [3, 4, 7, 11, 14, 16, 17, 18, 20], [1, 2, 3, 8, 10, 11, 13, 18, 20], [0, 4, 6, 9, 12, 16, 17, 19, 21], [0, 6, 9, 12, 13, 15, 17, 19, 21], [3, 5, 9, 12, 13, 15, 16, 19, 21], [0, 4, 7, 8, 10, 11, 13, 14, 20], [5, 6, 9, 11, 12, 15, 16, 17, 21], [2, 4, 7, 8, 10, 11, 13, 14, 18], [1, 5, 6, 9, 12, 15, 16, 17, 19]]
def ns (i : Nat) : List Nat := rows[i]?.getD []
def deg2 (i : Nat) := ((ns i).map fun j =>
  ((ns j).filter fun k => (ns i).contains k).length).sum
def rowOK (i : Nat) :=
  let n := ns i
  n.length == 9 && n.eraseDups.length == 9 && !n.contains i &&
    (n.all fun j => j < 22 && (ns j).contains i) && deg2 i == 2*(i+3)
theorem row0 : rowOK 0 = true := by rfl
#print axioms row0
theorem row1 : rowOK 1 = true := by rfl
#print axioms row1
theorem row2 : rowOK 2 = true := by rfl
#print axioms row2
theorem row3 : rowOK 3 = true := by rfl
#print axioms row3
theorem row4 : rowOK 4 = true := by rfl
#print axioms row4
theorem row5 : rowOK 5 = true := by rfl
#print axioms row5
theorem row6 : rowOK 6 = true := by rfl
#print axioms row6
theorem row7 : rowOK 7 = true := by rfl
#print axioms row7
theorem row8 : rowOK 8 = true := by rfl
#print axioms row8
theorem row9 : rowOK 9 = true := by rfl
#print axioms row9
theorem row10 : rowOK 10 = true := by rfl
#print axioms row10
theorem row11 : rowOK 11 = true := by rfl
#print axioms row11
theorem row12 : rowOK 12 = true := by rfl
#print axioms row12
theorem row13 : rowOK 13 = true := by rfl
#print axioms row13
theorem row14 : rowOK 14 = true := by rfl
#print axioms row14
theorem row15 : rowOK 15 = true := by rfl
#print axioms row15
theorem row16 : rowOK 16 = true := by rfl
#print axioms row16
theorem row17 : rowOK 17 = true := by rfl
#print axioms row17
theorem row18 : rowOK 18 = true := by rfl
#print axioms row18
theorem row19 : rowOK 19 = true := by rfl
#print axioms row19
theorem row20 : rowOK 20 = true := by rfl
#print axioms row20
theorem row21 : rowOK 21 = true := by rfl
#print axioms row21


-- Denominator-cleared arithmetic for the two proposed orbit contributions.
theorem marking : 120*4*12*18*(1125*252+1008*18) = 6894720*18*252 := by rfl
#print axioms marking
end Witness
