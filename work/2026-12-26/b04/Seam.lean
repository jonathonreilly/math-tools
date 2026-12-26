import Init
/- Scalar inequalities for an orthogonal involution. The analytic inputs are
   the two normalizations and the odd-space Cauchy inequality in localBound.
   No Wilson measure or real logarithm is defined in this file. -/
open Std Lean.Grind
namespace Seam
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

theorem localBound (a b p q x y δ : R)
    (ha : 0 ≤ a) (hb : b ≤ a + δ) (hd : 0 ≤ δ)
    (hpq : 0 ≤ p*q) (hpq' : p*q ≤ 1)
    (hx : p*p + 2*x*x = 1) (hy : q*q + 2*y*y = 1)
    (hodd : a - b*(p*q) ≤ 2*x*y) :
    a*(x*x + y*y) - 2*x*y ≤ δ := by
  have sq := OrderedRing.sq_nonneg (a := p-q)
  have hsum : x*x + y*y ≤ 1-p*q := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hsum ha
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hb hpq
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hpq' hd
  grind

theorem barrier (a x y U V δ : R)
    (ha : 0 < a) (ha' : a ≤ 1) (hy : 0 ≤ y) (hu : 0 ≤ U)
    (prev : y ≤ V) (root : V ≤ a*U)
    (small : a*(x*x+y*y)-2*x*y ≤ δ)
    (large : δ ≤ a*(U*U+V*V)-2*U*V) : x ≤ U := by
  apply Classical.byContradiction
  intro fail
  have hpos : 0 < x-U := by grind
  have h1 := OrderedRing.mul_pos hpos ha
  have h2 : 0 < a*(x+U)-2*V := by grind
  have h3 := OrderedRing.mul_pos hpos h2
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right ha' hu
  have h5 := OrderedRing.mul_le_mul_of_nonneg_right ha' (show 0 ≤ V+y by grind)
  have h6 : 0 ≤ 2*x-a*(V+y) := by grind
  have h7 := OrderedRing.mul_nonneg (show 0 ≤ V-y by grind) h6
  grind

/-- Start at the symmetric midpoint and move outwards. -/
theorem along (x U a δ : Nat → R) (N : Nat)
    (base : x 0 = 0) (pos : ∀ i, 0 ≤ x i) (cap : ∀ i, 0 ≤ U i)
    (ha : ∀ i, i < N → 0 < a i ∧ a i ≤ 1)
    (root : ∀ i, i < N → U i ≤ a i * U (i+1))
    (small : ∀ i, i < N →
       a i*(x (i+1)*x (i+1)+x i*x i)-2*x (i+1)*x i ≤ δ i)
    (large : ∀ i, i < N →
       δ i ≤ a i*(U (i+1)*U (i+1)+U i*U i)-2*U (i+1)*U i) :
    x N ≤ U N := by
  have aux : ∀ j, j ≤ N → x j ≤ U j := by
    intro j
    induction j with
    | zero => intro _; rw [base]; exact cap 0
    | succ j ih =>
      intro hj
      exact barrier (a j) _ _ _ _ (δ j) (ha j hj).1 (ha j hj).2
        (pos j) (cap (j+1)) (ih (by omega)) (root j hj) (small j hj) (large j hj)
  exact aux N (by omega)

theorem price (x U r h : R)
    (hx : 0 ≤ x) (cap : x ≤ U) (cost : 3002*U*U ≤ 1)
    (norm : r+2*x*x = 1) (logBound : h*r ≤ 1-r) :
    1500*h ≤ 1 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left cap hx
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right cap (show 0 ≤ U by grind)
  have hr : 0 < r := by grind
  apply Classical.byContradiction
  intro fail
  have h3 := OrderedRing.mul_pos (show 0 < 1500*h-1 by grind) hr
  grind

theorem fourAxes (a b c d e : R)
    (h0 : 1500*(2*a-b) ≤ 1) (h1 : 1500*(2*b-c) ≤ 1)
    (h2 : 1500*(2*c-d) ≤ 1) (h3 : 1500*(2*d-e) ≤ 1) :
    100*(16*a-e) ≤ 1 := by grind

#print axioms localBound
#print axioms barrier
#print axioms along
#print axioms price
#print axioms fourAxes
end Seam
