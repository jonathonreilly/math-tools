import Init

/- Finite scalar deductions only. No input from a downloaded proof or library. -/
namespace Entrance
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- ln(11/6) >= 2 (5/17 + (5/17)^3/3), by integration (on paper).
theorem logFloor : 3 * (3 * 17^3) < 5 * 2 * (3 * 5 * 17^2 + 5^3) := by decide
theorem decay : 50000 * 2 * 5^64 < 6^64 := by decide

-- h is the defect at successively doubled spatial sizes for a fixed time.
-- z is the terminal defect scaled back by the volume ratio.
theorem carry (n : Nat) (h z : Nat → R)
    (step : ∀ i < n, 8 * h i ≤ h (i+1) + 4)
    (vol : ∀ i < n, z (i+1) = 8 * z i)
    (terminal : h n = z n) (small : 35 * z 0 ≤ 1) : 5 * h 0 ≤ 3 := by
  have inv : ∀ k ≤ n, 7 * h k ≤ 7 * z k + 4 := by
    intro k hk
    suffices back : ∀ d i : Nat, i + d = n → 7 * h i ≤ 7 * z i + 4 by
      exact back (n-k) k (by omega)
    intro d
    induction d with
    | zero =>
      intro i hi
      have : i = n := by omega
      grind
    | succ d ih =>
      intro i hi
      have h1 := ih (i+1) (by omega)
      have h2 := step i (by omega)
      have h3 := vol i (by omega)
      grind
  have h0 := inv 0 (by omega)
  grind

theorem fourSides (a b x : Nat → R) (φ : R)
    (loss : 50000 * a 0 ≤ 1)
    (mono : ∀ i < 4, b i ≤ a i)
    (cross : ∀ i < 3, a (i+1) + 2 * x i = 2 * a i + b i)
    (pos : ∀ i < 3, 0 ≤ x i)
    (tel : φ = 8 * b 0 + 4 * b 1 + 2 * b 2 + b 3) : 100 * φ ≤ 1 := by
  have aux : ∀ i < 3, a (i+1) ≤ 3 * a i := by
    intro i hi
    have h1 := mono i (by omega)
    have h2 := cross i hi
    have h3 := pos i hi
    grind
  have a0 := aux 0 (by decide)
  have a1 := aux 1 (by decide)
  have a2 := aux 2 (by decide)
  have b0 := mono 0 (by decide)
  have b1 := mono 1 (by decide)
  have b2 := mono 2 (by decide)
  have b3 := mono 3 (by decide)
  grind

def total (z : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => total z n + z n

theorem pick (n : Nat) (z : Nat → R)
    (avg : 35 * total z (n+1) ≤ total (fun _ => (1:R)) (n+1)) : ∃ i ≤ n, 35 * z i ≤ 1 := by
  by_cases hex : ∃ i ≤ n, 35 * z i ≤ 1
  · exact hex
  have big : ∀ i ≤ n, 1 < 35 * z i := by grind
  have lower : ∀ k ≤ n, total (fun _ => (1:R)) (k+1) < 35 * total z (k+1) := by
    intro k
    induction k with
    | zero =>
      intro _
      have b := big 0 (by omega)
      simp only [total]
      grind
    | succ k ih =>
      intro hk
      have b := big (k+1) hk
      have t := ih (by omega)
      change total (fun _ => (1:R)) (k+1) + 1 < 35 * (total z (k+1) + z (k+1))
      grind
  have hx := lower n (by omega)
  grind

-- Rows are numbered 0,...,n. Row i starts with spatial width 2^(7+i).
-- lift packages just the analytic, fixed-spatial-box time estimate.
theorem entrance (n : Nat) (h z a b x : Nat → Nat → R) (φ : Nat → R)
    (step : ∀ i ≤ n, ∀ j < n-i, 8 * h i j ≤ h i (j+1) + 4)
    (vol : ∀ i ≤ n, ∀ j < n-i, z i (j+1) = 8 * z i j)
    (terminal : ∀ i ≤ n, h i (n-i) = z i (n-i))
    (avg : 35 * total (fun i => z i 0) (n+1) ≤ total (fun _ => (1:R)) (n+1))
    (lift : ∀ i ≤ n, 5 * h i 0 ≤ 3 → 50000 * a i 0 ≤ 1)
    (mono : ∀ i ≤ n, ∀ j < 4, b i j ≤ a i j)
    (cross : ∀ i ≤ n, ∀ j < 3, a i (j+1) + 2 * x i j = 2 * a i j + b i j)
    (pos : ∀ i ≤ n, ∀ j < 3, 0 ≤ x i j)
    (tel : ∀ i ≤ n, φ i = 8 * b i 0 + 4 * b i 1 + 2 * b i 2 + b i 3) :
    ∃ i ≤ n, 100 * φ i ≤ 1 := by
  obtain ⟨i, hi, hz⟩ := pick n (fun i => z i 0) avg
  have hh := carry (n-i) (h i) (z i) (step i hi) (vol i hi) (terminal i hi) hz
  exact ⟨i, hi, fourSides (a i) (b i) (x i) (φ i) (lift i hi hh)
    (mono i hi) (cross i hi) (pos i hi) (tel i hi)⟩

-- The second test. S, S' are the two excess traces, b is unnormalized.
theorem overlapStep (s s' b : R)
    (energy : s ≤ 2 * (s - s') + 2 * b)
    (bad : 8 * b ≤ s) : 8 * s' ≤ 5 * s := by grind

theorem overlapBudget : 100000 * 65536 * 5^63 < 8^63 := by decide

#print axioms logFloor
#print axioms decay
#print axioms carry
#print axioms fourSides
#print axioms pick
#print axioms entrance
#print axioms overlapStep
#print axioms overlapBudget
end Entrance
