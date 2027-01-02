import Init

-- Compare the squared defect of a product to those of its factors.
-- t/n,u/n,v/n are 2r/(1+r^2) at the two factors and their product.
-- a/n,b/n are (r^2-1)/(1+r^2). All ratios are cleared.
theorem twoFactors (n t u v a b : Int) (hn : 0 < n) (hv : 0 ≤ v) (hvn : v ≤ n)
    (ha : a^2 + t^2 = n^2) (hb : b^2 + u^2 = n^2)
    (hc : v*(n^2+a*b) = n*t*u) :
    n-v ≤ 2*((n-t)+(n-u)) := by
  have hid : 2*n^2*(3*n-2*t-2*u+v) =
      n*(2*n-t-u)^2+(n-v)*(a^2+b^2)+v*(a-b)^2 := by grind
  have hs := Int.sq_nonneg
  have h1 := Int.mul_nonneg (Int.le_of_lt hn) (hs (2*n-t-u))
  have h2 := Int.mul_nonneg (Int.sub_nonneg.mpr hvn) (Int.add_nonneg (hs a) (hs b))
  have h3 := Int.mul_nonneg hv (hs (a-b))
  have hp : 0 < 2*n^2 := Int.mul_pos (by decide) (Int.pow_pos hn)
  have h4 : 0 ≤ 2*n^2*(3*n-2*t-2*u+v) := by rw [hid]; omega
  apply Int.le_of_not_gt
  intro h
  have hneg : 3*n-2*t-2*u+v < 0 := by omega
  exact (Int.not_lt_of_ge h4) (Int.mul_neg_of_pos_of_neg hp hneg)

-- The two truncated differences together represent a squared integer difference.
theorem indicatorPrice : ∀ r s : Fin 3,
    let a := (2:Nat)^r.val
    let b := (2:Nat)^s.val
    34*((a-b)^2+(b-a)^2) ≤ 9*(r.val+s.val)*(a^2+b^2) := by decide +kernel

def size : Nat := 4096
theorem mixedCost : 1501*9*(8*size+2*(size+3)) ≤ 34*size*(size+3) := by decide +kernel
theorem reversalCost : 2*9*(size-1) > 17*(size+3) := by decide +kernel
theorem traceCost :
    let z := (size*(size+3))^2
    1501*(z-((size+1)^4+size-1)) ≤ z := by decide +kernel
theorem fourBoxes : (8+4+2+1)*100 ≤ 1500 := by decide +kernel

#print axioms twoFactors
#print axioms indicatorPrice
#print axioms mixedCost
#print axioms reversalCost
#print axioms traceCost
#print axioms fourBoxes
