import Std
open Std Lean.Grind

-- Constant root mode. The link phase is ((n²-1) + 2ni)/(n²+1).
-- Clear denominators, with the adjoint difference on the left.
section
variable {R : Type} [CommRing R]

theorem unit_phase (n : R) :
    (n*n-1)*(n*n-1)+(2*n)*(2*n) = (n*n+1)*(n*n+1) := by grind

theorem constant_solution (a n x y : R) (hx : 2*x = -a) (hy : 2*y = n*a) :
    -(2*x) + 2*n*y = a*(n*n+1) ∧ -(2*y)-2*n*x = 0 := by grind

theorem mean_constraints (a n x y : R)
    (h₁ : -(2*x) + 2*n*y = a*(n*n+1)) (h₂ : -(2*y)-2*n*x = 0) :
    (n*n+1)*(2*y - n*a) = 0 ∧ (n*n+1)*(2*x+a) = 0 := by
  constructor
  · calc
      _ = n*(-(2*x)+2*n*y-a*(n*n+1))-(-(2*y)-2*n*x) := by grind
      _ = 0 := by grind
  · calc
      _ = -(-(2*x)+2*n*y-a*(n*n+1))+n*(-(2*y)-2*n*x) := by grind
      _ = 0 := by grind
end

-- A field supplies cancellation. At n=D² and Da=L this gives 2y=DL.
theorem lattice_loss {R : Type} [CommRing R]
    (a D L x y inv : R) (ha : D*a = L)
    (hn : inv*(D*D*(D*D)+1) = 1)
    (h₁ : -(2*x) + 2*(D*D)*y = a*(D*D*(D*D)+1))
    (h₂ : -(2*y)-2*(D*D)*x = 0) :
    2*y = D*L := by
  have h := (mean_constraints a (D*D) x y h₁ h₂).1
  calc
    _ = inv*((D*D*(D*D)+1)*(2*y - D*D*a)) + D*L := by
        have hr (u v w : R) : u*(v*w) = (u*v)*w := by grind
        rw [hr, hn]
        grind
    _ = D*L := by grind

#print axioms unit_phase
#print axioms constant_solution
#print axioms mean_constraints
#print axioms lattice_loss
