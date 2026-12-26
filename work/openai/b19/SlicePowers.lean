import Init

/- Convexity used twice in the slice comparison.
   No matrix theory, infinite sums or measure theory is assumed here. -/
open Std Lean.Grind
namespace SlicePowers

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- The slope at a of x ↦ xⁿ. This recurrence avoids division at a = 0.
def slope (a : R) : Nat → R
  | 0 => 0
  | n+1 => a^n + a * slope a n

theorem monotonePow (n : Nat) {x y : R} (hx : 0 ≤ x) (h : x ≤ y) :
    0 ≤ x^n ∧ x^n ≤ y^n := by
  induction n with
  | zero => grind
  | succ n ih =>
    have h₁ := OrderedRing.mul_nonneg ih.1 hx
    have h₂ := OrderedRing.mul_nonneg (a := y^n - x^n) (b := y) (by grind) (by grind)
    have h₃ := OrderedRing.mul_nonneg (a := x^n) (b := y - x) ih.1 (by grind)
    rw [Semiring.pow_succ, Semiring.pow_succ]
    grind

theorem tangent (n : Nat) (a x : R) (ha : 0 ≤ a) (hx : 0 ≤ x) :
    a^n + (x-a) * slope a n ≤ x^n := by
  induction n with
  | zero => simp only [slope]; grind
  | succ n ih =>
    have hc : 0 ≤ (x-a) * (x^n-a^n) := by
      by_cases h : a ≤ x
      · have hn := (monotonePow n ha h).2
        exact OrderedRing.mul_nonneg (by grind) (by grind)
      · have hn := (monotonePow n hx (show x ≤ a by grind)).2
        have ht := OrderedRing.mul_nonneg (a := a-x) (b := a^n-x^n) (by grind) (by grind)
        grind
    have hd := OrderedRing.mul_nonneg (a := x^n - (a^n + (x-a)*slope a n))
      (b := a) (by grind) ha
    rw [Semiring.pow_succ, Semiring.pow_succ, slope]
    grind

variable {ι : Type}

def avg (s : List ι) (w x : ι → R) : R :=
  s.foldr (fun i acc => w i * x i + acc) 0

theorem sumTangent (n : Nat) (s : List ι) (w x : ι → R) (a : R)
    (ha : 0 ≤ a) (hw : ∀ i, 0 ≤ w i) (hx : ∀ i, 0 ≤ x i) :
    avg s w (fun _ => 1) * a^n + (avg s w x - avg s w (fun _ => 1) * a) *
        slope a n ≤ avg s w (fun i => x i ^ n) := by
  induction s with
  | nil => simp only [avg, List.foldr_nil]; grind
  | cons i s ih =>
    have ht := tangent n a (x i) ha (hx i)
    have h := OrderedRing.mul_nonneg (a := w i)
      (b := x i ^ n - (a^n + (x i-a)*slope a n)) (hw i) (by grind)
    change (w i * 1 + avg s w (fun _ => 1)) * a^n +
      (w i * x i + avg s w x - (w i * 1 + avg s w (fun _ => 1)) * a) *
        slope a n ≤ w i * x i ^ n + avg s w (fun j => x j ^ n)
    grind

theorem jensen (n : Nat) (s : List ι) (w x : ι → R) (hw : ∀ i, 0 ≤ w i)
    (hx : ∀ i, 0 ≤ x i) (prob : avg s w (fun _ => 1) = 1) :
    (avg s w x)^n ≤ avg s w (fun i => x i ^ n) := by
  have ha : 0 ≤ avg s w x := by
    clear prob
    induction s with
    | nil => exact le_refl _
    | cons i s ih =>
      change 0 ≤ w i * x i + avg s w x
      have hn := OrderedRing.mul_nonneg (hw i) (hx i)
      grind
  have h := sumTangent n s w x (avg s w x) ha hw hx
  rw [prob] at h
  grind

-- Numerator bookkeeping for the logarithm of the partition function ratio.
-- V = D n and n ≤ V/3. The two logs are bounded by 3/2 and 6.
theorem logCost (V n l r t : R) (n0 : 0 ≤ n) (h : 3*n ≤ V)
    (hl : 2*l ≤ 3) (hr : r ≤ 6) :
    18*(V-n)*(l-3*t) + 32*V + 6*(3*V+n)*(r+3*t) ≤ 180*V + 72*n*t := by
  have h₁ := OrderedRing.mul_nonneg (a := V-n) (b := 3-2*l) (by grind) (by grind)
  have h₂ := OrderedRing.mul_nonneg (a := 3*V+n) (b := 6-r) (by grind) (by grind)
  grind

end SlicePowers

#print axioms SlicePowers.tangent
#print axioms SlicePowers.jensen
#print axioms SlicePowers.logCost
