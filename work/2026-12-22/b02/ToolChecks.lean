import Std
open Std Lean.Grind
namespace ToolChecks
variable {R : Type} [CommRing R]

/- Matrix disk transform tested on a vector. A = squared norm of the vector,
   B = real part of its pairing with the image, D = squared norm of the image. -/
theorem disk (A B D c : R) :
    (A - 2*c*B + c^2*D) - (D - 2*c*B + c^2*A) =
      (1-c^2)*(A-D) := by grind

/- Three fermionic occupation indicators. The two polynomials agree formally. -/
theorem cubicOccupations (i j k : R) :
    (1-i)*(1-j)*(1-k) + i*j*k =
      1-(i+j+k)+(i*j+i*k+j*k) := by grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem swaps (u v w : R) (a : u < w ↔ w < u) (b : v < w ↔ w < v) :
    u = v := by grind

/- The remaining blocking form after joint completion. -/
theorem blocking (r V C B m U : R) (h : 1 ≤ r) (hb : 0 ≤ B)
    (hm : m ≤ B + U) : r*(V+C-B) + m ≤ r*(V+C) + U := by
  have := OrderedRing.mul_le_mul_of_nonneg_right h hb
  grind

/- Second Young bound in the moving-level argument, after multiplication by 16.
   a = K r, b = q r, p = norm of normal gradient, v = speed.
   The remaining H,V and 2K terms are not needed in this scalar lemma. -/
theorem velocity (a b p v : R) (hv : v^2 ≤ 2*p^2 + 2*a^2) :
    -12*p^2 + 16*(a+2*b)*p ≤ -2*p^2 - v^2 + 32*a^2 + 64*b^2 := by
  have sq (x : R) : 0 ≤ x*x := by
    cases LinearOrder.trichotomy 0 x with
    | inl h => exact OrderedRing.mul_nonneg (Preorder.le_of_lt h) (Preorder.le_of_lt h)
    | inr h =>
      have hx : x ≤ 0 := by grind
      exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos hx hx
  have h1 := sq (p-2*a)
  have h2 := sq (p-4*b)
  have h3 := sq a
  grind

#print axioms disk
#print axioms cubicOccupations
#print axioms swaps
#print axioms blocking
#print axioms velocity
end ToolChecks
