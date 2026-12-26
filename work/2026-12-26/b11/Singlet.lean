import Init

/- Local tensor and scalar checks. No representation theory or infinite-dimensional
   integration is assumed to have been formalized here. -/
namespace Singlet

def eps (i j : Bool) : Int :=
  if i == j then 0 else if i then -1 else 1

abbrev Tensor := Bool → Bool → Bool → Bool → Int
def x : Tensor := fun i j k l => eps i j * eps k l
def y : Tensor := fun i j k l => eps i k * eps l j
def z : Tensor := fun i j k l => eps i l * eps j k

def sum2 (f : Bool → Int) := f false + f true
def dot (v w : Tensor) : Int :=
  sum2 fun i => sum2 fun j => sum2 fun k => sum2 fun l =>
    v i j k l * w i j k l

theorem relation (i j k l : Bool) : x i j k l + y i j k l + z i j k l = 0 := by
  cases i <;> cases j <;> cases k <;> cases l <;> decide

theorem gram :
    dot x x = 4 ∧ dot y y = 4 ∧ dot z z = 4 ∧
    dot x y = -2 ∧ dot y z = -2 ∧ dot z x = -2 := by decide

def diff (v w : Tensor) : Tensor := fun i j k l => v i j k l - w i j k l

theorem rectangle :
    dot x (diff y z) = 0 ∧ dot y (diff z x) = 0 ∧
    dot x y * dot x (diff z x) * dot (diff y z) y *
    dot (diff y z) (diff z x) = -432 := by decide

open Lean.Grind Std
variable {R : Type} [CommRing R]

structure Mat (R : Type) where
  a : R
  b : R
  c : R
  d : R

def prod (m n : Mat R) : Mat R :=
  ⟨m.a*n.a + m.b*n.c, m.a*n.b + m.b*n.d,
   m.c*n.a + m.d*n.c, m.c*n.b + m.d*n.d⟩

def tr (m : Mat R) := m.a + m.d

-- Twice each map in the nonorthogonal basis x,y.
def ax (u : R) : Mat R := ⟨2, u-1, 0, 2*u⟩
def ay (u : R) : Mat R := ⟨2*u, 0, u-1, 2⟩
def az (u : R) : Mat R := ⟨1+u, 1-u, 1-u, 1+u⟩
def word (u : R) := tr (prod (prod (ax u) (ay u)) (az u))

theorem word_formula (u : R) :
    word u = (1+u)*(10*u-1-u*u) := by
  unfold word tr prod ax ay az
  dsimp
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem negative (u : R) (h : 0 ≤ u) (hu : 64*u ≤ 1) :
    8 * word u ≤ -3 := by
  rw [word_formula]
  have h2 := OrderedRing.mul_nonneg h h
  have h5 : 10*u-1-u*u ≤ 0 := by grind
  have h6 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos h h5
  have eq : (1+u)*(10*u-1-u*u) =
      (10*u-1-u*u) + u*(10*u-1-u*u) := by grind
  rw [eq]
  grind

-- A,B are current longitudinal and transverse magnitudes. C,D are the next ones.
theorem cone (A B C D : R) (hA : 0 ≤ A) (hB : 16*B ≤ A)
    (hc : A ≤ 2*(C+B)) (hd : 64*D ≤ A+B) :
    3*A ≤ 8*C ∧ 16*D ≤ C := by grind

-- The next absolute determinant is at most 1/64 of the previous one.
theorem step (a b x₀ y₀ : R) (h : 0 ≤ a) (h' : 3*a ≤ 8*b)
    (hd : 64*y₀ ≤ x₀) (hx : 64*x₀ ≤ a*a) :
    576*y₀ ≤ b*b := by
  have e : 0 ≤ 8*b - 3*a := by grind
  have f : 0 ≤ 8*b + 3*a := by grind
  have hsq := OrderedRing.mul_nonneg e f
  have hprod : (8*b-3*a)*(8*b+3*a) = 64*(b*b) - 9*(a*a) := by grind
  rw [hprod] at hsq
  grind

theorem corner (A B C D det : R) (ha : 0 < A)
    (hb : 16*B ≤ A) (hc : 16*C ≤ A) (hC : 0 ≤ C)
    (hd : 576*det ≤ A*A) (hr : D*A ≤ det + B*C) :
    2304*D ≤ 13*A := by
  have ha' : 0 ≤ A := by grind
  have i := OrderedRing.mul_le_mul_of_nonneg_right hb hC
  have j := OrderedRing.mul_le_mul_of_nonneg_left hc ha'
  by_cases bad : 13*A < 2304*D
  · have k := OrderedRing.mul_lt_mul_of_pos_right bad ha
    grind
  · grind

-- Given net leading amplitude A and absolute mass W, bound the residual
-- Schur complement by R0. The inequalities use nonnegative magnitudes.
theorem mixture (A W B C D R0 : R) (ha : 0 < A) (hw : 3*W ≤ 4*A)
    (hb : 16*B ≤ W) (hc : 16*C ≤ W) (hC : 0 ≤ C)
    (hd : 2304*D ≤ 13*W) (hr : R0*A ≤ D*A + B*C) :
    1728*R0 ≤ 25*A := by
  have ha' : 0 ≤ A := by grind
  have hb' : 12*B ≤ A := by grind
  have hc' : 12*C ≤ A := by grind
  have hd' : 1728*D ≤ 13*A := by grind
  have i := OrderedRing.mul_le_mul_of_nonneg_right hb' hC
  have j := OrderedRing.mul_le_mul_of_nonneg_left hc' ha'
  have k := OrderedRing.mul_le_mul_of_nonneg_right hd' ha'
  have aux : 1728*(R0*A) ≤ 25*(A*A) := by grind
  by_cases bad : 25*A < 1728*R0
  · have l := OrderedRing.mul_lt_mul_of_pos_right bad ha
    grind
  · grind

theorem residual (T E A R0 : R) (ht : 0 ≤ T) (he : 400*E ≤ T)
    (ha : A ≤ T+E) (hr : 1728*R0 ≤ 25*A) :
    55*(R0+E) ≤ T := by grind

theorem fourBudget : 15 * 2 * 100 ≤ 55^2 - 1 := by decide

#print axioms relation
#print axioms gram
#print axioms rectangle
#print axioms word_formula
#print axioms negative
#print axioms cone
#print axioms step
#print axioms corner
#print axioms mixture
#print axioms residual
#print axioms fourBudget

end Singlet
