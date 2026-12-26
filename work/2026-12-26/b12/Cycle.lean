import Std

/- Rational scalar and finite-list inequalities used in cycle-recovery.md.
The lift from probability densities, Hilbert space identities, and Wilson
theory are separate hand arguments. -/
namespace Cycle
abbrev q := Rat

theorem sqpos (a : q) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Rat.mul_nonneg h h
  · have ha : 0 ≤ -a := by grind
    have ht := Rat.mul_nonneg ha ha
    grind

theorem path (a b c d : q) :
    (a - d)^2 ≤ 3 * ((a-b)^2 + (b-c)^2 + (c-d)^2) := by
  have h₁ := sqpos ((a-b) - (b-c))
  have h₂ := sqpos ((b-c) - (c-d))
  have h₃ := sqpos ((a-b) - (c-d))
  grind

def total {α : Type} (xs : List α) (f : α → q) : q :=
  (xs.map f).sum

theorem pathSum {α : Type} (xs : List α) (a b c d : α → q) :
    total xs (fun x => (a x - d x)^2) ≤
    3 * (total xs (fun x => (a x - b x)^2) +
         total xs (fun x => (b x - c x)^2) +
         total xs (fun x => (c x - d x)^2)) := by
  induction xs with
  | nil => simp [total] <;> grind
  | cons x xs ih =>
    have hp := path (a x) (b x) (c x) (d x)
    simp only [total, List.map_cons, List.sum_cons] at *
    grind

theorem pairLoss (a b : q) (ha : a ≤ 1) (hb : b ≤ 1) :
    1 - a*b ≤ (1-a)+(1-b) := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-a by grind) (show 0 ≤ 1-b by grind)
  grind
end Cycle

namespace Cycle

/- Twice a Hilbert-Schmidt pairing is bounded by the two squared norms.
The list can enumerate a product of matrix index sets. -/
theorem twice {α : Type} (xs : List α) (u v : α → q) :
    2 * total xs (fun x => u x * v x) ≤
    total xs (fun x => u x * u x) + total xs (fun x => v x * v x) := by
  induction xs with
  | nil => simp [total] <;> grind
  | cons x xs ih =>
    have h := sqpos (u x - v x)
    simp only [total, List.map_cons, List.sum_cons] at *
    grind

theorem domination {α : Type} (xs : List α) (u v : α → q)
    (hu : ∀ x ∈ xs, 0 ≤ u x) (hv : ∀ x ∈ xs, u x ≤ v x) :
    total xs (fun x => u x*u x) ≤ total xs (fun x => u x*v x) := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [List.forall_mem_cons] at hu hv
    have h := Rat.mul_le_mul_of_nonneg_left hv.1 hu.1
    have rest := ih hu.2 hv.2
    simp only [total, List.map_cons, List.sum_cons] at rest ⊢
    grind

theorem fourLoss (a b c d : q) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hb' : b ≤ 1) (hc : c ≤ 1) (hd : d ≤ 1) (hc0 : 0 ≤ c) :
    1 - (a*b)*(c*d) ≤ (1-a)+(1-b)+(1-c)+(1-d) := by
  have hab := Rat.mul_le_mul_of_nonneg_left hb' ha
  have hcd := Rat.mul_le_mul_of_nonneg_left hd hc0
  have h1 := pairLoss a b ha' hb'
  have h2 := pairLoss c d hc hd
  have h3 := pairLoss (a*b) (c*d) (by grind) (by grind)
  grind

/- a,b are the within-pair product affinities on the two matchings
and m is the affinity between their two product laws. -/
theorem upper (z a m b j₁ j₂ h : q)
    (hp : 1-z ≤ 3*((1-a)+(1-m)+(1-b)))
    (h1 : 1-a ≤ j₁) (h2 : 1-b ≤ j₂) (hm : 1-m ≤ h) :
    1-z ≤ 3*(j₁+j₂+h) := by grind

/- Sum a two-sided bound without dividing by coarse purity. -/
structure Tile where
  w : q
  z : q
  j : q
  h : q

def ok (t : Tile) := 0 ≤ t.w ∧ t.j ≤ 4*(1-t.z) ∧ t.h ≤ 4*(1-t.z) ∧
  1-t.z ≤ 3*(t.j+t.h)

theorem aggregate (ts : List Tile) (ht : ∀ t ∈ ts, ok t) :
    let coarse := total ts Tile.w
    let fine := total ts (fun t => t.w*t.z)
    let cost := total ts (fun t => t.w*(t.j+t.h))
    cost ≤ 8*(coarse-fine) ∧ coarse-fine ≤ 3*cost := by
  induction ts with
  | nil => simp [total] <;> grind
  | cons t ts ih =>
    have rt := ih (by intro x hx; exact ht x (List.mem_cons_of_mem _ hx))
    obtain ⟨hw,hj,hh,hu⟩ := ht t (by simp)
    have hl := Rat.mul_le_mul_of_nonneg_left (show t.j+t.h ≤ 8*(1-t.z) by grind) hw
    have hr := Rat.mul_le_mul_of_nonneg_left hu hw
    simp only [total, List.map_cons, List.sum_cons] at rt ⊢
    grind

theorem budget (p c e : q) (hu : c-p ≤ 3*e)
    (hb : 1600*((1-c)+3*e) ≤ 1) : 1599 ≤ 1600*p := by grind

private theorem prod (a b x y : q) (ha : 0 ≤ x) (hb : 0 ≤ b)
    (hx : x ≤ a) (hy : y ≤ b) : x*y ≤ a*b := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hy ha
  have h2 := Rat.mul_le_mul_of_nonneg_right hx hb
  grind

theorem cylinder (a b c d : q)
    (ha : 1599 ≤ 1600*a) (hb : 1599 ≤ 1600*b)
    (hc : 1599 ≤ 1600*c) (hd : 1599 ≤ 1600*d) :
    100 ≤ 101*(((a*a*b)*(a*a*b)*c)*((a*a*b)*(a*a*b)*c)*d) := by
  let t : q := 1599/1600
  have ht : 0 ≤ t := by unfold t; grind
  have st : t ≤ a := by unfold t; grind
  have u := prod a a t t ht (by grind) st st
  have u0 := Rat.mul_nonneg ht ht
  have v := prod (a*a) b (t*t) t u0 (by grind) u (by unfold t; grind)
  have v0 := Rat.mul_nonneg u0 ht
  have w := prod _ _ _ _ v0 (by grind) v v
  have w0 := Rat.mul_nonneg v0 v0
  have x := prod _ c _ t w0 (by grind) w (by unfold t; grind)
  have x0 := Rat.mul_nonneg w0 ht
  have y := prod _ _ _ _ x0 (by grind) x x
  have z := prod _ d _ t (Rat.mul_nonneg x0 x0) (by grind) y (by unfold t; grind)
  have hcst : 100 ≤ 101*(((t*t*t)*(t*t*t)*t)*((t*t*t)*(t*t*t)*t)*t) := by
    unfold t
    decide +kernel
  grind
/- A residual with all four blocks independent, and a missing corner.
Rows encode which column label was chosen. -/
theorem hiddenBit :
    (1 : q) - 4 * (1/2 * (1/2) * (1/2) * (1/2)) * 2 = 1/2 := by
  decide +kernel

#print axioms domination
#print axioms twice
#print axioms pathSum
#print axioms fourLoss
#print axioms upper
#print axioms aggregate
#print axioms budget
#print axioms cylinder
end Cycle
