import Std
open Lean.Grind
namespace Purity

-- Integrals on weighted finite lists. The weights may be masses of prefixes.
def total (l : List Rat) := l.foldr (· + ·) 0

theorem total_cons (a : Rat) (l : List Rat) :
    total (a :: l) = a + total l := rfl

theorem total_zero : total [] = 0 := rfl

-- At each parent, square-root densities x and y are expressed relative
-- to the same dominating measure. An entry stores (mass, x, y).
abbrev Row := Rat × Rat × Rat
def left (r : Row) := r.1 * r.2.1 ^ 2
def right (r : Row) := r.1 * r.2.2 ^ 2
def overlap (r : Row) := r.1 * r.2.1 * r.2.2
def diff (r : Row) := r.1 * (r.2.1 - r.2.2) ^ 2

theorem finiteSquare (l : List Row) :
    total (l.map diff) =
      total (l.map left) + total (l.map right) - 2 * total (l.map overlap) := by
  induction l with
  | nil => decide +kernel
  | cons r l ih =>
    simp only [List.map_cons, total_cons]
    rw [ih]
    unfold left right overlap diff
    grind only

theorem conditionalCost (l : List Row) (u v : Rat)
    (h : total (l.map left) = 1) (k : total (l.map right) = 1) :
    2 * (u*v - u*v * total (l.map overlap)) = u*v * total (l.map diff) := by
  rw [finiteSquare, h, k]
  grind only

-- Each refinement replaces a prefix of overlap mass a by children
-- of combined overlap mass b. Accumulate the loss additively.
inductive Refinement : Rat → Rat → Rat → Prop where
  | start (x : Rat) : Refinement x x 0
  | split {x y c : Rat} (prev : Refinement x y c)
      (l : List Row) (u v : Rat)
      (h : total (l.map left) = 1) (k : total (l.map right) = 1) :
    Refinement x (y - u*v + u*v * total (l.map overlap))
      (c + u*v * total (l.map diff))

theorem chain {x y c : Rat} (steps : Refinement x y c) : c = 2 * (x - y) := by
  induction steps with
  | start => grind
  | split _ l u v h k ih =>
    have e := conditionalCost l u v h k
    grind

theorem quadraticLoss (a : Rat) (lo : 0 ≤ a) (hi : a ≤ 1) :
    1-a ≤ 1-a^2 ∧ 1-a^2 ≤ 2*(1-a) := by
  have h₁ := (Rat.le_iff_sub_nonneg a 1).mp hi
  constructor
  · rw [Rat.le_iff_sub_nonneg, show 1-a^2-(1-a) = a*(1-a) by grind only]
    exact Rat.mul_nonneg lo h₁
  · rw [Rat.le_iff_sub_nonneg, show 2*(1-a)-(1-a^2) = (1-a)*(1-a) by grind only]
    exact Rat.mul_nonneg h₁ h₁

def d1 (r : Rat × Rat) := r.1 * (1-r.2)
def d2 (r : Rat × Rat) := r.1 * (1-r.2^2)

theorem weighted (l : List (Rat × Rat))
    (valid : ∀ r ∈ l, 0 ≤ r.1 ∧ 0 ≤ r.2 ∧ r.2 ≤ 1) :
    total (l.map d1) ≤ total (l.map d2) ∧
    total (l.map d2) ≤ 2 * total (l.map d1) := by
  induction l with
  | nil => decide +kernel
  | cons r l ih =>
    have ⟨p,lo,hi⟩ := valid r (by simp)
    have ⟨h,k⟩ := quadraticLoss r.2 lo hi
    have a : d1 r ≤ d2 r := Rat.mul_le_mul_of_nonneg_left h p
    have b : d2 r ≤ 2*d1 r := by
      unfold d1 d2
      rw [show 2*(r.1*(1-r.2)) = r.1*(2*(1-r.2)) by grind only]
      exact Rat.mul_le_mul_of_nonneg_left k p
    have ⟨i,j⟩ := ih (fun s hs => valid s (List.mem_cons_of_mem _ hs))
    simp only [List.map_cons, total_cons]
    rw [Rat.mul_add]
    grind

theorem telescope {R : Type} [CommRing R] (a b c d e : R) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by grind only

-- Four rectangle costs with each B at most 1/3200.
theorem budget : (15:Rat)/1599 < 1/100 := by decide +kernel

-- K = [[4,3],[3,4]]. Each normalized row has squared norm 1.
theorem example2 :
    let a : Rat := (4*3+3*4)/25
    let r := (1+a^2)/2
    let b := (1-a)/2
    r = 2402/2500 ∧ b = 1/50 ∧ 1-r = 49/25*b := by decide +kernel

#print axioms chain
#print axioms quadraticLoss
#print axioms weighted
#print axioms telescope
#print axioms budget
#print axioms example2
end Purity
