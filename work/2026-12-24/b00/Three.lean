import Init
open Std Lean.Grind

-- Scalar steps for the three-axis proof. No claims about operator integrals here.
namespace Redraw
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Two transverse coordinates give an invariant trial under common rotation.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem circle (s z p q a b : R) (h : a^2+b^2=1) :
    (a*s-b*z)*(a*p-b*q)+(a*z+b*s)*(a*q+b*p) = s*p+z*q ∧
    (a*s-b*z)*(a*q+b*p)-(a*z+b*s)*(a*p-b*q) = s*q-z*p := by
  have h₁ := congrArg (fun x => x*(s*p+z*q)) h
  have h₂ := congrArg (fun x => x*(s*q-z*p)) h
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem trial (s z p q : R) (h : s^2+z^2+p^2+q^2=1) :
    (p-(s*p+z*q))^2+(q-(s*q-z*p))^2 =
      (2*(1-s)-(p^2+q^2))*(p^2+q^2) := by
  have := congrArg (fun x => x*(p^2+q^2)) h
  grind

-- The triple-product norm controls cross terms in the compressed row.
theorem row (u v e : R) (he : 0 ≤ e) :
    u^2 + v^2 + 2*e*u*v ≤ (1+e)*(u^2+v^2) := by
  have h : 0 ≤ (u-v)^2 := by
    by_cases ht : 0 ≤ u-v
    · have := OrderedRing.mul_nonneg ht ht
      grind
    · have hn : 0 ≤ v-u := by grind
      have := OrderedRing.mul_nonneg hn hn
      grind
  have := OrderedRing.mul_nonneg he h
  grind

-- Three diagonal bounds 1+e. Three pairs of off-diagonal bounds e.
theorem block (a b c e : R) (he : 0 ≤ e) :
    (1+e)*(a^2+b^2+c^2)+2*e*(a*b+a*c+b*c) ≤
      (1+3*e)*(a^2+b^2+c^2) := by
  have h₁ := row a b e he
  have h₂ := row a c e he
  have h₃ := row b c e he
  grind

-- Chord displacement of a point when both ends are in the truncated part
-- of one circle. The circle has radius r in its first two coordinates.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem chord (s z a b r : R) (hr : s^2+z^2=r^2) :
    (s-(a*s-b*z))^2 + (z-(b*s+a*z))^2 = r^2*((1-a)^2+b^2) := by
  have := congrArg (fun x => x*((1-a)^2+b^2)) hr
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem polar (r s z : R) (h : s^2+z^2=r^2) :
    (r-s)^2+z^2 = 2*r*(r-s) := by grind

#print axioms circle
#print axioms trial
#print axioms row
#print axioms block
#print axioms chord
#print axioms polar
end Redraw
