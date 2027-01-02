import Std
-- h = 2/n, midpoint = (1,1/n), vector field (-y,x)-y^4 (x,y).
-- Numerators after multiplying the field by n^5.
def dx (n : Int) := -n^4 - n
def dy (n : Int) := n^5 - 1

theorem sampled (n : Int) (hn : 1 ≤ n) :
    n * dx n + dy n < 0 := by
  have h : n * dx n + dy n = - n^2 - 1 := by
    unfold dx dy
    grind
  have h2 : 0 ≤ n^2 := Int.pow_nonneg (by omega)
  omega

theorem overshoot (n : Int) (hn : 1 ≤ n) :
    (n^6 + 2 * dx n)^2 + (2 * dy n)^2 > (n^6)^2 := by
  have h : (n^6 + 2 * dx n)^2 + (2 * dy n)^2 =
      (n^6)^2 + 4 * n^7 * (n - 1) + 4 * n^2 + 4 := by
    unfold dx dy
    grind
  have h2 : 0 ≤ n^2 := Int.pow_nonneg (by omega)
  have h7 : 0 ≤ n^7 := Int.pow_nonneg (by omega)
  have hprod : 0 ≤ 4 * n^7 * (n - 1) :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) h7) (by omega)
  omega
#print axioms sampled
#print axioms overshoot
