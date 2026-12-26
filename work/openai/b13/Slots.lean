import Std
open Std Lean.Grind Lean.Grind.OrderedRing

/- Algebra after taking tensor inner products. The order contraction and the
   differential formulas are proved by hand in the accompanying card. -/
namespace Slots
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- (a,b,p) are the one-slot energy, two-slot correlation, and averaged energy.
inductive Components (R : Type) [CommRing R] [LE R] (k : R) : R → R → R → Prop
  | nil : Components R k 0 0 0
  | add {A B P a b p n : R} (prev : Components R k A B P)
      (hn : k ≤ n) (h : b ≤ a) (id : n*p = a+(n-1)*b) :
      Components R k (A+a) (B+b) (P+p)

theorem average {k a b p g : R} (hk : 2 ≤ k)
    (rows : Components R k a b p) (bound : b ≤ g) :
    k*p ≤ a+(k-1)*g := by
  have first : k*p ≤ a+(k-1)*b := by
    clear bound
    induction rows with
    | nil => grind
    | @add A B P a b p n _ hn h id ih =>
      have hbp : b ≤ p := by
        apply Classical.byContradiction
        intro hbad
        have hmul := mul_lt_mul_of_pos_left (show p < b by grind)
          (show 0 < n by grind)
        grind
      have hmul := mul_le_mul_of_nonneg_left hbp (show 0 ≤ n-k by grind)
      grind
  have hm := mul_le_mul_of_nonneg_left bound (show 0 ≤ k-1 by grind)
  grind

-- e and d are squared derivative norms, c is the squared commutator norm.
theorem deficit {k a b p g e c d : R} (hk : 2 ≤ k)
    (rows : Components R k a b p) (bound : b ≤ g)
    (ha : 4*a = 4*e+c) (hg : 4*g = 4*e-c) (hg0 : 0 ≤ g)
    (hc : 0 ≤ c) (hd : 0 ≤ d) (cs : e^2 ≤ d*p) :
    4*k*e^2 ≤ d*(4*k*e-(k-2)*c) ∧ e ≤ d ∧ (k-2)*c ≤ 4*k*(d-e) := by
  have hm := average hk rows bound
  have h₁ := mul_le_mul_of_nonneg_left hm hd
  have h₂ := mul_le_mul_of_nonneg_left cs (show 0 ≤ k by grind)
  have hₐ := congrArg (fun v => d*v) ha
  have hgeom := congrArg (fun v => d*(k-1)*v) hg
  have main : 4*k*e^2 ≤ d*(4*k*e-(k-2)*c) := by grind
  have hk0 : 0 < k := by grind
  have h₃ := mul_nonneg (show 0 ≤ k-2 by grind) hc
  have h₄ := mul_nonneg hd h₃
  have hed : e ≤ d := by
    apply Classical.byContradiction
    intro hbad
    have he : 0 < e := by grind
    have hmul := mul_lt_mul_of_pos_left (show d < e by grind) (mul_pos hk0 he)
    grind
  refine ⟨main, hed, ?_⟩
  by_cases hz : d = 0
  · have he : e = 0 := by grind
    have hcz : c = 0 := by grind
    rw [hz, he, hcz]
    grind
  · apply Classical.byContradiction
    intro hbad
    have diff := mul_lt_mul_of_pos_left
      (show 4*k*(d-e) < (k-2)*c by grind) (show 0 < d by grind)
    have hs := mul_nonneg (show 0 ≤ k by grind) (sq_nonneg (a := d-e))
    grind

-- A separate algebraic check for the commutator-square card.
-- x,y are sqrt(u_i), sqrt(u_j), t is sqrt((1-u_i)(1-u_j)).
theorem skewCost {x y t s z : R} (hz : z = x*y) (hz0 : 0 ≤ z)
    (hz1 : z ≤ 1) (hs : 0 ≤ s) (ht : t^2 = (1-x^2)*(1-y^2)) :
    8*(1-s*z^2+s*z*t) ≤ 8+s := by
  have hs₁ := sq_nonneg (a := x-y)
  have hsq : t^2 ≤ (1-z)^2 := by
    rw [hz, ht]
    grind
  have hle : t ≤ 1-z := by
    apply Classical.byContradiction
    intro hbad
    have h₁ := mul_lt_mul_of_pos_left (show 1-z < t by grind) (show 0 < t by grind)
    have h₂ := mul_le_mul_of_nonneg_right (show 1-z ≤ t by grind) (show 0 ≤ 1-z by grind)
    grind
  have h₃ := mul_le_mul_of_nonneg_left hle (mul_nonneg hs hz0)
  have h₄ := mul_nonneg hs (sq_nonneg (a := 4*z-1))
  grind

#print axioms average
#print axioms deficit
#print axioms skewCost
end Slots
