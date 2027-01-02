import Init
open Std Lean.Grind

/- A row stores the squared length of a vector component, its diagonal
   quadratic form and the real cross term with the next component.
   Missing neighbours are zero. These are scalar implications, with the
   projection, tridiagonal and spectral arguments made separately. -/
namespace Window

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

structure Row (K : Type) where
  mass : K
  diag : K
  edge : K

def add (f : Row K → K) : List (Row K) → K
  | [] => 0
  | a :: l => f a + add f l

def room (d : K) (x : Row K) : K := d*x.mass - x.diag

/- A pair inequality for each successive pair, including the zero
   neighbours at both ends. The argument r is the previous row. -/
def pairs (d : K) (r : Row K) : List (Row K) → Prop
  | [] => r.edge = 0 ∧ 0 ≤ room d r
  | x :: xs => 2*r.edge ≤ room d r + room d x ∧ pairs d x xs

theorem count (d : K) (r : Row K) (xs : List (Row K))
    (h : pairs d r xs) :
    2*(r.edge + add Row.edge xs) ≤
      room d r + 2*(d * add Row.mass xs - add Row.diag xs) := by
  induction xs generalizing r with
  | nil => simp [pairs] at h; simp [add]; grind
  | cons x xs ih =>
    simp only [pairs] at h
    have ht := ih x h.2
    simp only [add]
    unfold room at *
    grind

/- Testing the positive operator on the alternating vector supplies
   diag - 2*edge ≥ 0. The conclusion is the sharp factor 4/3. -/
theorem pair_bound (d : K) (xs : List (Row K))
    (h : pairs d ⟨0,0,0⟩ xs)
    (alternating : 0 ≤ add Row.diag xs - 2*add Row.edge xs) :
    3*(add Row.diag xs + 2*add Row.edge xs) ≤ 4*d*add Row.mass xs := by
  have hc := count d ⟨0,0,0⟩ xs h
  simp [room] at hc
  grind

/- The coefficients of a normalized window have squared sum one
   and consecutive inner product c. D is the diagonal, O both cross terms.
   The averaging identity is the hypothesis translated. -/
theorem wider (M D O c d : K) (hc : c ≤ 1)
    (alternating : 0 ≤ D-O) (translated : D+c*O ≤ d*M) :
    (1+c)*(D+O) ≤ 2*d*M := by
  have hu : 0 ≤ 1-c := by grind
  have := OrderedRing.mul_nonneg hu alternating
  grind

/- The two-dimensional cap test. The two diagonal slacks s,t have
   product at least b². Absolute component sizes are x,y. -/
theorem minor (s t b x y : K) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : b*b ≤ s*t) : 2*b*x*y ≤ s*x*x+t*y*y := by
  have h1 := OrderedRing.mul_nonneg hs (OrderedRing.sq_nonneg (a := x))
  have h2 := OrderedRing.mul_nonneg ht (OrderedRing.sq_nonneg (a := y))
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h
    (OrderedRing.sq_nonneg (a := x*y))
  have h4 := OrderedRing.sq_nonneg (a := s*x*x-t*y*y)
  apply Classical.byContradiction
  intro hn
  have h5 : 0 < 2*b*x*y - (s*x*x+t*y*y) := by grind
  have h6 : 0 < 2*b*x*y + (s*x*x+t*y*y) := by grind
  have := OrderedRing.mul_pos h5 h6
  grind

/- The constant chain (1/4, 1/2, 1/4) has pair cap 3/4 and
   a constant vector on n sites has mass n and form n - 1/2. -/
theorem chain (x y : K) : 2*(x*x+y*y)+2*x*y ≤ 3*(x*x+y*y) := by
  have := OrderedRing.sq_nonneg (a := x-y)
  grind

theorem chain_limit (n q : K) (long : 1 < 2*n*(1-q)) : 2*n*q < 2*n-1 := by
  grind

#print axioms count
#print axioms pair_bound
#print axioms wider
#print axioms minor
#print axioms chain
#print axioms chain_limit
end Window
