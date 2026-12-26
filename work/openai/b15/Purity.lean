import Std

/- Spectra are normalized by one copy of the largest eigenvalue.
   A Tail records the first, second, third and sixth sums of any
   finite list of remaining eigenvalues in [0,1]. -/
namespace Purity

inductive Tail : Rat → Rat → Rat → Rat → Prop
  | nil : Tail 0 0 0 0
  | add {t p u v : Rat} (s : Tail t p u v) (x : Rat) (h : 0 ≤ x) (k : x ≤ 1) :
      Tail (t+x) (p+x^2) (u+x^3) (v+x^6)

theorem sq (z : Rat) : 0 ≤ z*z := by
  by_cases h : 0 ≤ z
  · exact Rat.mul_nonneg h h
  · have a : 0 ≤ -z := by grind
    have := Rat.mul_nonneg a a
    grind

theorem increment (t x u v : Rat) (ht : 0 ≤ t) (hx : 0 ≤ x)
    (hu : u ≤ t^3) (hd : 2*(u^2-v) ≤ (t^3-u)^2) :
    2*((u+x^3)^2-(v+x^6)) ≤ ((t+x)^3-(u+x^3))^2 := by
  have a := Rat.mul_nonneg ht hx
  have b := Rat.mul_nonneg a (show 0 ≤ t+x by grind)
  have c : 0 ≤ t^3-u := by grind
  have d := Rat.mul_nonneg c b
  have e := Rat.mul_nonneg c (Rat.mul_nonneg (sq x) hx)
  have f := Rat.mul_nonneg (sq (t*x)) (sq (t-x))
  have g := Rat.mul_nonneg (sq (t*x)) a
  grind

theorem moments {t p u v : Rat} (s : Tail t p u v) :
    0 ≤ t ∧ p ≤ t ∧ p ≤ t^2 ∧ 0 ≤ u ∧ u ≤ t^3 ∧
    0 ≤ u^2-v ∧ 2*(u^2-v) ≤ (t^3-u)^2 := by
  induction s with
  | nil => decide +kernel
  | @add t p u v s x h k ih =>
    obtain ⟨ht, hp, hp', hu, hu', hv, hd⟩ := ih
    have a := Rat.mul_nonneg ht h
    have b := Rat.mul_nonneg a (show 0 ≤ t+x by grind)
    have c := Rat.mul_nonneg h (show 0 ≤ 1-x by grind)
    have d := Rat.mul_nonneg (sq x) h
    have e := Rat.mul_nonneg hu d
    have f := increment t x u v ht h hu' hd
    grind

theorem short (t p r : Rat) (_ht : 0 ≤ t) (hp : p ≤ t) (hp' : p ≤ t^2)
    (hr : 0 ≤ r) (_hr' : r ≤ 1)
    (test : (1+r^2)*(1+t)^2 ≤ (1+p)*(1+r)^2) : t ≤ r := by
  have h1 := Rat.mul_nonneg (sq (1-r)) (sq (1+t))
  have h2 := Rat.mul_nonneg (show 0 ≤ t-p by grind) (sq (1+r))
  have h3 : (1+t)^2 ≤ 2*(1+t) :=
    Rat.le_of_mul_le_mul_right (c := (1+r)^2) (by grind)
      (by have := sq r; grind)
  have ht' : t ≤ 1 := by
    by_cases h : t ≤ 1
    · exact h
    have := Rat.mul_pos (show 0 < t-1 by grind) (show 0 < 1+t by grind)
    grind
  have h4 := Rat.mul_nonneg (show 0 ≤ t^2-p by grind) (sq (1+r))
  by_cases h : t ≤ r
  · exact h
  have h5 := Rat.mul_nonneg hr (show 0 ≤ 1-t by grind)
  have h6 := Rat.mul_pos (show 0 < t-r by grind) (show 0 < 1-r*t by grind)
  grind

theorem long (u v z : Rat) (hu : 0 ≤ u) (hz : u ≤ z) (hz' : z ≤ 1)
    (hv : 0 ≤ u^2-v) (hd : 2*(u^2-v) ≤ (z-u)^2) :
    (1+z^2)*(1+u)^2 ≤ (1+v)*(1+z)^2 := by
  have a := Rat.mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 1+u by grind)
  have b := Rat.mul_nonneg (show 0 ≤ z-u by grind) a
  have c := Rat.mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 3+z by grind)
  have d := Rat.mul_nonneg hv c
  grind

theorem triple {t p u v : Rat} (s : Tail t p u v) (r : Rat)
    (hr : 0 ≤ r) (hr' : r ≤ 1)
    (test : (1+r^2)*(1+t)^2 ≤ (1+p)*(1+r)^2) :
    (1+r^6)*(1+u)^2 ≤ (1+v)*(1+r^3)^2 := by
  obtain ⟨ht, hp, hp', hu, hu', hv, hd⟩ := moments s
  have q := short t p r ht hp hp' hr hr' test
  have a := Rat.mul_nonneg hr ht
  have b := Rat.mul_nonneg (show 0 ≤ r-t by grind)
    (show 0 ≤ r*r+r*t+t*t by have := sq r; have := sq t; grind)
  have c := Rat.mul_nonneg (show 0 ≤ 1-r by grind)
    (show 0 ≤ 1+r+r*r by have := sq r; grind)
  have d := Rat.mul_nonneg (show 0 ≤ r^3-t^3 by grind)
    (show 0 ≤ r^3+t^3-2*u by grind)
  have e := long u v (r^3) hu (by grind) (by grind) hv (by grind)
  grind

theorem input : (1+(1/15 : Rat)^2)*128 = 113*(1+1/15)^2 := by decide +kernel
theorem output : 1500*((1+(1/15 : Rat)^3)^2-(1+(1/15)^6)) ≤ 1+(1/15)^6 :=
  by decide +kernel

theorem budget {t p u v : Rat} (s : Tail t p u v)
    (test : 113*(1+t)^2 ≤ 128*(1+p)) :
    1500*((1+u)^2-(1+v)) ≤ 1+v := by
  have h : (1+(1/15 : Rat)^2)*(1+t)^2 ≤ (1+p)*(1+1/15)^2 := by grind
  have main := triple s (1/15) (by decide +kernel) (by decide +kernel) h
  have sqr := sq (1+u)
  grind

theorem missesThree : 128*(1+2*(1/5 : Rat)^4) < 113*(1+2*(1/5)^2)^2 :=
  by decide +kernel

#print axioms Purity.triple
#print axioms Purity.budget
#print axioms Purity.missesThree
#print axioms Purity.input
#print axioms Purity.output
end Purity
