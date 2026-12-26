import Std

/- No measure, lattice regularity or continuum hypothesis is asserted here.
   Algebraic checks over ordered commutative rings. -/
open Std Lean.Grind

namespace Survey
variable {R : Type} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- Orthogonal residual r, additive change u. Only the summed cross term need vanish.
def gram (xs : List (R × R × R)) (f : R → R → R) : R :=
  xs.foldr (fun z t => z.1 * f z.2.1 z.2.2 + t) 0

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem expand (xs : List (R × R × R)) :
    gram xs (fun r u => (r+u)^2) =
    gram xs (fun r _ => r^2) + 2 * gram xs (fun r u => r*u) +
    gram xs (fun _ u => u^2) := by
  induction xs with
  | nil => simp [gram] <;> grind
  | cons z xs ih =>
    unfold gram at *
    simp only [List.foldr_cons]
    rw [ih]
    grind

theorem costNonnegative (xs : List (R × R × R)) (hp : ∀ z ∈ xs, 0 ≤ z.1) :
    0 ≤ gram xs (fun _ u => u^2) := by
  induction xs with
  | nil => simp [gram]
  | cons z xs ih =>
    have h := OrderedRing.mul_nonneg (hp z (by simp)) (OrderedRing.sq_nonneg (a:=z.2.2))
    have t := ih (fun v hv => hp v (by simp [hv]))
    unfold gram at *
    simp only [List.foldr_cons]
    grind

theorem projectionCost (xs : List (R × R × R))
    (hp : ∀ z ∈ xs, 0 ≤ z.1) (h : gram xs (fun r u => r*u) = 0) :
    gram xs (fun r _ => r^2) ≤ gram xs (fun r u => (r+u)^2) := by
  rw [expand, h]
  have := costNonnegative xs hp
  grind

-- a = affinity, l = integrated speed, p = purity.
theorem purityLoss (a l p : R) (dist : 2*(1-a) ≤ l^2) (fit : a^4 ≤ p) :
    1-p ≤ 2*l^2 := by
  have hs : 0 ≤ (a+1)^2+2 := by
    have := OrderedRing.sq_nonneg (a:=a+1)
    grind
  have h := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a:=1-a)) hs
  have e : (1-a)^2*((a+1)^2+2) = 4*(1-a)-(1-a^4) := by grind
  rw [e] at h
  grind

theorem rectangle (a l p e : R) (hl : 0 ≤ l) (cap : 55*l ≤ 1)
    (dist : 2*(1-a) ≤ l^2) (fit : a^4 ≤ p)
    (he : 0 ≤ e) (logBound : e*p ≤ 1-p) : 3023*e ≤ 2 := by
  have hs := OrderedRing.mul_le_mul_of_nonneg_left cap hl
  have h := purityLoss a l p dist fit
  have h' : 3023 ≤ 3025*p := by grind
  have t := OrderedRing.mul_le_mul_of_nonneg_left h' he
  grind

theorem fourShapes (a b c d : R) (ha : 3023*a ≤ 2) (hb : 3023*b ≤ 2)
    (hc : 3023*c ≤ 2) (hd : 3023*d ≤ 2) : 100*(8*a+4*b+2*c+d) < 1 := by
  grind

-- Robust version of the final linear versus quadratic comparison in 40658.
theorem margin (d a b err : R) (hd : 0 < d)
    (drift : a*d ≤ b*d^2+err) (small : 2*err ≤ a*d) : a ≤ 2*b*d := by
  apply Classical.byContradiction
  intro h
  have ht : 2*b*d < a := by grind
  have := OrderedRing.mul_lt_mul_of_pos_right ht hd
  grind

-- The four diagonal entries of v ↦ x * v * conjugate y in the quaternion basis.
structure Q (A : Type) where
  w : A
  i : A
  j : A
  k : A

def mult (x y : Q R) : Q R :=
  ⟨x.w*y.w - x.i*y.i - x.j*y.j - x.k*y.k,
   x.w*y.i + x.i*y.w + x.j*y.k - x.k*y.j,
   x.w*y.j + x.j*y.w + x.k*y.i - x.i*y.k,
   x.w*y.k + x.k*y.w + x.i*y.j - x.j*y.i⟩

def turn (x y v : Q R) := mult (mult x v) (Q.mk y.w (-y.i) (-y.j) (-y.k))

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem traceRotation (x y : Q R) :
    (turn x y ⟨1,0,0,0⟩).w + (turn x y ⟨0,1,0,0⟩).i +
    (turn x y ⟨0,0,1,0⟩).j + (turn x y ⟨0,0,0,1⟩).k = 4*x.w*y.w := by
  simp only [turn, mult]
  grind

-- Logical Pauli images in (B4), (X images | Z images) as binary rows.
def rowsB : List Nat := [9,8,4,11]
def rowsC : List Nat := [3,9,4,2]
def dot (a b : Nat) := (((List.range 4).map fun i => ((a >>> i) &&& (b >>> i) &&& 1)).sum) % 2
theorem byproduct : (rowsB.map fun b => rowsC.map (dot b)) =
    [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]] := by decide

#print axioms projectionCost
#print axioms purityLoss
#print axioms rectangle
#print axioms fourShapes
#print axioms margin
#print axioms traceRotation
#print axioms byproduct
end Survey
