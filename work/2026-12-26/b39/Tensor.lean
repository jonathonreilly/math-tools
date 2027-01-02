import Init
-- The two-copy obstruction uses only the lower endpoint of the SU(2)
-- model interval. Monotonicity of 1 - (1-x)^2 on [0,1] is by hand.
theorem twoCopies :
    4 * (16^2 - 8) * 65536 = 31 * (2 * 16^4 * 4^2) ∧
    1501 * (65536^2 - (65536-31)^2) > 65536^2 ∧
    1501 * (8 * 1501) > 1501 * (13 * (16^2+8)) := by decide +kernel
#print axioms twoCopies
