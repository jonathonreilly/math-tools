import Std
open Std Lean.Grind Lean.Grind.OrderedRing
namespace LogInteraction

variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R] {I : Type}

-- The sole analytic log inequality used here is
-- (x+y)(x-y) log(x/y) >= 2(x-y)^2 for x,y>0.
-- The analytic inequality, densities and their marginal identities
-- are inputs. The log inequality follows by one real differentiation.
structure Mean (I : Type) (R : Type) [CommRing R] [LE R] where
  ev : (I → R) → R
  add : ∀ f g, ev (fun i => f i + g i) = ev f + ev g
  scale : ∀ (a : R) f, ev (fun i => a * f i) = a * ev f
  order : ∀ f g, (∀ i, f i ≤ g i) → ev f ≤ ev g

-- The double-pair law and its swapped law have densities a² and b².
-- Expanding the four marginals gives four times the interaction A.
theorem rectangle (e : Mean I R) (a b ell : I → R) (m A : R)
    (hlog : ∀ i, 2*(a i-b i)^2 ≤ (a i+b i)*(a i-b i)*ell i)
    (hloss : e.ev (fun i => (a i-b i)^2) = 2*m)
    (hrect : e.ev (fun i => (a i^2-b i^2)*ell i) = 4*A) :
    m ≤ A := by
  have h := e.order (fun i => 2*(a i-b i)^2) (fun i => (a i^2-b i^2)*ell i)
    (by intro i; have := hlog i; grind)
  rw [e.scale,hloss,hrect] at h
  grind

-- x,y are the respective densities p/(s*s) and (r*r)/(s*s).
theorem logCoercive (x y l q : R) (hq : 0 ≤ q) (hx : q*x ≤ 1) (hy : q*y ≤ 1)
    (hl : 0 ≤ (x-y)*l) (hlog : 2*(x-y)^2 ≤ (x+y)*(x-y)*l) :
    q*(x-y)^2 ≤ (x-y)*l := by
  have h1 := mul_nonneg hq (show 0 ≤ (x+y)*(x-y)*l - 2*(x-y)^2 by grind)
  have h2 := mul_nonneg (show 0 ≤ 2-q*x-q*y by grind) hl
  grind

-- A completed square absorbs the dependence on the unknown joint law.
theorem envelope (z g l q : R) (hq : 0 ≤ q) (hz : q*z^2 ≤ z*l) :
    (4*q)*(z*g) ≤ q*(z*l)+4*g^2 := by
  have h1 := sq_nonneg (a := q*z-2*g)
  have h2 := mul_nonneg hq (show 0 ≤ z*l-q*z^2 by grind)
  grind

theorem interaction (e : Mean I R) (z g l : I → R) (q A : R)
    (hq : 0 ≤ q) (hz : ∀ i, q*(z i)^2 ≤ z i*l i)
    (ha : e.ev (fun i => z i*g i) = A)
    (hmarg : e.ev (fun i => z i*l i) = 2*A) :
    q*A ≤ 2*e.ev (fun i => g i ^ 2) := by
  have h := e.order (fun i => (4*q)*(z i*g i)) (fun i => q*(z i*l i)+4*g i^2)
    (fun i => envelope _ _ _ _ hq (hz i))
  rw [e.scale,ha,e.add,e.scale,hmarg,e.scale] at h
  grind

theorem budget (q m A J : R) (hq : 0 < q) (hm : m ≤ A)
    (ha : q*A ≤ 2*J) (hj : 3002*J ≤ q) : 1500*m ≤ 1-m := by
  have h := mul_nonneg (show 0 ≤ q by grind) (show 0 ≤ A-m by grind)
  apply Classical.byContradiction
  intro bad
  have h1 := mul_pos hq (show 0 < 1501*m-1 by grind)
  grind

-- For the SU(2) class-function example at epsilon=1/64.
-- E_s trace^2 = 66/65, q = 4097/4225.
theorem exampleBudget (J q : R) (hq : 4225*q = 4097)
    (hlo : 4096*J ≥ 1) (hhi : 650^2*J ≤ 11^2) :
    3002*J < q ∧ q < 12008*J := by grind

#print axioms rectangle
#print axioms logCoercive
#print axioms envelope
#print axioms interaction
#print axioms budget
#print axioms exampleBudget
end LogInteraction
