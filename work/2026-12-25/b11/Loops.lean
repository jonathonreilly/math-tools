import Std

/- The finite inequality for any number of padded loop shapes and origins.
   The assumptions are metric one-step bounds, a sum of squared displacements
   at each origin, and the energy bound for each translated step. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace LoopBound
variable {R : Type} [CommRing R]

def total : Nat → (Nat → R) → R
  | 0, _ => 0
  | n+1, f => total n f + f n

theorem scale (n : Nat) (c : R) (f : Nat → R) :
    total n (fun i => c * f i) = c * total n f := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih => simp only [total, ih]; grind

def size (n : Nat) : R := total n (fun _ => (1 : R))

theorem constTotal (n : Nat) (c : R) :
    total n (fun _ => c) = (size n : R) * c := by
  unfold size
  induction n with
  | zero => simp only [total]; grind
  | succ n ih => simp only [total, ih]; grind

theorem addTotal (n : Nat) (f g : Nat → R) :
    total n (fun i => f i + g i) = total n f + total n g := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih => simp only [total, ih]; grind

theorem exchange (m n : Nat) (f : Nat → Nat → R) :
    total m (fun i => total n (f i)) = total n (fun j => total m (fun i => f i j)) := by
  induction m with
  | zero => simp only [total, constTotal]; grind
  | succ m ih =>
    change total m (fun i => total n (f i)) + total n (f m) =
      total n (fun j => total m (fun i => f i j) + f m j)
    rw [ih, addTotal]

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem mono (n : Nat) (f g : Nat → R) (h : ∀ i, i < n → f i ≤ g i) :
    total n f ≤ total n g := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih =>
    have h₁ := ih (fun i hi => h i (by omega))
    have h₂ := h n (by omega)
    simp only [total]; grind

theorem sq (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · have h' : x ≤ 0 := by grind
    exact mul_nonneg_of_nonpos_of_nonpos h' h'

theorem cauchy (n : Nat) (f : Nat → R) :
    total n f * total n f ≤ (size n : R) * total n (fun i => f i * f i) := by
  have one (i : Nat) :
      (2 * total n f) * f i ≤ (size n : R) * (f i * f i) + total n (fun j => f j * f j) := by
    have h := mono n (fun j => (2 * f i) * f j)
      (fun j => f i * f i + f j * f j) (by
        intro j hj
        have := sq (f i - f j)
        grind)
    rw [scale, addTotal n (fun _ => f i * f i) (fun j => f j * f j), constTotal] at h
    grind
  have h := mono n (fun i => (2 * total n f) * f i)
    (fun i => (size n : R) * (f i * f i) + total n (fun j => f j * f j)) (fun i _ => one i)
  rw [scale, addTotal, scale n (size n : R) (fun i => f i * f i), constTotal] at h
  grind

theorem walk (n : Nat) (d f : Nat → R) (start : d 0 = 0)
    (step : ∀ j, j < n → d (j+1) ≤ d j + f j) :
    d n ≤ total n f := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih =>
    have p := ih (fun i hi => step i (by omega))
    have q := step n (by omega)
    rw [total]; grind

theorem size_nonneg (n : Nat) : (0 : R) ≤ (size n : R) := by
  unfold size
  induction n with
  | zero => simp only [total]; grind
  | succ n ih => simp only [total]; grind

theorem oneLoop (sites n : Nat) (E : R) (d f : Nat → Nat → R)
    (start : ∀ x, x < sites → d x 0 = 0)
    (step : ∀ x, x < sites → ∀ j, j < n → d x (j+1) ≤ d x j + f x j)
    (finish : ∀ x, x < sites → 0 ≤ d x n)
    (energy : ∀ j, j < n → total sites (fun x => f x j * f x j) ≤ E) :
    total sites (fun x => d x n * d x n) ≤ (size n : R) * ((size n : R) * E) := by
  have h := mono sites (fun x => d x n * d x n)
    (fun x => (size n : R) * total n (fun j => f x j * f x j)) (by
      intro x hx
      have p := walk n (d x) (f x) (start x hx) (step x hx)
      have q := finish x hx
      have a := mul_le_mul_of_nonneg_left p q
      have b := mul_le_mul_of_nonneg_right p (show 0 ≤ total n (f x) by grind)
      have c := cauchy n (f x)
      grind)
  rw [scale, exchange sites n (fun x j => f x j * f x j)] at h
  have v := mono n (fun j => total sites (fun x => f x j * f x j)) (fun _ => E) energy
  rw [constTotal] at v
  have nn := size_nonneg (R := R) n
  have b := mul_le_mul_of_nonneg_left v nn
  grind

theorem pinning (sites loops n : Nat) (a E : R) (u : Nat → R)
    (d f : Nat → Nat → Nat → R)
    (start : ∀ i, i < loops → ∀ x, x < sites → d i x 0 = 0)
    (step : ∀ i, i < loops → ∀ x, x < sites → ∀ j, j < n →
      d i x (j+1) ≤ d i x j + f i x j)
    (finish : ∀ i, i < loops → ∀ x, x < sites → 0 ≤ d i x n)
    (energy : ∀ i, i < loops → ∀ j, j < n →
      total sites (fun x => f i x j * f i x j) ≤ E)
    (detect : ∀ x, x < sites →
      a * u x ≤ total loops (fun i => d i x n * d i x n)) :
    a * total sites u ≤ (size loops : R) * ((size n : R) * ((size n : R) * E)) := by
  have h := mono sites (fun x => a * u x)
    (fun x => total loops (fun i => d i x n * d i x n)) detect
  rw [scale, exchange sites loops (fun x i => d i x n * d i x n)] at h
  have v := mono loops (fun i => total sites (fun x => d i x n * d i x n))
    (fun _ => (size n : R) * ((size n : R) * E)) (fun i hi =>
      oneLoop sites n E (d i) (f i) (start i hi) (step i hi) (finish i hi) (energy i hi))
  rw [constTotal] at v
  grind

#print axioms pinning
end LoopBound
