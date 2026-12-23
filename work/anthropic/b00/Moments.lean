import Init
/- For a self-adjoint contraction K the intended inputs are
   x n = ‖K^(2n)u‖² and y n = ‖K^(2n+1)u‖².
   The analytic interpretation of these scalar identities is by hand.
   Arch is an explicit Archimedean hypothesis. No limit or spectral
   decomposition is an input. -/
namespace Moments
open Std Lean.Grind
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def evenGrad (x y : Nat → R) (n : Nat) : R := x n - 2*y n + x (n+1)
def oddGrad (x y : Nat → R) (n : Nat) : R := y n - 2*x (n+1) + y (n+1)
def normTest (x : Nat → R) (n : Nat) : R := x n - 2*x (n+1) + x (n+2)
def endpoint (x y : Nat → R) (n : Nat) : R := normTest x n - normTest y n
def forecast (x y : Nat → R) (n : Nat) : R :=
  normTest x n - 2 * (oddGrad x y n + evenGrad x y (n+1))
def residual (x y : Nat → R) (c : R) (n : Nat) : R :=
  (1-c) * evenGrad x y n - c * oddGrad x y n

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem telescope (x y : Nat → R) (c : R) (n : Nat) :
    residual x y c n - residual x y c (n+1) =
    forecast x y n - c * endpoint x y n := by
  unfold residual forecast endpoint normTest evenGrad oddGrad
  grind

def copies (a : R) : Nat → R
  | 0 => 0
  | n+1 => copies a n + a

theorem gradient_rate (x y varMid : Nat → R) (c : R)
    (arch : ∀ a b : R, 0 < a → ∃ n : Nat, b < copies a n)
    (hc : 0 ≤ c) (hc' : c ≤ 1)
    (ypos : ∀ n, 0 ≤ y n) (dec : ∀ n, y n ≤ x n)
    (oddDec : ∀ n, y (n+1) ≤ y n)
    (square : ∀ n, 0 ≤ evenGrad x y n)
    (bridge : ∀ n, c * endpoint x y n ≤ varMid n)
    (predict : ∀ n, varMid n ≤ forecast x y n) :
    c * oddGrad x y 0 ≤ (1-c) * evenGrad x y 0 := by
  have step : ∀ n, residual x y c (n+1) ≤ residual x y c n := by
    intro n
    have h := telescope x y c n
    have hp := le_trans (bridge n) (predict n)
    grind
  have mono : ∀ n, residual x y c n ≤ residual x y c 0 := by
    intro n
    induction n with
    | zero => exact le_refl _
    | succ n ih => exact le_trans (step n) ih
  have hdrop : ∀ n, y (n+1) ≤ y n + residual x y c 0 := by
    intro n
    have h1 := OrderedRing.mul_nonneg (show 0 ≤ 1-c by grind) (square n)
    have h2 : oddGrad x y n ≤ y n - y (n+1) := by
      have h := dec (n+1)
      unfold oddGrad
      grind
    have h3 := OrderedRing.mul_le_mul_of_nonneg_left h2 hc
    have h4 := mono n
    unfold residual at h4 ⊢
    have h5 := oddDec n
    have h6 := OrderedRing.mul_le_mul_of_nonneg_right hc' (show 0 ≤ y n - y (n+1) by grind)
    grind
  have many : ∀ n : Nat, y n ≤ y 0 - copies (-residual x y c 0) n := by
    intro n
    induction n with
    | zero =>
      rw [copies]
      grind
    | succ n ih =>
      have h := hdrop n
      rw [copies]
      grind
  apply Classical.byContradiction
  intro bad
  have neg : 0 < -residual x y c 0 := by
    unfold residual
    grind
  obtain ⟨n,hn⟩ := arch _ (y 0) neg
  have h := many n
  have h' := ypos n
  grind

#print axioms telescope
#print axioms gradient_rate
end Moments
