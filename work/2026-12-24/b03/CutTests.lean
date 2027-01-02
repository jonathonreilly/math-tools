import Init

/- Independent checks. No imports from the surveyed formalization. -/
namespace CutTests
open Std Lean.Grind

section Polynomial
variable {R : Type} [CommRing R]

/-- Curvature identity, with cotangents x,y,p,q and denominators cleared
    separately for each of the two pairs. -/
theorem curvatureSquare (x q d e : R) :
    (x + q) * (x*d^2 + q*e^2) - (x*q - 1)*(d-e)^2 =
    (x*d+q*e)^2 + (d-e)^2 := by
  grind

/-- Off-diagonal compression has real part r and imaginary part u.
    b,c are the measured diagonal entries in the other two pairings. -/
theorem trine (a d r u b c t : R) (ht : t*t = 3)
    (hb : 4*b = a+3*d-2*t*r) (hc : 4*c = a+3*d+2*t*r) :
    16 * (2*(a*b+b*c+c*a) - (a^2+b^2+c^2) - 3*u^2) =
    48 * (a*d-r^2-u^2) := by
  grind

theorem trineTrace (a d b c r t : R)
    (hb : 4*b = a+3*d-2*t*r) (hc : 4*c = a+3*d+2*t*r) :
    4*(a+b+c) = 6*(a+d) := by
  grind

/-- A second expression that does not involve the off-diagonal entry. -/
theorem trineSpread (a b c : R) :
    3 * (2*(a*b+b*c+c*a) - (a^2+b^2+c^2)) =
    (a+b+c)^2 - 2*((a-b)^2+(b-c)^2+(c-a)^2) := by
  grind

/-- Exact projector expansion for two real unit vectors in a plane. -/
theorem projector (a b c d : R) (h : a^2+b^2=1) (k : c^2+d^2=1) :
    (a^2-c^2)^2 + 2*(a*b-c*d)^2 + (b^2-d^2)^2 = 2*(1-(a*c+b*d)^2) := by
  grind
end Polynomial

section Budget
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

theorem compareLoss (e l : R) (he : 0 ≤ e) (h : e ≤ l) :
    e*l ≤ e*(e+l) ∧ e*(e+l) ≤ 2*(e*l) := by
  have h0 : 0 ≤ e*e := OrderedRing.mul_nonneg he he
  have h1 : 0 ≤ e*(l-e) := OrderedRing.mul_nonneg he (by grind)
  grind

theorem compression (Rfull Rkeep e L : R)
    (he : 0 ≤ e) (h : e ≤ 1) (hL : 0 ≤ L)
    (hs : (1-e)^2*(1-L) ≤ Rkeep) (hf : Rkeep ≤ Rfull) :
    1-Rfull ≤ 2*e+L := by
  have h1 : 0 ≤ e*e := OrderedRing.mul_nonneg he he
  have h2 : 0 ≤ e*(2-e)*L := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg he (by grind)) hL
  grind

theorem sectorCharge (w x y : R) (h : x ≤ y) : w^2*x ≤ w^2*y := by
  have h1 : 0 ≤ w^2 := OrderedRing.sq_nonneg
  have h2 : 0 ≤ w^2*(y-x) := OrderedRing.mul_nonneg h1 (by grind)
  grind

/-- t is the top-state contribution, e is the smaller eigenvalue of the
    compression, s is its trace. Include the complement with e = 0. -/
theorem packedTrace (xs : List (R × R × R))
    (h : ∀ p ∈ xs, p.1 + p.2.1 ≤ p.2.2) :
    (xs.map fun p => p.1).sum + (xs.map fun p => p.2.1).sum ≤
    (xs.map fun p => p.2.2).sum := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hi := ih (fun p hp => h p (by simp [hp]))
    simp only [List.map_cons, List.sum_cons]
    grind

/-- Purity is at most the top eigenvalue and at most the sum
    of the squares of the top eigenvalue and the remaining mass. -/
theorem packedSharp (top purity E : R) (ht : purity ≤ top)
    (hp : purity ≤ top^2+(1-top)^2) (hb : top+E ≤ 1) :
    2*E*(1-E) ≤ 1-purity := by
  by_cases h : 2*top ≤ 1
  · have h0 : 0 ≤ (2*E-1)^2 := OrderedRing.sq_nonneg
    grind
  · have h1 : 0 ≤ (1-top-E)*(top-E) :=
      OrderedRing.mul_nonneg (by grind) (by grind)
    grind

theorem veto (top purity packed : R) (a : purity ≤ top)
    (b : top + packed ≤ 1) (c : 1 < 800*packed) :
    1 < 800*(1-purity) := by
  grind

theorem rectangles (d₀ d₁ d₂ d₃ : R)
    (a : 1599*d₀ ≤ 1) (b : 1599*d₁ ≤ 1)
    (c : 1599*d₂ ≤ 1) (d : 1599*d₃ ≤ 1) :
    100*(8*d₀+4*d₁+2*d₂+d₃) ≤ 1 := by
  grind
end Budget

/-- Central term of the product in the order-eight Heisenberg group. -/
def center (a _b z _c d w : Bool) := xor (xor z w) (a && d)
theorem swap (a b z c d w : Bool) :
    xor (center a b z c d w) (center c d w a b z) =
    xor (a && d) (c && b) := by
  cases a <;> cases b <;> cases z <;> cases c <;> cases d <;> cases w <;> decide

#print axioms curvatureSquare
#print axioms trine
#print axioms trineTrace
#print axioms trineSpread
#print axioms projector
#print axioms compareLoss
#print axioms compression
#print axioms sectorCharge
#print axioms packedTrace
#print axioms packedSharp
#print axioms veto
#print axioms rectangles
#print axioms swap
end CutTests
