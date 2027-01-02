import Std

/- Scalar accounting for the rank-one sector test.
   Sector projections and the Fourier model are identified by hand. -/
namespace Sectors
open Lean Grind OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

theorem powOrder {a b : R} (n : Nat) (ha : 0 ≤ a) (hab : a ≤ b) :
    0 ≤ a^n ∧ a^n ≤ b^n := by
  induction n with
  | zero => simp only [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    have x := mul_nonneg ih.1 ha
    have y := mul_le_mul_of_nonneg_left hab ih.1
    have z := mul_le_mul_of_nonneg_right ih.2 (show 0 ≤ b by grind)
    grind

theorem powerSplit {x y : R} (n : Nat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x^(n+1) + y^(n+1) ≤ (x+y)^(n+1) := by
  have a := mul_le_mul_of_nonneg_right (powOrder n hx (show x ≤ x+y by grind)).2 hx
  have b := mul_le_mul_of_nonneg_right (powOrder n hy (show y ≤ x+y by grind)).2 hy
  simp only [Semiring.pow_succ]
  grind

theorem sectorPower (n : Nat) (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ xs.sum ∧ (xs.map (fun x => x^(n+1))).sum ≤ xs.sum^(n+1) := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.sum_nil, Semiring.pow_succ, Semiring.mul_zero]
    grind
  | cons x xs ih =>
    have a := h x (List.mem_cons_self ..)
    have b := ih (fun z hz => h z (List.mem_cons_of_mem _ hz))
    have c := powerSplit n a b.1
    simp only [List.map_cons, List.sum_cons]
    grind

-- k lower-bounds the neutral leading eigenvalue l, w is the neutral trace.
-- C bounds the sum of the powered charged traces from above.
theorem rankOne (n : Nat) {k l w C F : R}
    (hk : 0 ≤ k) (hl : k ≤ l) (hw : l ≤ w)
    (hf : F ≤ (w-l)^(n+1)+C)
    (hb : 3000*((w-k)^(n+1)+C) ≤ k^(n+1)) :
    3000*F ≤ l^(n+1) := by
  have a := (powOrder (n+1) hk hl).2
  have b := (powOrder (n+1) (show 0 ≤ w-l by grind) (show w-l ≤ w-k by grind)).2
  grind

theorem separated :
    let k : Rat := 2/5
    let u : Rat := 1/10
    let c : Rat := 1/14
    k+u+7*c = 1 ∧ k=4*u ∧ c<u ∧ k<7*c ∧ 1-k>k ∧
    3000*(u^7+7*c^7) ≤ k^7 ∧ 3000*(u^6+7*c^6)>k^6 ∧
    (k+u-c) = 3/7 := by decide +kernel
#print axioms powOrder
#print axioms powerSplit
#print axioms sectorPower
#print axioms rankOne
#print axioms separated
end Sectors
