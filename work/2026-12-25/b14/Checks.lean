import Init

/- Polynomial and order checks only. All geometric and analytic inputs are
   stated in the accompanying notes. The ring model works without division. -/
open Lean.Grind
namespace Batch14
variable {R : Type} [CommRing R]

def cubic (x y z : R) := x^2 + y^2 + z^2 - x*y*z - 4

theorem central (x y z : R) :
    (2*x-y*z)*(2*y-x*z)*(2*z-x*y) =
      (x^2-4)*(y^2-4)*(z^2-4) + 2*cubic x y z*(x*y*z-8) := by
  unfold cubic
  grind

theorem transition (x y z : R) :
    -y*(2*z-x*y) - (2*x-y*z) - (y*(2*y-x*z) - x*(2*x-y*z)) -
      (2*x-y*z) = (x-2)*(y^2+2*x) := by
  grind

def crossSq (a b c d e f : R) :=
  (b*f-c*e)^2 + (c*d-a*f)^2 + (a*e-b*d)^2

theorem fricke (u v a b c d e f : R)
    (hu : u^2+a^2+b^2+c^2=1) (hv : v^2+d^2+e^2+f^2=1) :
    cubic (2*u) (2*v) (2*(u*v-(a*d+b*e+c*f))) =
      -(4*crossSq a b c d e f) := by
  unfold cubic crossSq
  grind

section
variable [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
theorem compactSign (u v a b c d e f : R)
    (hu : u^2+a^2+b^2+c^2=1) (hv : v^2+d^2+e^2+f^2=1) :
    cubic (2*u) (2*v) (2*(u*v-(a*d+b*e+c*f))) ≤ 0 := by
  rw [fricke u v a b c d e f hu hv]
  unfold crossSq
  have h1 : 0 ≤ (b*f-c*e)^2 := OrderedRing.sq_nonneg
  have h2 : 0 ≤ (c*d-a*f)^2 := OrderedRing.sq_nonneg
  have h3 : 0 ≤ (a*e-b*d)^2 := OrderedRing.sq_nonneg
  grind

theorem cycleBudget (r w x : R) (hr : 4*r ≤ 1) (hw : 256*w ≤ 1)
    (hx : 0 ≤ x) (hs : x*(1-r) ≤ w) : 192*x ≤ 1 := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left hr hx
  grind

theorem densityBudget (x d : R) (hx : 192*x ≤ 1) (hd : 0 ≤ d)
    (he : d*(1-x) ≤ x) : 191*d ≤ 1 := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left hx hd
  grind

theorem retained (d v g b : R) (hd : 191*d ≤ 1) (hv : 0 ≤ v)
    (hg : g ≤ 2*d*v) (hb : b ≤ 6*d*v) : 16*(g+b) ≤ v := by
  have h := OrderedRing.mul_le_mul_of_nonneg_right hd hv
  grind

theorem purityBudget (v tail energy loss : R)
    (hv : v = energy + tail) (ht : 16*tail ≤ v)
    (he : 3300*energy ≤ 1) (hl : loss ≤ 2*v) :
    1537*loss ≤ 1 := by
  grind

theorem fourAxes (a b c d : R)
    (ha : 1536*a ≤ 1) (hb : 1536*b ≤ 1)
    (hc : 1536*c ≤ 1) (hd : 1536*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by
  grind

end

theorem cubicInvariant (x y z : R) :
    cubic z y (y*z-x) = cubic x y z := by
  unfold cubic
  grind

theorem contrast (p q root : R) (hr : root^2 = p*q) :
    (p+q)^2-(p-q)^2 = 4*root^2 := by
  grind

def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n + n

theorem visits (n : Nat) :
    8*pairs (n+1) + 1 = (2*n+1)^2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    change 8 * (pairs (n+1) + (n+1)) + 1 = (2*(n+1)+1)^2
    have step : (2*(n+1)+1)^2 = (2*n+1)^2 + 8*(n+1) := by
      simp only [Nat.pow_two, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
      omega
    rw [step, ← ih, Nat.mul_add 8 (pairs (n+1))]
    omega

#print axioms visits
#print axioms cubicInvariant
#print axioms contrast
#print axioms central
#print axioms transition
#print axioms fricke
#print axioms compactSign
#print axioms cycleBudget
#print axioms densityBudget
#print axioms retained
#print axioms purityBudget
#print axioms fourAxes
end Batch14
