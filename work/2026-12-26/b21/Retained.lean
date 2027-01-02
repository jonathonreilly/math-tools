import Init

/- Ordered-ring part of the retained-slice estimate.
   a pair (w,r) stores the mass T^s h h / Z and the cosine of a pair.
   'gram' is a list of coordinates after summing the tensor features.
   Domination of the operator norm, conditional projection and the
   identification of this sum of squares are analytical inputs. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Retained
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

def moment (k : Nat) : List (R × R) → R
  | [] => 0
  | (w,r)::l => w*r^k + moment k l

def squares : List R → R
  | [] => 0
  | x::l => x^2 + squares l

theorem sos (l : List R) : 0 ≤ squares l := by
  induction l with
  | nil => simp [squares]
  | cons x l ih =>
    have hx : 0 ≤ x^2 := sq_nonneg
    rw [squares]
    grind

theorem tangent (L : List (R × R)) (t : R) (ht : 0 ≤ t)
    (hL : ∀ p ∈ L, 0 ≤ p.1 ∧ 0 ≤ p.2) :
    3*t^2*moment 1 L ≤ moment 3 L + 2*t^3*moment 0 L := by
  induction L with
  | nil => simp only [moment]; grind
  | cons p l ih =>
    obtain ⟨w,r⟩ := p
    have hw : 0 ≤ w := (hL (w,r) (by simp)).1
    have hr : 0 ≤ r := (hL (w,r) (by simp)).2
    have h := ih (fun p hp => hL p (List.mem_cons_of_mem _ hp))
    have hpos : 0 ≤ r+2*t := by grind
    have c : 0 ≤ w*(r-t)^2*(r+2*t) :=
      mul_nonneg (mul_nonneg hw sq_nonneg) hpos
    simp only [moment]
    grind

theorem retained (L : List (R × R)) (gram : List R)
    (hL : ∀ p ∈ L, 0 ≤ p.1 ∧ 0 ≤ p.2)
    (t A V B loss : R) (ht : 0 ≤ t)
    (mass : moment 0 L ≤ 1) (first : moment 1 L = t)
    (decomp : A = moment 3 L + squares gram)
    (projection : V ≤ 2*(1-A)) (variance : V+B = loss) :
    t^3 ≤ A ∧ loss ≤ B + 2*(1-t^3) := by
  have a := tangent L t ht hL
  rw [first] at a
  have b := sos gram
  have h3 : 0 ≤ t^3 := by
    have c := mul_nonneg (sq_nonneg (a := t)) ht
    grind
  have c := mul_le_mul_of_nonneg_left mass h3
  grind
#print axioms retained
end Retained
