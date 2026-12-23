import Init
/- Local algebra only. The spectral interpretation, real integration and
   Wilson specification are separate mathematical arguments. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace SignComparison

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Characteristic equation of the symmetric sign matrix on the weighted basis.
theorem polarIdentity (p s : R)
    (ev : s^2 - (1 - 2*p)*s - 2*p*(1-p) = 0) :
    s^2*(1-s^2) = 4*(p*(1-p))^2 := by
  have factor : s^2*(1-s^2) - 4*(p*(1-p))^2 =
      -(s^2 - (1-2*p)*s - 2*p*(1-p)) *
        (s^2 + (1-2*p)*s - 2*p*(1-p)) := by grind
  rw [ev] at factor
  grind

-- u corresponds to cosh(field), v to p(1-p).
theorem polarLoss (s u v : R) (h : s^2*(1-s^2) = 4*v^2)
    (hv : 4*u^2*v = 1) : 1 ≤ 8*u^4*(1-s) := by
  have hn := mul_nonneg (sq_nonneg (a := 1-s))
    (show 0 ≤ (1+s)^2+1 by have := sq_nonneg (a := 1+s); grind)
  have hb : 4*v^2 ≤ 2*(1-s) := by
    have haux : s^2*(1-s^2)+(1-s)^2*((1+s)^2+1) = 2*(1-s) := by grind
    grind
  have m := mul_le_mul_of_nonneg_left hb (sq_nonneg (a := 2*u^2))
  have id : (2*u^2)^2 * (4*v^2) = (4*u^2*v)^2 := by grind
  rw [id,hv] at m
  grind

-- Consequence of two one-dimensional integral estimates after clearing denominators.
theorem averagedLoss (S z c r d : R) (hS : 0 < S)
    (hz : z ≤ 1) (num : 1-z^3 ≤ 3*S*r)
    (den : 2*S*(z*c) ≤ 1-z^2) (pointwise : r ≤ 8*d) :
    z*c ≤ 12*d := by
  have hz' := mul_nonneg (sq_nonneg (a := z)) (show 0 ≤ 1-z by grind)
  have hr := mul_le_mul_of_nonneg_left pointwise (Std.le_of_lt hS)
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left hS).mp
  grind

-- Deficits of four successive rectangular doublings.
theorem fourAxes (a b c d e : R)
    (h₀ : 1500*(2*a-b) ≤ 1) (h₁ : 1500*(2*b-c) ≤ 1)
    (h₂ : 1500*(2*c-d) ≤ 1) (h₃ : 1500*(2*d-e) ≤ 1) :
    100*(16*a-e) ≤ 1 := by grind

-- Independent route using the exact weighted two-bit variance decomposition.
-- The two output values are q*a+p*b and q*a-p*b, with q=1-p.
theorem bitContraction (p q a b : R) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (sum : q = 1-p) :
    q*(q*a+p*b)^2+p*(q*a-p*b)^2 ≤
      (1-4*(p*q)^2)*(q*a^2+p*b^2) := by
  have h := OrderedAdd.add_le_add
    (mul_nonneg hq (sq_nonneg (a := b-(q-p)*a)))
    (mul_nonneg hp (sq_nonneg (a := a-(q-p)*b)))
  have eq : (1-4*(p*q)^2)*(q*a^2+p*b^2) -
      (q*(q*a+p*b)^2+p*(q*a-p*b)^2) =
      p*q*(q*(b-(q-p)*a)^2+p*(a-(q-p)*b)^2) := by
    subst q
    grind
  have hzero : (0:R)+0 = 0 := by grind
  rw [hzero] at h
  have := mul_nonneg (mul_nonneg hp hq) h
  grind

-- The scalar product bound is independent of the number of sites.
theorem productUpper (xs : List R) (g : R) (hg : 0 ≤ g)
    (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ g) :
    0 ≤ xs.prod ∧ xs.prod ≤ g^xs.length := by
  induction xs with
  | nil => simp [Semiring.pow_zero, zero_le_one, Std.le_refl]
  | cons x xs ih =>
    have hy := hx x (List.mem_cons_self ..)
    have h := ih (fun y h => hx y (List.mem_cons_of_mem x h))
    rw [List.prod_cons, List.length_cons, Semiring.pow_succ]
    constructor
    · exact mul_nonneg hy.1 h.1
    · have a := mul_le_mul_of_nonneg_right hy.2 h.1
      have b := mul_le_mul_of_nonneg_left h.2 hg
      grind

-- Strictly positive two-state chain. If the subleading powered eigenvalue u
-- is at least half the leading one, the doubling ratio is at least 9/5.
theorem chainObstruction (u : R) (h₁ : 1 ≤ 2*u) (h₂ : u ≤ 1) :
    9*(1+u^2) ≤ 5*(1+u)^2 := by
  have := mul_nonneg (show 0 ≤ 2*u-1 by grind) (show 0 ≤ 2-u by grind)
  grind

-- A positive kernel remains of nonnegative cross product after row/column
-- sign changes. It cannot produce the odd parity square this way.
theorem signObstruction (a b c d x y z w : R) (h : 0 ≤ a*b*c*d) :
    0 ≤ (x*a*z)*(x*b*w)*(y*c*z)*(y*d*w) := by
  have := mul_nonneg h (sq_nonneg (a := x*y*z*w))
  grind

#print axioms bitContraction
#print axioms productUpper
#print axioms chainObstruction
#print axioms signObstruction

#print axioms polarIdentity
#print axioms polarLoss
#print axioms averagedLoss
#print axioms fourAxes
end SignComparison
