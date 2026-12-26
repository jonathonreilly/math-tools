import Std

/- Use the sixth roots a ≥ b ≥ c of the three densities. Each pair
   affinity integrand is (a*b)^3 etc. Their geometric term is (a*b*c)^2.
   This file checks the pointwise comparison over ordered commutative
   rings. It makes no analytic or lattice assumptions. -/
namespace Matchings
open Std Lean.Grind

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

private theorem nnAdd {u v : R} (h : 0 ≤ u) (k : 0 ≤ v) : 0 ≤ u + v := by grind
private theorem nnCube {u : R} (h : 0 ≤ u) : 0 ≤ u^3 := by
  have hs : 0 ≤ u^2 := OrderedRing.sq_nonneg
  have := OrderedRing.mul_nonneg hs h
  grind
private theorem nnFourth {u : R} : 0 ≤ u^4 := by
  have h : 0 ≤ (u^2)^2 := OrderedRing.sq_nonneg
  grind

private theorem threeCubes (u v w : R) (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) :
    3*u*v*w ≤ u^3 + v^3 + w^3 := by
  have h : 0 ≤ (u+v+w) * ((u-v)^2 + (u-w)^2 + (v-w)^2) := by
    repeat' first | assumption | apply nnAdd | apply OrderedRing.mul_nonneg | apply OrderedRing.sq_nonneg
  have e : (u+v+w) * ((u-v)^2 + (u-w)^2 + (v-w)^2) =
           2 * ((u^3 + v^3 + w^3) - 3*u*v*w) := by grind
  rw [e] at h
  grind

theorem geometric_le_pairs (a b c : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    3*(a*b*c)^2 ≤ (a*b)^3 + (a*c)^3 + (b*c)^3 := by
  have h := threeCubes (a*b) (a*c) (b*c) (OrderedRing.mul_nonneg ha hb)
    (OrderedRing.mul_nonneg ha hc) (OrderedRing.mul_nonneg hb hc)
  have e : 3*(a*b*c)^2 = 3*(a*b)*(a*c)*(b*c) := by grind
  rw [e]
  exact h

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
private theorem certificate (x b c : R) :
    (x+b)^6+b^6+c^6+3*((x+b)*b*c)^2 -
        2*(((x+b)*b)^3+((x+b)*c)^3+(b*c)^3) =
    c^2*(b-c)^2*(3*b^2 + 2*b*c + c^2) +
    x*(6*b^2*c^2*(b-c)) +
    x^2*(3*b^4 + 3*b^2*c^2 + 6*b*(b-c)*(b^2+b*c+c^2)) +
    x^3*(16*b^3 + 2*(b-c)*(b^2+b*c+c^2)) +
    x^4*(15*b^2 + 6*x*b + x^2) := by grind

theorem twice_pairs_le_sum (a b c : R) (hc : 0 ≤ c) (hbc : c ≤ b) (hab : b ≤ a) :
    2*((a*b)^3+(a*c)^3+(b*c)^3) ≤ a^6+b^6+c^6+3*(a*b*c)^2 := by
  have hb : 0 ≤ b := by grind
  have hd : 0 ≤ b-c := by grind
  have hx : 0 ≤ a-b := by grind
  have h : 0 ≤ a^6+b^6+c^6+3*(a*b*c)^2 - 2*((a*b)^3+(a*c)^3+(b*c)^3) := by
    have e := certificate (a-b) b c
    have ea : a-b+b = a := by grind
    rw [ea] at e
    rw [e]
    repeat' first
      | assumption
      | apply nnAdd
      | apply OrderedRing.mul_nonneg
      | apply OrderedRing.sq_nonneg
      | apply nnCube
      | apply nnFourth
      | apply OrderedRing.ofNat_nonneg
  grind

theorem tolerance : 100 * (8+4+2+1 : Nat) = 1501 - 1 := by decide +kernel

/- Given the four pairs of conjugacy classes, four independent residual
   signs remain. The numerator of 2K is 3 on equal signs and 1 otherwise.
   The three pair products below are numerators of 5 times the square
   roots of the normalized densities. -/
def k (a b : Bool) : Nat := if a == b then 3 else 1
structure Pairings where
  x : Nat
  y : Nat
  z : Nat

def signs := [false, true]
def data : List Pairings :=
  signs.flatMap fun a => signs.flatMap fun b => signs.flatMap fun c =>
    signs.map fun d => ⟨k a b * k c d, k a c * k b d, k a d * k b c⟩

theorem hidden_orientation :
    data.length = 16 ∧
    (data.map fun p => p.x^2).sum = 16*25 ∧
    (data.map fun p => p.y^2).sum = 16*25 ∧
    (data.map fun p => p.z^2).sum = 16*25 ∧
    (data.map fun p => p.x*p.y).sum = 16*17 ∧
    (data.map fun p => p.x*p.z).sum = 16*17 ∧
    (data.map fun p => p.y*p.z).sum = 16*17 := by decide +kernel

#print axioms geometric_le_pairs
#print axioms twice_pairs_le_sum
#print axioms tolerance
#print axioms hidden_orientation
end Matchings
