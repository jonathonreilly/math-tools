import Std
-- Rows in the deposit's witness123.json, high bit first.
def rows : List Nat :=
 [0b10101110100110110100010, 0b01101111001011101000001,
  0b10110001101011000011010, 0b10011101010001011000110,
  0b01110100110001010101001, 0b11010100001110001101100,
  0b11001010111001000110100, 0b01011001100100110010101,
  0b00111000011100001110011, 0b00000111111100000001111,
  0b00000000000011111111111]
def pop (n : Nat) : Nat := ((List.range 23).filter (fun j => n.testBit j)).length
set_option maxRecDepth 2048
set_option maxHeartbeats 900000
theorem witness :
    rows.length = 11 ∧ rows.all (fun n => n < 2^23) = true ∧
    (rows.map pop).sum = 123 ∧
    (List.range 11).all (fun i => (List.range i).all (fun j => (List.range j).all (fun k =>
      decide (pop (rows[i]?.getD 0 &&& rows[j]?.getD 0 &&& rows[k]?.getD 0) ≤ 2)))) = true := by
  decide +kernel
#print axioms witness
