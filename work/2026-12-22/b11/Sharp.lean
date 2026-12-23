import Tail
namespace Reading
open Lean Grind
open OrderedRing

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

-- The multiplier is n, written by recursion to require no extra cast classes.
def copies (R : Type) [CommRing R] : Nat → R
  | 0 => 0
  | n+1 => copies R n + 1

theorem copies_nn (n : Nat) : (0 : R) ≤ copies R n := by
  induction n with
  | zero => simp [copies]
  | succ n ih => rw [copies]; grind

-- The tangent inequality for x^n, multiplied by x.
theorem tangent (n : Nat) {x r : R} (hx : 0 ≤ x) (hr : 0 ≤ r) :
    x^(n+1) ≤ r^n*x + copies R n*x^n*(x-r) := by
  induction n with
  | zero => simp only [copies, Semiring.pow_zero]; grind
  | succ n ih =>
    have s : 0 ≤ (x-r)*(x-r) := by
      rcases Std.le_total (a:=x) (b:=r) with h | h
      · have p := mul_nonneg (show 0 ≤ r-x by grind) (show 0 ≤ r-x by grind)
        grind
      · exact mul_nonneg (by grind) (by grind)
    have z := mul_nonneg (mul_nonneg (copies_nn (R:=R) n) (pow_compare n hx (Std.le_refl _)).1) s
    have t := mul_le_mul_of_nonneg_right ih hr
    rw [copies, Semiring.pow_succ, Semiring.pow_succ, Semiring.pow_succ]
    rw [Semiring.pow_succ] at t
    grind

theorem sharper_mode (n : Nat) {q r d : R} (hq : q ≤ 1) (hr0 : 0 ≤ r)
    (hr : q = (1-d)*r) (hd : d < 1) {a : Mode R} (ha : Valid q a) :
    (1-d + copies R n*d)*a.x^(n+1) ≤ (1-d)*r^n*a.x +
      copies R n*(a.c*a.x^(n+1)+(1-q)*a.z) := by
  obtain ⟨hx, hx1, hc, hz, hv⟩ := ha
  have z := mul_nonneg (show 0 ≤ 1-q by grind) hz
  have e := pow_compare n hx hx1
  have l : (1:R)^n = 1 := by
    clear e
    induction n with
    | zero => exact Semiring.pow_zero _
    | succ n ih => rw [Semiring.pow_succ, ih, Semiring.one_mul]
  rw [l] at e
  have a1 := mul_le_mul_of_nonneg_right hv e.1
  have a2 := mul_le_mul_of_nonneg_left e.2 z
  have a3 : a.x^n*(a.x-q) ≤ a.c*a.x^(n+1)+(1-q)*a.z := by
    rw [Semiring.pow_succ]; grind
  have a4 := mul_le_mul_of_nonneg_left a3 (copies_nn n)
  have a5 := mul_le_mul_of_nonneg_left (tangent n hx hr0) (show 0 ≤ 1-d by grind)
  rw [Semiring.pow_succ] at a4 a5 ⊢
  rw [hr] at a4 ⊢
  grind

theorem sharper_sum (n : Nat) {q r d : R} (hq : q ≤ 1) (hr0 : 0 ≤ r)
    (hr : q = (1-d)*r) (hd : d < 1) (xs : List (Mode R)) (hv : ∀ a ∈ xs, Valid q a) :
    (1-d + copies R n*d)*moment (n+1) xs ≤ (1-d)*r^n*moment 1 xs +
      copies R n*(missing (n+1) xs+(1-q)*overlap xs) := by
  induction xs with
  | nil => simp [moment, missing, overlap]; grind
  | cons a xs ih =>
    have v := sharper_mode n hq hr0 hr hd (hv a (List.mem_cons_self ..))
    have w := ih (fun b hb => hv b (List.mem_cons_of_mem _ hb))
    unfold moment missing overlap at *
    simp only [List.map_cons, List.sum_cons, Semiring.pow_one]
    grind

theorem sharper_rectangle (n : Nat) {q r d c₀ z₀ u b p : R}
    (hq : q ≤ 1) (hr0 : 0 ≤ r) (hr : q = (1-d)*r) (hd : 0 ≤ d) (hd' : d < 1)
    (xs : List (Mode R)) (hv : ∀ a ∈ xs, Valid q a)
    (htop : 1-c₀ ≤ q+(1-q)*z₀) (hb : z₀+overlap xs ≤ 1)
    (hu : 0 < u) (hs : u ≤ 1+moment 1 xs)
    (he : b*u = (1+moment 1 xs)*(1+moment 1 xs))
    (hm : 3000*(r^n*(b-1)) ≤ 1)
    (hprob : c₀+missing (n+1) xs = p*(1+moment (n+1) xs))
    (hp : 3001*p ≤ d) (ht : 0 ≤ moment (n+1) xs) :
    3000*moment (n+1) xs ≤ 1 := by
  have bound := sharper_sum n hq hr0 hr hd' xs hv
  have a := mul_le_mul_of_nonneg_left hb (show 0 ≤ 1-q by grind)
  have cap : (1-q)*overlap xs ≤ c₀ := by grind
  have loss := mul_le_mul_of_nonneg_right hp (show 0 ≤ 1+moment (n+1) xs by grind)
  have price : 3001*(missing (n+1) xs+(1-q)*overlap xs) ≤ d*(1+moment (n+1) xs) := by grind
  have term := mul_le_mul_of_nonneg_left price (copies_nn n)
  have hs' := first_moment_le hu hs he
  have hrn := (pow_compare n (x:=r) (y:=r) hr0 (by grind)).1
  have hmono := mul_le_mul_of_nonneg_left hs' hrn
  have hlow : 3000*(r^n*moment 1 xs) ≤ 1 := by grind
  have budget := mul_le_mul_of_nonneg_left hlow (show 0 ≤ 1-d by grind)
  apply Classical.byContradiction
  intro bad
  have excess : 0 < 3000*moment (n+1) xs - 1 := by grind
  have e := mul_pos (show 0 < 1-d by grind) excess
  have f := mul_nonneg (mul_nonneg (copies_nn n) hd) (Std.le_of_lt excess)
  grind

#print axioms tangent
#print axioms sharper_mode
#print axioms sharper_sum
#print axioms sharper_rectangle
end Reading
