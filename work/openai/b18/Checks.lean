import Init

/- Local checks for the reading of family 237. The estimates needed from
   analysis and geometry are hypotheses. No upstream Lean project is used. -/

open Std Lean.Grind

namespace Reading237

def total {I V : Type} [Zero V] [Add V] (f : I → V) : List I → V
  | [] => 0
  | i :: is => f i + total f is

section Grouped
variable {I A B W : Type} [Add A] [Sub A] [Zero A] [Zero B] [Add B]
variable [LE W] [IsPreorder W] [AddCommMonoid W] [OrderedAdd W]

/-- The grouped polynomial is constant for all arguments, including a half offset.
The functions Q already include the exterior phases. The reference coefficient
has norm at least the norm of R by its positive integer multiplicity. -/
theorem halfOffset (L z : A) (h : z + z = L) (hsub : L - L = 0)
    (Q : I → A → B) (s : List I) (F R : B) (norm : B → W) (budget : I → W)
    (identity : ∀ t, total (fun i => Q i (t + t - L)) s = F)
    (href : norm R ≤ norm F)
    (tri : ∀ a b, norm (a+b) ≤ norm a + norm b)
    (nz : norm 0 = 0) (bound : ∀ i, norm (Q i 0) ≤ budget i) :
    norm R ≤ total budget s := by
  have e := identity z
  rw [h, hsub] at e
  apply le_trans href
  rw [← e]
  clear e identity
  induction s with
  | nil => simp [total, nz]
  | cons i is ih =>
    exact le_trans (tri _ _) (OrderedAdd.add_le_add (bound i) ih)
end Grouped

theorem squareCases (i : Int) : (i = 0 ∧ i*i = 0) ∨ 1 ≤ i*i := by
  by_cases h : i = 0
  · simp [h]
  by_cases hp : 0 < i
  · have := Int.mul_pos hp hp
    omega
  have hn : i < 0 := by omega
  have := Int.mul_pos_of_neg_of_neg hn hn
  omega

/-- Three times the excess over 5/4, using e = 1 for any nonzero excitation
whose contribution before scaling is at least one. -/
theorem slopeGap (i j e : Int) (h : i ≤ j) (he : 0 ≤ e)
    (hne : i ≠ 0 ∨ j ≠ 0 ∨ 1 ≤ e) :
    3 ≤ 9*(j-i) + 8*(i*i+j*j) + 3*e := by
  have := squareCases i
  have := squareCases j
  omega

/-- A retreat child continues. The sibling discrepancy is bounded by the drop.
Integer units can be thirds of a band. -/
theorem siblingDrop (h a d c : Int) (hs : h = a-d+c)
    (ha : a ≤ h) (hc : c ≤ h) : a-c ≤ h-d ∧ c-a ≤ h-d := by omega

section Deflation
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

/-- Test a positive bilinear form on a*x - b*v, where a = K(v,v),
b = K(x,v), t = K(x,x). This is the cleared Schur inequality. -/
theorem schur (a b t : R) (ha : 0 < a)
    (pos : 0 ≤ a*a*t - 2*a*b*b + b*b*a) :
    b*b ≤ a*t := by
  apply Classical.byContradiction
  intro h
  have lt : a*t < b*b := by grind
  have hl := OrderedRing.mul_lt_mul_of_pos_left lt ha
  grind

omit [LawfulOrderLT R] in
/-- Abstract power sums. A finite list is enough to pass to nonnegative
infinite sums by monotone limits. Each x is an excited eigenvalue ratio
raised to the target power, y the corresponding residual square, q the
remaining common factor. -/
theorem traceBudget {I : Type} (s : List I) (x y : I → R) (q : R)
    (pair : ∀ i, x i ≤ q * y i) :
    total x s ≤ q * total y s := by
  induction s with
  | nil => simp only [total, Semiring.mul_zero, le_refl]
  | cons i is ih =>
    simp only [total, Semiring.left_distrib]
    exact OrderedAdd.add_le_add (pair i) ih

/-- Excited ratios x bounded by interlacing with normalized residual y.
The common bound q need not be < 1 for this finite inequality. -/
theorem residualPower (x y q : R) (hx : 0 ≤ x) (hy : x ≤ y) (hq : y ≤ q)
    (m : Nat) : x ^ (m+2) ≤ q ^ m * (y*y) := by
  have hn : 0 ≤ y := le_trans hx hy
  have hq0 : 0 ≤ q := le_trans hn hq
  have hpow (n : Nat) : 0 ≤ q ^ n := by
    induction n with
    | zero => rw [Semiring.pow_zero]; exact Preorder.le_of_lt OrderedRing.zero_lt_one
    | succ n ih =>
      rw [Semiring.pow_succ]
      exact OrderedRing.mul_nonneg ih hq0
  induction m with
  | zero =>
    have h := le_trans (OrderedRing.mul_le_mul_of_nonneg_right hy hx)
      (OrderedRing.mul_le_mul_of_nonneg_left hy hn)
    simpa only [Semiring.pow_zero, Semiring.one_mul, Semiring.pow_succ] using h
  | succ m ih =>
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right ih hx
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left (le_trans hy hq)
      (OrderedRing.mul_nonneg (hpow m) (OrderedRing.mul_nonneg hn hn))
    have h := le_trans h1 h2
    rw [show m.succ + 2 = (m + 2) + 1 by omega, Semiring.pow_succ, Semiring.pow_succ q]
    grind

/-- From interlacing and a Hilbert-Schmidt budget to the full finite
excited sum, without a factor depending on the number of modes. -/
theorem residualSum {I : Type} (s : List I) (x y : I → R) (q : R) (m : Nat)
    (hx : ∀ i, 0 ≤ x i) (hy : ∀ i, x i ≤ y i) (hq : ∀ i, y i ≤ q)
    (small : 3000 * (q ^ m * total (fun i => y i * y i) s) ≤ 1) :
    3000 * total (fun i => x i ^ (m+2)) s ≤ 1 := by
  have h := traceBudget s (fun i => x i ^ (m+2)) (fun i => y i * y i)
    (q ^ m) (fun i => residualPower _ _ _ (hx i) (hy i) (hq i) m)
  grind

/-- With q <= 1/2 the residual square sum can be as large as four.
Clearing denominators allows a check in any linearly ordered ring. -/
theorem block16 (q h : R) (hq : 0 ≤ q) (hh : 0 ≤ h)
    (half : 2*q ≤ 1) (four : h ≤ 4) :
    3000 * (q ^ 14 * h) ≤ 1 := by
  have minus (n : Nat) : (2*q) ^ n ≤ 1 := by
    induction n with
    | zero => rw [Semiring.pow_zero]; exact le_refl _
    | succ n ih =>
      have h2 : 0 ≤ 2*q := by grind
      have h1 := OrderedRing.mul_le_mul_of_nonneg_right ih h2
      rw [Semiring.pow_succ]
      exact le_trans h1 (by rw [Semiring.one_mul]; exact half)
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right (minus 14) hh
  grind

/-- A bound at each rectangular doubling implies the target for the cube.
Here a,...,e denote log partition functions, in order of doubling. -/
theorem rectangles (a b c d e : R)
    (h0 : 3000 * (2*a-b) ≤ 2)
    (h1 : 3000 * (2*b-c) ≤ 2)
    (h2 : 3000 * (2*c-d) ≤ 2)
    (h3 : 3000 * (2*d-e) ≤ 2) :
    100 * (16*a-e) ≤ 1 := by grind
end Deflation

#print axioms halfOffset
#print axioms slopeGap
#print axioms siblingDrop
#print axioms schur
#print axioms traceBudget
#print axioms residualPower
#print axioms residualSum
#print axioms block16
#print axioms rectangles

end Reading237
