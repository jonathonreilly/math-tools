import Init

/- Scalar parts of the connected expansion in plaquette-entropy.md.
   Truncation of the series, support enumeration, entropy estimates and
   the continuum trajectory are external to these identities. -/
open Lean.Grind
namespace CycleTerms
variable {R : Type} [CommRing R]

-- At one degree, aa is the coefficient of the square of the connected sum.
theorem intersecting (a aa disjoint meeting : R)
    (h : aa = 2*disjoint + meeting) :
    2*(a+disjoint) - aa = 2*a - meeting := by
  grind

theorem square (x y c : R) :
    c*(2*x*x-x^2) - c*(2*x*y-y^2) = c*(x-y)^2 := by
  grind

variable [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

theorem geometric (r v : R) (hr : 0 ≤ r) (hb : 2*r ≤ 1)
    (hv : 0 ≤ v) (hs : v*(1-r) ≤ r^4) :
    8*v ≤ 1 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hb hr
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hb hv
  have hn : 0 ≤ r^2 := OrderedRing.sq_nonneg
  have ht : 4*r^2 ≤ 1 := by grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left ht hn
  grind

theorem entropy (xx xy a b err : R)
    (hx : -err ≤ xx-a) (hx' : xx-a ≤ err)
    (hy : -err ≤ xy-b) (hy' : xy-b ≤ err) :
    -(2*err) ≤ (xx-xy)-(a-b) ∧ (xx-xy)-(a-b) ≤ 2*err := by
  grind

theorem action (s t : R) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hs' : s ≤ 2) (ht' : t ≤ 2) :
    ((2-2*s)-(2-2*t))^2 ≤ 8*(s+t) := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_left hs' hs
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_left ht' ht
  have h₃ := OrderedRing.mul_le_mul_of_nonneg_left hs ht
  grind

-- W = exp(-8t), U = N times the one-plaquette bound, R0 = BN exp(-12t).
theorem late (W U Q₁ Q₂ D R0 V : R) (hw : 0 ≤ W)
    (h₁ : Q₁ ≤ 6*U) (h₂ : Q₂ ≤ 6*U)
    (hs : D ≤ 8*(Q₁+Q₂)) (hv : 4*V ≤ W*D+4*R0) :
    V ≤ 24*W*U+R0 := by
  have h : D ≤ 96*U := by grind
  have h' := OrderedRing.mul_le_mul_of_nonneg_left h hw
  grind

-- Finite-size version before taking any limit.
theorem earlyBudget (energy tail loss : R) (hj : 3100*energy ≤ 1)
    (ht : 100000*tail ≤ 1) (hl : loss ≤ 2*(energy+tail)) :
    1501*loss ≤ 1 := by
  grind

theorem logBudget (loss cost : R) (h : 1501*loss ≤ 1)
    (hc : 0 ≤ cost) (hlog : cost*(1-loss) ≤ loss) :
    1500*cost ≤ 1 := by
  have h' := OrderedRing.mul_le_mul_of_nonneg_left h hc
  grind

theorem total (a b c d : R)
    (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by
  grind

#print axioms intersecting
#print axioms square
#print axioms geometric
#print axioms entropy
#print axioms action
#print axioms late
#print axioms earlyBudget
#print axioms logBudget
#print axioms total
end CycleTerms
