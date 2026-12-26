import Init

open Std Lean.Grind Lean.Grind.OrderedRing
namespace Ribbon
variable {R : Type} [CommRing R]

/- Pair corner signs along each face. Pairing across the next vertex
   gives the same product on a circle. -/
def pairs (a b : Nat → R) : Nat → R
  | 0 => 1
  | n+1 => pairs a b n * (a n * b n)

theorem congrPairs {a b c d : Nat → R} {n : Nat}
    (h : ∀ i, i < n → a i * b i = c i * d i) :
    pairs a b n = pairs c d n := by
  induction n with
  | zero => rfl
  | succ m ih =>
    rw [pairs, pairs, ih (by intro i hi; exact h i (by omega)), h m (by omega)]

theorem shift (a b : Nat → R) (n : Nat) :
    pairs (fun i => a (i+1)) b n * a 0 = pairs a b n * a n := by
  induction n with
  | zero => rfl
  | succ m ih =>
    rw [pairs, pairs]
    have := congrArg (fun z => z * a (m+1) * b m) ih
    grind

theorem cycle {a b : Nat → R} {n : Nat} (per : a n = a 0) (unit : a 0 * a 0 = 1) :
    pairs (fun i => a (i+1)) b n = pairs a b n := by
  have hx := shift a b n
  rw [per] at hx
  calc
    _ = pairs (fun i => a (i+1)) b n * a 0 * a 0 := by
      rw [Semiring.mul_assoc, unit, Semiring.mul_one]
    _ = _ := by rw [hx, Semiring.mul_assoc, unit, Semiring.mul_one]

def edge (a b : Nat → R) (n : Nat) := pairs (fun i => a (i+1)) b n

/- Four corners of a face are lower left a, lower right b,
   upper left c, upper right d. n is the circumference. -/
theorem ribbon (a b c d : Nat → Nat → R) (n : Nat)
    (pa : ∀ t, a t n = a t 0) (pc : ∀ t, c t n = c t 0)
    (ua : ∀ t, a t 0 * a t 0 = 1) (uc : ∀ t, c t 0 * c t 0 = 1)
    (faces : ∀ t i, i < n → a t i * b t i = c t i * d t i)
    (corners : ∀ t i, i < n → c t (i+1) * d t i = a (t+1) (i+1) * b (t+1) i)
    (k : Nat) :
    edge (a 0) (b 0) n = edge (c k) (d k) n := by
  have step (t : Nat) : edge (a t) (b t) n = edge (c t) (d t) n := by
    unfold edge
    rw [cycle (pa t) (ua t), cycle (pc t) (uc t)]
    exact congrPairs (faces t)
  induction k with
  | zero => exact step 0
  | succ m ih =>
    exact ih.trans ((congrPairs (corners m)).trans (step (m+1)))

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/- If the imaginary part has norm at most 1/4, the chord
   to the nearer central element is less than 1/3. -/
theorem nearCentre (t w : R) (ht : 0 ≤ t) (hs : t^2 + w = 1)
    (hw : 16*w ≤ 1) : 9*(2-2*t) < 1 := by
  apply Classical.byContradiction
  intro h
  have := mul_nonneg (show 0 ≤ 17-18*t by grind) (show 0 ≤ 17+18*t by grind)
  grind

theorem signTest (a b c d : R)
    (ha : 3*a < 1) (hb : 3*b < 1) (hc : 3*c < 1) (hd : 3*d < 1) :
    a+b+c+d < 2 ∧ (∀ x y : R, 3*x ≤ 1 → 3*y ≤ 1 → a+b+c+d+x+y < 2) := by grind

#print axioms ribbon
#print axioms nearCentre
#print axioms signTest
end Ribbon
