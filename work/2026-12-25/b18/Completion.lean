import Std

/- Finite power comparison for trace completion. The analytic proof
   for real powers and Hilbert-space min–max are given in the card. -/
namespace Completion
open Lean Grind OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

theorem powPair (n : Nat) {x y : R} (hx : 0 ≤ x) (hxy : x ≤ y) :
    0 ≤ x^n ∧ x^n ≤ y^n := by
  induction n with
  | zero => simp only [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    have a := mul_nonneg ih.1 hx
    have b := mul_le_mul_of_nonneg_left hxy ih.1
    have c := mul_le_mul_of_nonneg_right ih.2 (show 0 ≤ y by grind)
    grind

theorem moveExcess (n : Nat) {x y d : R} (hx : 0 ≤ x) (hxy : x ≤ y) (hd : 0 ≤ d) :
    y^n + (x+d)^n ≤ (y+d)^n + x^n := by
  induction n with
  | zero => simp only [Semiring.pow_zero]; grind
  | succ n ih =>
    have a := (powPair n hx (show x ≤ x+d by grind)).2
    have b := (powPair n (show 0 ≤ x+d by grind) (show x+d ≤ y+d by grind)).2
    have c := mul_le_mul_of_nonneg_left b hd
    have e := mul_le_mul_of_nonneg_left ih (show 0 ≤ y by grind)
    have f := mul_le_mul_of_nonneg_right hxy (show 0 ≤ (x+d)^n-x^n by grind)
    simp only [Semiring.pow_succ]
    grind

-- For each index after the runner-up, pair (compressed eigenvalue, excess).
def sm (xs : List (R × R)) (f : R × R → R) := (xs.map f).sum

theorem completion (n : Nat) (xs : List (R × R)) {b : R}
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ p.1 ≤ b ∧ 0 ≤ p.2) :
    b^n + sm xs (fun p => (p.1+p.2)^n) ≤
    (b+sm xs Prod.snd)^n + sm xs (fun p => p.1^n) := by
  induction xs generalizing b with
  | nil => simp only [sm, List.map_nil, List.sum_nil, Semiring.add_zero]; grind
  | cons p xs ih =>
    have hp := h p (List.mem_cons_self ..)
    have step := moveExcess n hp.1 hp.2.1 hp.2.2
    have rest := ih (b := b+p.2) (by
      intro q hq
      have ht := h q (List.mem_cons_of_mem _ hq)
      grind)
    unfold sm at *
    simp only [List.map_cons, List.sum_cons]
    rw [← Semiring.add_assoc b p.2]
    grind

-- A case with normalized compression (5,2,1)/10 and deficit 2/10.
theorem calibration :
    let a : Rat := 5/10
    let b : Rat := 2/10
    let c : Rat := 1/10
    let d : Rat := 2/10
    a+b+c+d=1 ∧ a>b+d ∧
    3000*(((b+d)/a)^36+(c/a)^36) ≤ 1 ∧
    3000*(((b+d)/a)^35+(c/a)^35) > 1 ∧
    3000*((b+d)/a)^35*((1-a)/a)>1 := by decide +kernel

-- One mode at least exp(-2π) at period D exceeds the proposed budget,
-- using the analytic comparisons 2π < 7 and exp(1) < 3.
theorem photonFloor : (3 : Nat)^7 < 3000 := by decide +kernel

#print axioms powPair
#print axioms moveExcess
#print axioms completion
#print axioms calibration
#print axioms photonFloor
end Completion
