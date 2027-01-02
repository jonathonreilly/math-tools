import Init
open Lean.Grind Std

/- A comparison of positive-part costs for any monotone additive
   integral over a linearly ordered commutative ring. The Haar
   estimate, tail bound, and integrability are external inputs. -/
namespace Band
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

def pos (x : R) := if 0 ≤ x then x else 0
def mag (x : R) := if 0 ≤ x then x else -x

theorem inside (f g p : R) :
    pos f + pos f + mag p ≤
    pos (f-g) + pos (f-g) + g + mag (g-p) + mag p + mag p := by
  unfold pos mag
  grind

theorem outside (f g p : R) :
    pos f + pos f + mag p ≤
    pos (f-g) + pos (f-g) + g + mag (g-p) + mag f + mag f := by
  unfold pos mag
  grind

variable {X : Type}
-- Only the displayed functions and their finite sums need integration.
-- Each required sum identity is an explicit hypothesis, so the theorem
-- does not posit integration of every function on a nondiscrete space.
theorem cost (I : (X → R) → R) (E : X → Bool) (f g p : X → R)
    (mono : ∀ u v, (∀ x, u x ≤ v x) → I u ≤ I v)
    (centered : I g = 0)
    (shape : 3 * I (fun x => if E x then mag (p x) else 0) ≤ I (fun x => mag (p x)))
    (left : I (fun x => pos (f x) + pos (f x) + mag (p x)) =
      2 * I (fun x => pos (f x)) + I (fun x => mag (p x)))
    (right : I (fun x => pos (f x - g x) + pos (f x - g x) + g x + mag (g x - p x) +
          (if E x then mag (p x) else mag (f x)) +
          (if E x then mag (p x) else mag (f x))) =
      2 * I (fun x => pos (f x - g x)) + I g + I (fun x => mag (g x - p x)) +
        2 * I (fun x => if E x then mag (p x) else 0) +
        2 * I (fun x => if E x then 0 else mag (f x))) :
    6 * I (fun x => pos (f x)) + I (fun x => mag (p x)) ≤
      6 * I (fun x => pos (f x - g x)) + 3 * I (fun x => mag (g x - p x)) +
        6 * I (fun x => if E x then 0 else mag (f x)) := by
  have h := mono (fun x => pos (f x) + pos (f x) + mag (p x))
    (fun x => pos (f x - g x) + pos (f x - g x) + g x + mag (g x - p x) +
          (if E x then mag (p x) else mag (f x)) +
          (if E x then mag (p x) else mag (f x))) (by
      intro x
      cases he : E x
      · simpa [he] using outside (f x) (g x) (p x)
      · simpa [he] using inside (f x) (g x) (p x))
  rw [left, right, centered] at h
  grind

theorem counts (v : Int) :
    4*v - (v-1) - 4 = 3*v-3 ∧
    48*v + (3*v+1)*4 + (3*v-3)*3 = 69*v-5 ∧
    3*(3*v+1) - 3*(3*v-3) = 12 ∧ 4*69 = 276 := by omega

#print axioms inside
#print axioms outside
#print axioms cost
#print axioms counts
end Band
