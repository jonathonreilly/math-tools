import Init

/- Finite coordinate form of the projection comparison.

   For one coordinate j of z, take f = Q z_j, n = E f² = E f z_j,
   g_i = E f z_i, and w_i = E z_i. The Gram identity gives
   sum g_i² ≤ gamma n. The constant direction says sum w_i² = 1 and
   sum w_i g_i = 0. Set a = w_j, g_j = n and list the remaining pairs
   (w_i,g_i) as rest. No choice of orthogonal basis is formalized here. -/
namespace Scan
open Std Lean.Grind
variable {R : Type} [CommRing R]

def w2 : List (R × R) → R
  | [] => 0
  | (w,_) :: t => w*w + w2 t

def g2 : List (R × R) → R
  | [] => 0
  | (_,g) :: t => g*g + g2 t

def wg : List (R × R) → R
  | [] => 0
  | (w,g) :: t => w*g + wg t

def squares (c : R) : List (R × R) → R
  | [] => 0
  | (w,g) :: t => (g+c*w)*(g+c*w) + squares c t

theorem expandSquares (c : R) (rest : List (R × R)) :
    squares c rest = g2 rest + 2*c*wg rest + c*c*w2 rest := by
  induction rest with
  | nil => simp only [squares, g2, wg, w2]; grind
  | cons x t ih =>
    cases x
    simp only [squares, g2, wg, w2, ih]
    grind

structure Coordinate (R : Type) where
  weight : R
  a : R
  n : R
  rest : List (R × R)

def weightedLoss : List (Coordinate R) → R
  | [] => 0
  | x :: t => x.weight*x.n + weightedLoss t

def weightedPrice : List (Coordinate R) → R
  | [] => 0
  | x :: t => x.weight*(1-x.a*x.a) + weightedPrice t

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

private theorem squareNonnegReal (x : R) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact OrderedRing.mul_nonneg hx hx
  · have h : 0 ≤ -x := by grind
    have := OrderedRing.mul_nonneg h h
    grind

theorem remainingSquares (c : R) (rest : List (R × R)) :
    0 ≤ squares c rest := by
  induction rest with
  | nil => simp [squares]
  | cons x t ih =>
    obtain ⟨w,g⟩ := x
    rw [squares]
    have := squareNonnegReal (g+c*w)
    grind

theorem coordinateBound (a n gamma : R) (rest : List (R × R))
    (unit : a*a + w2 rest = 1)
    (orth : a*n + wg rest = 0)
    (contraction : n*n + g2 rest ≤ gamma*n)
    (hg : 0 ≤ gamma) :
    n ≤ gamma*(1-a*a) := by
  have h₁ := remainingSquares (gamma*a) rest
  rw [expandSquares, show wg rest = -(a*n) by grind,
      show w2 rest = 1-a*a by grind] at h₁
  have h₂ := squareNonnegReal (n-gamma+gamma*a*a)
  have hc : 0 ≤ n*n + g2 rest - 2*gamma*n + gamma*gamma*(1-a*a) := by grind
  by_cases hz : gamma = 0
  · subst gamma
    have h₀ := remainingSquares (0:R) rest
    rw [expandSquares] at h₀
    by_cases hn : n ≤ 0
    · grind
    · have hnp : 0 < n := by grind
      have := OrderedRing.mul_pos hnp hnp
      grind
  · by_cases goal : n ≤ gamma*(1-a*a)
    · exact goal
    · have hgp : 0 < gamma := by grind
      have hgap : 0 < n-gamma*(1-a*a) := by grind
      have := OrderedRing.mul_pos hgp hgap
      grind

def admissible (gamma : R) (x : Coordinate R) : Prop :=
  0 ≤ x.weight ∧ x.a*x.a + w2 x.rest = 1 ∧ x.a*x.n + wg x.rest = 0 ∧
  x.n*x.n + g2 x.rest ≤ gamma*x.n

theorem compressedNorm (gamma : R) (xs : List (Coordinate R))
    (hg : 0 ≤ gamma) (inputs : ∀ x ∈ xs, admissible gamma x) :
    weightedLoss xs ≤ gamma * weightedPrice xs := by
  induction xs with
  | nil => simp only [weightedLoss, weightedPrice]; grind
  | cons x t ih =>
    have h := inputs x (by simp)
    obtain ⟨weight, unit, orth, op⟩ := h
    have hb := coordinateBound x.a x.n gamma x.rest unit orth op hg
    have hx := OrderedRing.mul_le_mul_of_nonneg_left hb weight
    have ht := ih (fun y hy => inputs y (by simp [hy]))
    rw [weightedLoss, weightedPrice]
    grind

#print axioms squareNonnegReal
#print axioms expandSquares
#print axioms remainingSquares
#print axioms coordinateBound
#print axioms compressedNorm
end Scan
