import Std
open Std Lean.Grind Lean.Grind.OrderedRing
namespace GaussianTest

-- The short and long bounds are expressed as fractions by cross-multiplication.
def shortNum : Nat := 81 * 15 * 4 * 64 * 3 * 3^20
def shortDen : Nat := 8^20
def longNum : Nat := 51 * 49^4
def longDen : Nat := 64 * 2^32

theorem jointBudget :
    250 * (shortNum * longDen + longNum * shortDen) < shortDen * longDen := by
  decide

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Squared displacements under half-turns around y and z.
theorem rotations (x y z : R) :
    4 * (x*x+y*y+z*z) ≤
    ((x+x)*(x+x) + (z+z)*(z+z)) + ((x+x)*(x+x) + (y+y)*(y+y)) := by
  have hx : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact mul_nonneg h h
    · have h' : x ≤ 0 := by grind
      exact mul_nonneg_of_nonpos_of_nonpos h' h'
  grind

-- c is the sum of the two loop costs. E is the covariant energy.
theorem loopScale (k c u E : R) (hu : 0 ≤ u) (lower : 4*u ≤ c)
    (upper : c ≤ 2 * (4*k) * (4*k) * E) :
    256*256*u ≤ (768*k)*(768*k)*E := by
  grind

-- Reciprocal root and the doubled temporal determinant, after clearing denominators.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem doubling (x : R) :
    (1-x)*(1-x)*(1+x)*(1+x) = (1-x*x)*(1-x*x) := by grind

-- Cauchy bound used after the momentum lattice estimate.
theorem frequency (m i j k : R) :
    (m+2*i+2*j+2*k)*(m+2*i+2*j+2*k) ≤
      4*(m*m+4*(i*i+j*j+k*k)) := by
  have sq (x : R) : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact mul_nonneg h h
    · have h' : x ≤ 0 := by grind
      exact mul_nonneg_of_nonpos_of_nonpos h' h'
  have h1 := sq (m-2*i)
  have h2 := sq (m-2*j)
  have h3 := sq (m-2*k)
  have h4 := sq (2*i-2*j)
  have h5 := sq (2*i-2*k)
  have h6 := sq (2*j-2*k)
  grind

-- Sum over all origins after transporting to one of eight nearby sites.
-- cost is the sum of the selected two-plaquette squared displacements.
theorem eightCenters (a u e cost : R) (ha : a ≤ 1) (he : 0 ≤ e)
    (pick : a*u ≤ 2*cost + 2*14*14*a*e)
    (loops : cost ≤ 8*2*4*4*e) :
    a*u ≤ 1024*e := by
  have h := mul_le_mul_of_nonneg_right ha he
  grind

-- Uniform density and net, powers for the eight-center small-ball estimate,
-- and the integrated long-time correction, all with integer denominators.
theorem capBudget : (64 * 9^2 : Nat) ≤ 2^13 := by decide
theorem scaleBudget :
    ((2^13 * 1024 * 256^2)^8 * 4096 : Nat) ≤ (2^27)^12 := by decide
theorem correction : (51 * 49^4 * 5040 : Nat) < 2 * 32^8 := by decide
theorem meanBudget : (200 * (4096+250) : Nat) < 250 * 4096 := by decide

#print axioms jointBudget
#print axioms rotations
#print axioms loopScale
#print axioms doubling
#print axioms frequency
#print axioms eightCenters
#print axioms capBudget
#print axioms scaleBudget
#print axioms correction
#print axioms meanBudget
end GaussianTest
