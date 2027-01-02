import Std
open Std Lean.Grind
namespace Scaling
variable {R : Type} [CommRing R]

/- Cleared ratio gap after the two endpoint laws have a common high mass p. -/
theorem endpoint (k s p : R) :
    (1+k*s)^2 * (1+p*(k^2-1)) * (1+p*(s^2-1))
    - (k+s)^2 * (1+p*(k^2*s^2-1))
    = (k^2-1)*(s^2-1)*(1-(1+k*s)*p)^2 := by grind

theorem cayley (k s : R) :
    ((1+k*s) - (k+s))*(k+1)*(s+1)
      = ((1+k*s) + (k+s))*(k-1)*(s-1) := by grind

/- The star update sends a = n*t/(n*t+1) to
   (1+(n-1)*(1-a))/(1+n*(1-a)). -/
theorem starStep (n t : R) :
    ((n*t+1)+(n-1)) * (n*(t+1)+1)
      = n*(t+1) * ((n*t+1)+n) := by grind

/- An off-diagonal entry in column zero cannot lie in a positive
   permutation matching of the star. -/
theorem unsupported {n : Nat} (z i : Fin n) (hne : i ≠ z)
    (p : Fin n → Fin n) (hinj : Function.Injective p)
    (hpositive : ∀ j, p j = j ∨ p j = z) : p i ≠ z := by
  have hz : p z = z := (hpositive z).elim id id
  intro hi
  exact hne (hinj (hi.trans hz.symm))

#print axioms endpoint
#print axioms cayley
#print axioms starStep
#print axioms unsupported
end Scaling
