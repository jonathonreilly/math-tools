import Std
open Std Lean.Grind Lean.Grind.OrderedRing

namespace SignTrial
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

theorem tangent (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    5*x*y^4-4*y^5 ≤ x^5 := by
  have a := mul_nonneg (sq_nonneg (a := x)) hx
  have b := mul_nonneg (sq_nonneg (a := x)) hy
  have c := mul_nonneg (sq_nonneg (a := y)) hx
  have d := mul_nonneg (sq_nonneg (a := y)) hy
  have e := mul_nonneg (sq_nonneg (a := x-y))
    (show 0 ≤ x^3 + 2*x^2*y + 3*x*y^2 + 4*y^3 by grind)
  grind

-- A and D below are the Jensen lower bounds conditional on ++ and --.
theorem one (x y A P : R) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hA : 0 ≤ A) (hp : A*y^4 = P) : P*(5*x-4*y) ≤ A*x^5 := by
  subst P
  have ht := tangent x y hx hy
  have h := mul_nonneg hA (show 0 ≤ x^5-(5*x*y^4-4*y^5) by grind)
  grind

def poly (t : R) := 1+6*t^2+t^4

-- x,y are twice the positive parts of the two values of g.
-- The normalization g(+) + g(-) = 1 gives x+y >= 2.
theorem lower (t x y A D C : R) (hl : -1 ≤ t) (hr : t ≤ 1)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hs : 2 ≤ x+y)
    (ha : 0 ≤ A) (hd : 0 ≤ D)
    (ap : A*(1+t)^4 = poly t) (dp : D*(1-t)^4 = poly t)
    (hC : A*x^5+D*y^5+2 ≤ 4*C) :
    2+6*t^2+t^4 ≤ 2*C := by
  have a := one x (1+t) A (poly t) hx (by grind) ha ap
  have d := one y (1-t) D (poly t) hy (by grind) hd dp
  have b := sq_nonneg (a := t)
  have f := sq_nonneg (a := t^2)
  unfold poly at *
  have hp := mul_nonneg (show 0 ≤ 1+6*t^2+t^4 by grind) (show 0 ≤ x+y-2 by grind)
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem binomial (t : R) : (1+t)^4 + (1-t)^4 = 2*poly t := by
  unfold poly
  grind

theorem reject (t C : R) (hC : 2+6*t^2+t^4 ≤ 2*C) (h : 1 ≤ 4500*t^2) :
    1501 < 1500*C := by
  have a := mul_nonneg (show 0 ≤ 4500*t^2-1 by grind)
    (show 0 ≤ 4500*t^2+1 by grind)
  grind

-- At t = 1/60 the trace passes but even the optimum sign cost fails.
theorem example60 :
    1501*(2*60^4) < 1500*(2*60^4 + 6*60^2 + 1) ∧
    1501*(8*61^4*59^4) < 1500*(6*61^4*59^4+61^8+59^8) ∧
    1500*(60^2+1)^2 ≤ 1501*(60^4+1) := by decide

-- At t = 1/80 the optimum sign cost passes, unlike the raw moment.
theorem example80 :
    1500*(2*80^4 + 6*80^2 + 1) ≤ 1501*(2*80^4) ∧
    1501*(8*81^4*79^4) < 1500*(6*81^4*79^4+81^8+79^8) ∧
    1500*(80^2+1)^2 ≤ 1501*(80^4+1) := by decide

#print axioms lower
#print axioms binomial
#print axioms reject
#print axioms example60
#print axioms example80
end SignTrial
