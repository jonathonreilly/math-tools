import Init
open Std Lean.Grind
namespace AxisCheck
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- x is the positive crossing of -P₂ and -P₃.
theorem locate (x : R) (hx : 5*x^2 + 2*x = 1) (hp : 0 ≤ x) :
    289 < 1000*x ∧ 1000*x < 290 := by
  constructor
  · apply Classical.byContradiction
    intro h
    have h' : 1000*x ≤ 289 := by grind
    have := OrderedRing.mul_le_mul_of_nonneg_right h' hp
    grind
  · apply Classical.byContradiction
    intro h
    have h' : 290 ≤ 1000*x := by grind
    have := OrderedRing.mul_le_mul_of_nonneg_right h' hp
    grind

-- Denominators have been cleared throughout. In the application c = (1+3*x)/5.
theorem values (x c : R) (hx : 5*x^2 + 2*x = 1) (hp : 0 ≤ x) (hc : 5*c = 1+3*x) :
    0 < c ∧ 8*c < 3 ∧ x < c ∧
    3*x^2 - 1 = -(2*c) ∧ 5*x^3 - 3*x = -(2*c) ∧
    -(8*c) < 35*x^4 - 30*x^2 + 3 ∧ 35*x^4 - 30*x^2 + 3 < 8*c ∧
    -(8*c) < 63*x^5 - 70*x^3 + 15*x ∧ 63*x^5 - 70*x^3 + 15*x < 8*c ∧
    5 + 3*x^2 + 3*x^4 + 5*x^6 < 16*c := by
  obtain ⟨hl,hu⟩ := locate x hx hp
  have h3 := congrArg (fun a => a*x) hx
  have h4 := congrArg (fun a => a*x^2) hx
  have h5 := congrArg (fun a => a*x^3) hx
  have h6 := congrArg (fun a => a*x^4) hx
  grind

theorem obstruction (x c t : R) (hx : 5*x^2+2*x=1) (hp : 0 ≤ x) (hc : 5*c=1+3*x)
    (ht : 0 ≤ t) : c ≤ t ∨ 2*c ≤ 1-3*t^2 ∨ 2*c ≤ 3*t-5*t^3 := by
  obtain ⟨_,hc8,hxc,h2,h3,_⟩ := values x c hx hp hc
  by_cases h : c ≤ t
  · exact Or.inl h
  right
  by_cases htx : t ≤ x
  · left
    have hsum : 0 ≤ x+t := by grind
    have := OrderedRing.mul_le_mul_of_nonneg_right htx hsum
    grind
  right
  have hm : 0 ≤ t-x := by grind
  have ht2 : 5*t ≤ 2 := by grind
  have hx2 : 5*x ≤ 2 := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right ht2 ht
  have h2' := OrderedRing.mul_le_mul_of_nonneg_right ht2 hp
  have h3' := OrderedRing.mul_le_mul_of_nonneg_right hx2 hp
  have hg : 0 ≤ 3-5*(t^2+t*x+x^2) := by grind
  have := OrderedRing.mul_nonneg hm hg
  grind

#print axioms locate
#print axioms values
#print axioms obstruction
end AxisCheck
