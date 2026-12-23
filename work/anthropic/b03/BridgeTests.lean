import Init
open Std Lean.Grind
namespace BridgeTests
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- C0,C1,C2 are stationary correlations of an observable at offsets 0,1,2.
   The linear endpoint predictor implies (C0+C2)*B ≤ (C0+C2)*C0-2*C1². -/
theorem threeCorrelations (C0 C1 C2 A B : R)
    (pos : 0 < C0+C2) (var : A = C0-C2)
    (prediction : (C0+C2)*B ≤ (C0+C2)*C0-2*C1^2)
    (test : (C0+C2)*(C0+2*C2) < 6*C1^2) :
    3*B < 2*A := by
  apply Classical.byContradiction
  intro h
  have step := OrderedRing.mul_le_mul_of_nonneg_left (show 2*A ≤ 3*B by grind)
    (show 0 ≤ C0+C2 by grind)
  rw [var] at step
  grind

/- For an eigenfunction the strict test cuts off x precisely at 1/2,
   with x equal to the squared eigenvalue and variance normalized to one. -/
theorem eigenTest (x : R) (lt : x < 1) :
    (1+x)*(1+2*x) < 6*x ↔ 1 < 2*x := by
  have pos : 0 < 1-x := by grind
  constructor
  · intro h
    apply Classical.byContradiction
    intro bad
    have := OrderedRing.mul_nonneg (a:=1-x) (b:=1-2*x) (by grind) (by grind)
    grind
  · intro h
    have := OrderedRing.mul_pos (a:=1-x) (b:=2*x-1) pos (by grind)
    grind

/- Any fixed relative lower bound b > 1/2 excludes slow nonconstant modes.
   The variance form of the hypothesis is b*A ≤ B, with A strictly positive. -/
theorem generalBridge (x A B b : R) (hx : 0 ≤ x) (pos : 0 < A)
    (projection : (1+x)*B ≤ A) (hyp : b*A ≤ B) :
    b*(1+x) ≤ 1 := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hyp (show 0 ≤ 1+x by grind)
  apply Classical.byContradiction
  intro h
  have bad := OrderedRing.mul_pos (a:=b*(1+x)-1) (b:=A) (by grind) pos
  grind

theorem noSlowLimit (x b : R) (big : 1 < 2*b)
    (h : b*(1+x) ≤ 1) : x < 1 := by
  apply Classical.byContradiction
  intro bad
  have := OrderedRing.mul_nonneg (a:=b) (b:=x-1) (by grind) (by grind)
  grind

#print axioms threeCorrelations
#print axioms eigenTest
#print axioms generalBridge
#print axioms noSlowLimit
end BridgeTests
