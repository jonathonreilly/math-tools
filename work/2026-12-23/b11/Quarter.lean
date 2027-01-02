import Std

-- Scalar parts of the trace and Wilson estimates in tools/open-slab-residual.md
-- and tools/loop-frame.md. No spectral or measure theory is assumed here.
open Lean.Grind Std
namespace Quarter

section
variable {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Apply to fourth roots of the four path products.
theorem paths (u v w z : R) :
    4*u*v*w*z ≤ u^4 + v^4 + w^4 + z^4 := by
  have h₁ : 0 ≤ (u^2 - v^2)^2 := OrderedRing.sq_nonneg
  have h₂ : 0 ≤ (w^2 - z^2)^2 := OrderedRing.sq_nonneg
  have h₃ : 0 ≤ (u*v - w*z)^2 := OrderedRing.sq_nonneg
  grind

theorem endpoints (p r s : R) (hp : 0 ≤ p) :
    2*p*r*s ≤ p*r^2 + p*s^2 := by
  have h : 0 ≤ p*(r-s)^2 := OrderedRing.mul_nonneg hp OrderedRing.sq_nonneg
  grind

theorem harnack (c r x y : R)
    (h : r + x ≤ c*(r-y)) (hxy : y ≤ x) : (c+1)*y ≤ (c-1)*r := by
  grind
end

theorem geometry : 384*32 = 12288 ∧ 2*12288 ≤ 160^2 := by decide
theorem oneBlock : 2*383^384 ≤ (384:Nat)^384 := by decide +kernel
theorem inverseMoment :
    (16^6 * 2^32 + 2 * 10^6 * 15^6 : Nat) < 2 * 15^6 * 2^32 := by decide
theorem powers : (2:Nat)^2 * (2^12)^3 = (2^19)^2 ∧ 8^4 = 2^12 := by decide
theorem boxes : (100:Nat)*2*(8+4+2+1) < 2^12 := by decide

#print axioms paths
#print axioms endpoints
#print axioms harnack
#print axioms geometry
#print axioms oneBlock
#print axioms inverseMoment
#print axioms powers
#print axioms boxes
end Quarter
