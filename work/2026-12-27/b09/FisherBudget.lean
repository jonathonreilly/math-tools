import Std

open Lean.Grind Std
namespace FisherBudget

variable {R : Type} [CommRing R]

-- Algebra after clearing x * (p*x^2 + q)^2 in the third derivative
-- of c*(x-1)^2 - p*x^2*log(x^2) + (p*x^2+q)*log(p*x^2+q).
theorem third_derivative (p q x : R) :
    -4*p*(p*x^2+q)^2 + 4*p^2*x^2*(p*x^2+q) + 8*p^2*q*x^2 =
    4*p*q*(p*x^2-q) := by grind

-- Endpoint cancellation at r = q/p, L = log r.
theorem second_contact (p q r c L : R) (hp : p+q=1) (hr : p*r=q)
    (hc : c*(r-1)=q*L) :
    p*r^2+q=r ∧ c*(r-1)^2=p*r^2*(2*L)-r*L ∧
    2*c*(r-1)=2*p*r*L := by
  have h1 : p*r^2+q=r := by grind
  have h2 : c*(r-1)^2 = (q*L)*(r-1) := by grind
  grind

-- Count scalar coordinates in a three-dimensional slice of V vertices.
theorem tree_count (V : R) :
    3*(3*V-(V-1))-3 = 6*V := by grind

theorem weighted_count (V m : R) :
    25*(8*(6*V*m)+4*(6*(2*V)*m)+2*(6*(4*V)*m)+6*(8*V)*m) =
    4800*V*m := by grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- A finite ordered reveal. At a step the remaining information R0
-- is charged to the cheaper of the two outputs, plus the next remainder.
inductive Reveal : R → R → Prop where
  | done {r : R} (h : r ≤ 0) : Reveal r 0
  | step {r next l x y tail : R} (a : r ≤ x+next) (b : r ≤ y+next)
      (cost : 8*x ≤ l ∨ 8*y ≤ l) (more : Reveal next tail) :
      Reveal r (l + tail)

theorem reveal_bound {r s : R} (h : Reveal r s) : 8*r ≤ s := by
  induction h with
  | done => grind
  | step => grind

-- Oscillation entropy compared with squared length. Vectors are
-- represented by any ordered additive averaging operator F.
theorem oscillation_average {ι : Type} (F : (ι → R) → R)
    (mono : ∀ f g, (∀ i, f i ≤ g i) → F f ≤ F g)
    (twice : ∀ f, F (fun i => 2*f i) = 2*F f)
    (e d : ι → R) (localEnt : ∀ i, 2*e i ≤ d i ^ 2)
    (Lsq : R) (length : 4*F (fun i => d i ^ 2) ≤ Lsq) :
    8*F e ≤ Lsq := by
  have h := mono (fun i => 2*e i) (fun i => d i ^ 2) localEnt
  rw [twice] at h
  grind

theorem physical_budget (z0 z1 z2 z3 z4 s0 s1 s2 s3 : R)
    (h0 : 4*(2*z0-z1) ≤ s0) (h1 : 4*(2*z1-z2) ≤ s1)
    (h2 : 4*(2*z2-z3) ≤ s2) (h3 : 4*(2*z3-z4) ≤ s3)
    (budget : 25*(8*s0+4*s1+2*s2+s3) ≤ 1) :
    100*(16*z0-z4) ≤ 1 := by grind

theorem event_test (v d F sq : R) (v0 : 0 ≤ F) (v1 : 4*v ≤ 1)
    (cs : sq ≤ v*F) (der : d*d=sq) : 4*d^2 ≤ F := by
  have h : 4*v*F ≤ 1*F := OrderedRing.mul_le_mul_of_nonneg_right v1 v0
  grind

#print axioms third_derivative
#print axioms second_contact
#print axioms tree_count
#print axioms weighted_count
#print axioms reveal_bound
#print axioms oscillation_average
#print axioms physical_budget
#print axioms event_test
end FisherBudget
