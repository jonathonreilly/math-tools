import Std

open Lean.Grind Std
namespace TraceCheck
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- A generic positive linear integral. It need not be normalized.
structure Integral (I : Type) (R : Type) [CommRing R] [LE R] where
  val : (I → R) → R
  add : ∀ f g, val (fun i => f i + g i) = val f + val g
  scale : ∀ c f, val (fun i => c * f i) = c * val f
  mono : ∀ f g, (∀ i, f i ≤ g i) → val f ≤ val g

-- Four absolute paths over the product of four slices.
-- a,b,c,d stand for fourth roots of the three-edge path products.
-- The path identities are the four cyclic changes of variables followed
-- by integration over the two free endpoints. The other space has two slices.
theorem fourCycle {I J : Type} (E : Integral I R) (D : Integral J R)
    (F a b c d : I → R) (p r s : J → R) (budget : R)
    (hp : ∀ j, 0 ≤ p j)
    (cycle : ∀ i, F i ≤ a i * b i * c i * d i)
    (pa : E.val (fun i => (a i)^4) = D.val (fun j => p j*r j*s j))
    (pb : E.val (fun i => (b i)^4) = D.val (fun j => p j*r j*s j))
    (pc : E.val (fun i => (c i)^4) = D.val (fun j => p j*r j*s j))
    (pd : E.val (fun i => (d i)^4) = D.val (fun j => p j*r j*s j))
    (left : D.val (fun j => p j*(r j)^2) = budget)
    (right : D.val (fun j => p j*(s j)^2) = budget) :
    E.val F ≤ budget := by
  have h := E.mono (fun i => 4*F i)
      (fun i => ((a i)^4+(b i)^4)+((c i)^4+(d i)^4)) (by
    intro i
    have h₁ : 0 ≤ ((a i)^2 - (b i)^2)^2 := OrderedRing.sq_nonneg
    have h₂ : 0 ≤ ((c i)^2 - (d i)^2)^2 := OrderedRing.sq_nonneg
    have h₃ : 0 ≤ (a i*b i - c i*d i)^2 := OrderedRing.sq_nonneg
    have := cycle i
    grind)
  rw [E.scale, E.add, E.add, E.add, pa, pb, pc, pd] at h
  have k := D.mono (fun j => 2*(p j*r j*s j))
      (fun j => p j*(r j)^2 + p j*(s j)^2) (by
    intro j
    have hh : 0 ≤ p j*(r j-s j)^2 :=
      OrderedRing.mul_nonneg (hp j) OrderedRing.sq_nonneg
    grind)
  rw [D.scale, D.add, left, right] at k
  grind

-- The excitation sum can include arbitrarily many eigenvalues.
-- x is a normalized eigenvalue at time k. z is its D-step weight.
-- y is the corresponding residual eigenvalue after interlacing.
theorem interval {I : Type} (E : Integral I R) (x y z : I → R)
    (hx : ∀ i, 0 ≤ x i) (hxy : ∀ i, x i ≤ y i) (hz : ∀ i, z i ≤ (x i)^4) :
    E.val z ≤ E.val (fun i => (y i)^4) := by
  apply E.mono
  intro i
  have ha := hx i
  have hb := hxy i
  have hc := hz i
  have hd := OrderedRing.mul_nonneg (show 0 ≤ y i-x i by grind)
    (show 0 ≤ y i+x i by grind)
  have h₁ : 0 ≤ (y i)^2 := OrderedRing.sq_nonneg
  have h₂ : 0 ≤ (x i)^2 := OrderedRing.sq_nonneg
  have he := OrderedRing.mul_nonneg (show 0 ≤ (y i)^2-(x i)^2 by grind)
    (show 0 ≤ (y i)^2+(x i)^2 by grind)
  grind

#print axioms fourCycle
#print axioms interval
end TraceCheck
