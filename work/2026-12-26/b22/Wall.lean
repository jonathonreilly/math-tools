-- Ordered-ring form, so sums and all divisions can be kept exact.
import Init
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Wall
variable {R I Y : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- A positive linear sum. No assumption about its total mass here.
structure SumLaw (I R : Type) [CommRing R] [LE R] where
  val : (I → R) → R
  add : ∀ f g, val (fun i => f i + g i) = val f + val g
  scale : ∀ (c : R) f, val (fun i => c * f i) = c * val f
  mono : ∀ f g, (∀ i, f i ≤ g i) → val f ≤ val g

theorem square_average (E : SumLaw I R) (one : E.val (fun _ => 1) = 1)
    (f : I → R) : (E.val f)^2 ≤ E.val (fun i => (f i)^2) := by
  let m := E.val f
  have h := E.mono (fun i => (2*m)*f i)
    (fun i => (f i)^2 + m^2 * 1) (by
      intro i
      have ss := sq_nonneg (a := f i - m)
      grind)
  rw [E.scale, E.add, E.scale, one] at h
  dsimp [m] at h
  grind

-- a,b are square roots of the two row densities at one output.
-- f is the difference of the coupled conditional densities there.
theorem point (E : SumLaw I R) (one : E.val (fun _ => 1) = 1) (f : I → R)
    (a b d cost : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ cost)
    (resid : a^2-b^2 = d * E.val f)
    (price : (a^2+b^2)*cost = d^2 * E.val (fun i => (f i)^2)) :
    (a-b)^2 ≤ cost := by
  have h := mul_le_mul_of_nonneg_left (square_average E one f) (sq_nonneg (a := d))
  have h1 : (a^2-b^2)^2 ≤ (a^2+b^2)*cost := by
    rw [resid, price]
    have e : (d * E.val f)^2 = d^2 * (E.val f)^2 := by grind
    rw [e]
    exact h
  have h2 := mul_nonneg (mul_nonneg ha hb) (sq_nonneg (a := a-b))
  have h3 : (a^2+b^2)*(a-b)^2 ≤ (a^2+b^2)*cost := by grind
  by_cases hz : a = b
  · grind
  have hp : 0 < a^2+b^2 := by
    have sa := sq_nonneg (a := a)
    have sb := sq_nonneg (a := b)
    by_cases h0 : a = 0
    · have := sq_pos (a := b) (by grind)
      grind
    · have := sq_pos h0
      grind
  apply Classical.byContradiction
  intro bad
  have h4 : cost < (a-b)^2 := by grind
  have := mul_lt_mul_of_pos_left h4 hp
  grind

theorem pair_loss (E : SumLaw I R) (one : E.val (fun _ => 1) = 1)
    (Ysum : SumLaw Y R) (f : Y → I → R) (a b cost : Y → R) (d : R)
    (ha : ∀ y, 0 ≤ a y) (hb : ∀ y, 0 ≤ b y) (hc : ∀ y, 0 ≤ cost y)
    (normA : Ysum.val (fun y => (a y)^2) = 1)
    (normB : Ysum.val (fun y => (b y)^2) = 1)
    (resid : ∀ y, (a y)^2-(b y)^2 = d * E.val (f y))
    (price : ∀ y, ((a y)^2+(b y)^2)*cost y = d^2 * E.val (fun i => (f y i)^2)) :
    1 - (Ysum.val (fun y => a y * b y))^2 ≤ Ysum.val cost := by
  have h := Ysum.mono (fun y => (a y)^2 + (b y)^2)
    (fun y => cost y + 2*(a y*b y)) (by
      intro y
      have := point E one (f y) (a y) (b y) d (cost y) (ha y) (hb y) (hc y) (resid y) (price y)
      grind)
  rw [Ysum.add, normA, normB, Ysum.add, Ysum.scale] at h
  have := sq_nonneg (a := 1 - Ysum.val (fun y => a y*b y))
  grind

#print axioms square_average
#print axioms point
#print axioms pair_loss
end Wall
