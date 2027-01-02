import Std

/- The algebra of the bounded-frequency cross comparison.
   The analytic derivation of the sign hypothesis is in phase-overlap.md. -/
open Std Lean.Grind

namespace Overlap
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

structure Entry (R : Type) where
  a : R
  b : R
  k : R

def mass (f : Entry R → R) : List (Entry R) → R
  | [] => 0
  | e :: es => f e + mass f es

def cost (p q : R) (e : Entry R) := (p * e.b + q * e.a) * (1 - e.k)

theorem rows (p q : R) (hp : 0 ≤ p) (hq : 0 ≤ q) (xs : List (Entry R))
    (h : ∀ e ∈ xs, 0 ≤ e.a ∧ 0 ≤ e.b ∧ e.k ≤ 0) :
    p * mass Entry.b xs + q * mass Entry.a xs ≤ mass (cost p q) xs := by
  induction xs with
  | nil => simp only [mass]; grind
  | cons e es ih =>
    obtain ⟨ha, hb, hk⟩ := h e (by simp)
    have hm : 0 ≤ p * e.b + q * e.a := by
      have := OrderedRing.mul_nonneg hp hb
      have := OrderedRing.mul_nonneg hq ha
      grind
    have hf := OrderedRing.mul_nonneg hm (show 0 ≤ -e.k by grind)
    have ht := ih (fun f hf => h f (by simp [hf]))
    simp only [mass, cost] at *
    grind

theorem cross (p q loss : R) (hp : 9 * p ≤ 8) (hq : 8 ≤ 9 * q)
    (hu : q ≤ 1) (hc : p * (1 - q) + q * (1 - p) ≤ loss) :
    1 ≤ 9 * loss := by
  have := OrderedRing.mul_nonneg (show 0 ≤ 8 - 9 * p by grind)
    (show 0 ≤ 2 * q - 1 by grind)
  grind

theorem finiteCross (p q loss : R) (hp : 9 * p ≤ 8) (hq : 8 ≤ 9 * q)
    (hp0 : 0 ≤ p) (hu : q ≤ 1) (xs : List (Entry R))
    (ma : mass Entry.a xs = 1 - p) (mb : mass Entry.b xs = 1 - q)
    (h : ∀ e ∈ xs, 0 ≤ e.a ∧ 0 ≤ e.b ∧ e.k ≤ 0)
    (hc : mass (cost p q) xs ≤ loss) : 1 ≤ 9 * loss := by
  have ht := rows p q hp0 (by grind) xs h
  rw [ma, mb] at ht
  exact cross p q loss hp hq hu (by grind)

theorem descent (p loss : Nat → R)
    (bound : ∀ i, p i ≤ 1)
    (hit : ∀ i, 9 * p i ≤ 8 → 8 < 9 * p (i+1) →
      p i * (1 - p (i+1)) + p (i+1) * (1 - p i) ≤ loss i)
    (n : Nat) (terminal : 8 < 9 * p n) (passes : ∀ i, i < n → 9 * loss i < 1) :
    8 < 9 * p 0 := by
  induction n with
  | zero => exact terminal
  | succ n ih =>
    apply ih _ (fun i hi => passes i (by omega))
    by_cases h : 9 * p n ≤ 8
    · have hb := cross _ _ _ h (by exact Preorder.le_of_lt terminal)
        (bound (n+1)) (hit n h terminal)
      have := passes n (by omega)
      grind
    · grind

def total : List R → R
  | [] => 0
  | x :: xs => x + total xs

def sq (x : R) := x * x

theorem sqSum (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ total xs ∧ total (xs.map sq) ≤ total xs * total xs := by
  induction xs with
  | nil => simp only [total, List.map]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    obtain ⟨h0, hs⟩ := ih (fun y hy => h y (by simp [hy]))
    have := OrderedRing.mul_nonneg hx h0
    simp only [List.map, total, sq]
    grind

theorem four (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) (small : 8 * total xs ≤ 1) :
    4096 * total ((xs.map sq).map sq) ≤ 1 := by
  obtain ⟨h0, hs⟩ := sqSum xs h
  have bound : 64 * total (xs.map sq) ≤ 1 := by
    have := OrderedRing.mul_le_mul_of_nonneg_right small h0
    grind
  obtain ⟨h1, hf⟩ := sqSum (xs.map sq) (by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    exact OrderedRing.mul_nonneg (h x hx) (h x hx))
  have := OrderedRing.mul_le_mul_of_nonneg_right bound h1
  grind

theorem budget (a b c d e : R)
    (h0 : 4096 * (2 * a - b) ≤ 2) (h1 : 4096 * (2 * b - c) ≤ 2)
    (h2 : 4096 * (2 * c - d) ≤ 2) (h3 : 4096 * (2 * d - e) ≤ 2) :
    100 * (16 * a - e) < 1 := by
  grind

#print axioms finiteCross
#print axioms descent
#print axioms four
#print axioms budget
end Overlap
