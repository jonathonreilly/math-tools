import Std

/- Lean 4.37.1, kernel-checkable reductions only. No Yang–Mills axiom
   or formalization of the source papers is imported. -/
namespace Harvest
open Std Lean.Grind

-- The four coefficients in the rank defect of §8 (family 345).
theorem regularCut (a r prev curr : Int) (h : curr ≤ r) :
    2 * (a-r) - 2 * (a-curr) - (a-prev) + (a+r-prev-curr) = curr-r ∧
    2 * (a-r) - 2 * (a-curr) - (a-prev) + (a+r-prev-curr) ≤ 0 := by
  omega

theorem exceptionalCut (m l x y z : Int)
    (hl : -m ≤ l ∧ l ≤ m) (hx : -m ≤ x ∧ x ≤ m)
    (hy : -m ≤ y ∧ y ≤ m) (hz : -m ≤ z ∧ z ≤ m) :
    -6*m ≤ 2*l-2*x-y+z ∧ 2*l-2*x-y+z ≤ 6*m := by
  omega

-- Rounded windows for the long degree string of §9.2.
theorem shiftWindows (a b i k j e : Nat)
    (hi : a+10*b ≤ i ∧ i < a+15*b)
    (hk : a+20*b ≤ k ∧ k < a+22*b)
    (hj : a+43*b ≤ j ∧ j < a+45*b) (he : k < e) :
    i ≤ k ∧ 2*k+40*b ≤ 2*j ∧ j < i+40*b ∧
    i+40*b < a+55*b ∧ a+60*b < e+40*b := by
  omega

-- Partner losses and their equality case in §10.
theorem doublingSlack (b₁ b₂ v₁ v₂ ve n j h : Int)
    (hj : 0 ≤ j) (hh : h ≤ n) (hb : b₂-b₁ = 2*(n+j))
    (hv : v₂ = ve+n+h) (he : ve-j ≤ v₁) :
    j+(n-h) ≤ (b₂-v₂)-(b₁-v₁) ∧
    (b₂-v₂ ≤ b₁-v₁ → j = 0 ∧ n = h) := by
  omega

-- Graph complement in the strengthening of family 323 §9.1.
-- s is the quotient coordinate in the bidual, q and b are Q* and B*.
theorem graphCoordinate {D W : Type} [IntModule D] [IntModule W]
    (s : D → W) (q b : W → D)
    (sub : ∀ x y, s (x-y) = s x - s y)
    (sq : ∀ w, s (q w) = w) (sb : ∀ w, s (b w) = 0)
    (d : D) (w : W) :
    s (d - (q w - b w)) = 0 ↔ s d = w := by
  rw [sub, sub, sq, sb]
  grind

section Trace
variable {R : Type} [IntModule R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedAdd R]

def total {I : Type} (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | i :: rest => f i + total rest f

-- Sum in an eigenbasis of the shifted matrix. The two constant sums are
-- N copies of eta and one M for each exceptional direction, respectively.
theorem traceCap {I : Type} (xs : List I) (b g : I → R) (hot : I → Bool)
    (eta M : R) (he : 0 ≤ eta) (hg : ∀ i, 0 ≤ g i)
    (large : ∀ i, hot i = true → b i ≤ M + g i)
    (small : ∀ i, hot i = false → b i ≤ eta) :
    total xs b ≤ total xs (fun _ => eta) +
      total xs (fun i => if hot i then M else 0) + total xs g := by
  induction xs with
  | nil => simp [total] <;> grind
  | cons i xs ih =>
    have gi := hg i
    cases h : hot i with
    | true =>
      have bi := large i h
      simp only [total, h, ite_true]
      grind
    | false =>
      have bi := small i h
      simp only [total, h, Bool.false_eq_true, ite_false]
      grind

-- dN is the unnormalized trace, etaN the threshold charge, mr the rank
-- charge. This formulation avoids division, in particular at small N.
theorem positiveFraction (dN etaN mr tail : R)
    (ht : dN ≤ etaN + mr + tail)
    (he : etaN + etaN + etaN + etaN ≤ dN)
    (hg : tail + tail + tail + tail ≤ dN) :
    dN ≤ mr + mr := by
  grind
end Trace

#print axioms regularCut
#print axioms exceptionalCut
#print axioms shiftWindows
#print axioms doublingSlack
#print axioms graphCoordinate
#print axioms traceCap
#print axioms positiveFraction
end Harvest
