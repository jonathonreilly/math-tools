import Std

/- The finite spectral part of the compressed trace test.
   The operator-to-list reduction is a separate hand argument. -/
namespace Reading
open Lean Grind
open OrderedRing

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

theorem pow_compare {x y : R} (n : Nat) (hx : 0 ≤ x) (hxy : x ≤ y) :
    0 ≤ x^n ∧ x^n ≤ y^n := by
  induction n with
  | zero => simp only [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    have hy : 0 ≤ y := Std.le_trans hx hxy
    exact ⟨mul_nonneg ih.1 hx,
      Std.le_trans (mul_le_mul_of_nonneg_left hxy ih.1)
        (mul_le_mul_of_nonneg_right ih.2 hy)⟩

-- x is a normalized eigenvalue, c its discarded mass, z the overlap
-- with the single possible exceptional direction of the compression.
structure Mode (R : Type) where
  x : R
  c : R
  z : R

def Valid (q : R) (a : Mode R) : Prop :=
  0 ≤ a.x ∧ a.x ≤ 1 ∧ 0 ≤ a.c ∧ 0 ≤ a.z ∧
  a.x*(1-a.c) ≤ q + (1-q)*a.z

theorem mode_bound (n : Nat) {q r d : R}
    (hq : q ≤ 1) (hr0 : 0 ≤ r) (hr : q = (1-d)*r) (hd : 0 < d) (hd' : d ≤ 1)
    {a : Mode R} (ha : Valid q a) :
    d*a.x^(n+1) ≤ d*r^n*a.x + a.c*a.x^(n+1) + (1-q)*a.z := by
  obtain ⟨hx, hx1, hc, hz, hv⟩ := ha
  have hz' := mul_nonneg (show 0 ≤ 1-q by grind) hz
  have hp := pow_compare n hx hx1
  have hp1 : a.x^n ≤ 1 := by
    have h1 : (1:R)^n = 1 := by
      clear hp
      induction n with
      | zero => exact Semiring.pow_zero _
      | succ n ih => rw [Semiring.pow_succ, ih, Semiring.one_mul]
    exact h1 ▸ hp.2
  rw [Semiring.pow_succ]
  rcases Std.le_total (a := a.x) (b := r) with h | h
  · have b := mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_right (pow_compare n hx h).2 hx) (Std.le_of_lt hd)
    have f := mul_nonneg hc (mul_nonneg hp.1 hx)
    grind
  · have v := mul_le_mul_of_nonneg_left h (show 0 ≤ 1-d by grind)
    have b : d*a.x ≤ a.c*a.x+(1-q)*a.z := by grind
    have k := mul_le_mul_of_nonneg_right b hp.1
    have m := mul_le_mul_of_nonneg_left hp1 hz'
    have rn := (pow_compare n (x:=r) (y:=r) hr0 (by grind)).1
    have t := mul_nonneg (mul_nonneg (Std.le_of_lt hd) rn) hx
    grind


def moment (n : Nat) (xs : List (Mode R)) : R :=
  (xs.map fun a => a.x^n).sum

def missing (n : Nat) (xs : List (Mode R)) : R :=
  (xs.map fun a => a.c*a.x^n).sum

def overlap (xs : List (Mode R)) : R := (xs.map Mode.z).sum

theorem sum_bound (n : Nat) {q r d : R}
    (hq : q ≤ 1) (hr0 : 0 ≤ r) (hr : q = (1-d)*r) (hd : 0 < d) (hd' : d ≤ 1)
    (xs : List (Mode R)) (hv : ∀ a ∈ xs, Valid q a) :
    d*moment (n+1) xs ≤ d*r^n*moment 1 xs + missing (n+1) xs + (1-q)*overlap xs := by
  induction xs with
  | nil => simp [moment, missing, overlap]; grind
  | cons a xs ih =>
    have v := mode_bound n hq hr0 hr hd hd' (hv a (List.mem_cons_self ..))
    have w := ih (fun b hb => hv b (List.mem_cons_of_mem _ hb))
    unfold moment missing overlap at *
    simp only [List.map_cons, List.sum_cons, Semiring.pow_one]
    grind

theorem trace_bound (n : Nat) {q r d c₀ z₀ : R}
    (hq : q ≤ 1) (hr0 : 0 ≤ r) (hr : q = (1-d)*r) (hd : 0 < d) (hd' : d ≤ 1)
    (xs : List (Mode R)) (hv : ∀ a ∈ xs, Valid q a)
    (htop : 1-c₀ ≤ q+(1-q)*z₀) (hb : z₀+overlap xs ≤ 1) :
    d*moment (n+1) xs ≤ d*r^n*moment 1 xs + (c₀+missing (n+1) xs) := by
  have b := sum_bound n hq hr0 hr hd hd' xs hv
  have a := mul_le_mul_of_nonneg_left hb (show 0 ≤ 1-q by grind)
  grind

theorem target_price {d t v e : R} (hd : 0 < d) (hb : d*t ≤ d*v + e)
    (hv : 6000*v ≤ 1) (he : 6002*e ≤ d*(1+t)) :
    3000*t ≤ 1 := by
  have w := mul_le_mul_of_nonneg_left hv (Std.le_of_lt hd)
  apply Classical.byContradiction
  intro h
  have k : 0 < 3000*t - 1 := by grind
  have z := mul_pos hd k
  grind

theorem four_axes {a b c d : R} (ha : 3000*a ≤ 1) (hb : 3000*b ≤ 1)
    (hc : 3000*c ≤ 1) (hd : 3000*d ≤ 1) :
    100*(8*(2*a)+4*(2*b)+2*(2*c)+2*d) ≤ 1 := by grind

-- The shorter-time trace ratio is an upper bound for the normalized trace.
theorem first_moment_le {s u b : R} (hu : 0 < u)
    (hs : u ≤ s) (he : b*u = s*s) : s ≤ b := by
  have h := mul_le_mul_of_nonneg_left hs (show 0 ≤ s by grind)
  apply Classical.byContradiction
  intro bad
  have z := mul_pos (show 0 < s-b by grind) hu
  grind

-- One shape. n+1 is the number of time blocks, s = 1 + moment 1 xs,
-- u the second normalized trace, b the observed trace ratio.
theorem rectangle (n : Nat) {q r d c₀ z₀ u b p : R}
    (hq : q ≤ 1) (hr0 : 0 ≤ r) (hr : q = (1-d)*r) (hd : 0 < d) (hd' : d ≤ 1)
    (xs : List (Mode R)) (hv : ∀ a ∈ xs, Valid q a)
    (htop : 1-c₀ ≤ q+(1-q)*z₀) (hb : z₀+overlap xs ≤ 1)
    (hu : 0 < u) (hs : u ≤ 1+moment 1 xs)
    (he : b*u = (1+moment 1 xs)*(1+moment 1 xs))
    (hm : 6000*(r^n*(b-1)) ≤ 1)
    (hprob : c₀+missing (n+1) xs = p*(1+moment (n+1) xs))
    (hp : 6002*p ≤ d) (ht : 0 ≤ moment (n+1) xs) :
    3000*moment (n+1) xs ≤ 1 := by
  have bound := trace_bound n hq hr0 hr hd hd' xs hv htop hb
  have hs' := first_moment_le hu hs he
  have hrn := (pow_compare n (x:=r) (y:=r) hr0 (by grind)).1
  have hmono := mul_le_mul_of_nonneg_left hs' hrn
  have loss := mul_le_mul_of_nonneg_right hp (show 0 ≤ 1+moment (n+1) xs by grind)
  exact target_price (t:=moment (n+1) xs) (v:=r^n*moment 1 xs)
    (e:=c₀+missing (n+1) xs) hd (by grind) (by grind) (by grind)

#print axioms mode_bound
#print axioms sum_bound
#print axioms trace_bound
#print axioms target_price
#print axioms four_axes
#print axioms first_moment_le
#print axioms rectangle
end Reading
