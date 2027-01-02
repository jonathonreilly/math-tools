import Std

/- Kernel checks for papers 5, 6, 15, 17, 20, 25 and for the proposed SU(2) transfer.
   The analytical hypotheses of the Wilson argument are outside this file.
   Run with Lean 4.37.1, using -j1 -M 650. -/

namespace PaperChecks
open Lean.Grind

section Polynomials
variable {K : Type} [CommRing K]

def norm6 (a b c d e f : K) := a^2 + b^2 + c^2 + d^2 + e^2 + f^2

-- 8 I - BBᵀ evaluated by the six components of Bᵀv, for σ = ±1.
def cover (σ a b c d e f : K) :=
  8 * norm6 a b c d e f -
    norm6 (a+c+e) (b+d+f) (a+c+f) (b+d-e) (a+c+σ*f) (b-d+σ*e)

theorem cover_good (a b c d e f : K) :
    cover (-1) a b c d e f =
    norm6 a b c d e f + 3*(a-c)^2 + (a-e)^2 + (b-d)^2 + 2*(b+e)^2 +
      (b-f)^2 + (c-e)^2 + (d-f)^2 + 2*d^2 + 2*f^2 := by
  unfold cover norm6
  grind

-- Paper 6. Twice the leading error, with lambda denoted by h.
theorem cancellation (h s y b : K) :
    (-2*h*s+y) - (y-h*b) - h*(b-2*s) = 0 := by grind

def norm4 (a x y z : K) := a^2 + x^2 + y^2 + z^2

-- Real component of the product of three quaternions.
def real3 (a x y z b u v w c r s t : K) :=
  (a*b-x*u-y*v-z*w)*c - (a*u+b*x+y*w-z*v)*r -
    (a*v+b*y+z*u-x*w)*s - (a*w+b*z+x*v-y*u)*t

theorem sign_difference (a x y z b u v w c r s t : K) :
    real3 a x y z b u v w c r s t - real3 b u v w a x y z c r s t =
    -2*((y*w-z*v)*r+(z*u-x*w)*s+(x*v-y*u)*t) := by
  unfold real3
  grind

-- For unit inputs the first product plus the second norm equals 2.
-- The RHS is the squared cross product plus an explicit sum of squares.
theorem defect_identity (a x y z b u v w c r s t : K) :
    norm4 a x y z * norm4 b u v w + norm4 c r s t -
      real3 a x y z b u v w c r s t - real3 b u v w a x y z c r s t =
    (y*w-z*v)^2 + (z*u-x*w)^2 + (x*v-y*u)^2 +
      (a*b-x*u-y*v-z*w-c)^2 + (a*u+b*x+r)^2 +
      (a*v+b*y+s)^2 + (a*w+b*z+t)^2 := by
  unfold real3 norm4
  grind

-- For a binary joint table use its entrywise square roots as a,b,c,d.
-- The left side is tr((MMᵀ)²), equal to tr(M⁴) for a symmetric table.
theorem binary_purity (a b c d : K) :
    (a^2+b^2)^2 + (c^2+d^2)^2 + 2*(a*c+b*d)^2 =
    (a^2+b^2+c^2+d^2)^2 - 2*(a*d-b*c)^2 := by grind

theorem four_steps (a b c d e : K) :
    8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) = 16*a-e := by grind

theorem scaled_square (x : K) : 70 * (70*x^2) = (70*x)^2 := by grind

theorem contact_square (x : K) :
    4*7705873*(7705873*x^2-3171397*x+338620) =
    (2*7705873*x-3171397)^2+(4*7705873*338620-3171397^2) := by grind

end Polynomials

theorem cover_bad : cover (1 : Int) 5 1 5 0 2 4 = -3 := by decide

theorem contact_discriminant : 3171397^2 < 4*7705873*338620 := by decide

-- An even predecessor degree fixes each bit of a deleted column.
theorem parity_support (q i j x y : Nat) (h : q = 2*i+x) (k : q = 2*j+y)
    (hx : x ≤ 1) (hy : y ≤ 1) : x = y := by omega

-- If one transverse coordinate is equal then the other cannot be
-- a positive nearest neighbor, including across a periodic wrap.
-- Apply in both coordinate orders and both point orders.
theorem separated_arms (n i j p q a b : Nat) (ha : a ≤ 1) (hb : b ≤ 1)
    (hp : p < n/2) (hc : 2*i+a = 2*j+b) :
    2*p+a+1 ≠ 2*q+b ∧ ¬(2*p+a+1 = n ∧ 2*q+b = 0) := by omega

-- The counting part of the nested-minor argument for one elementary edit.
def changes (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => changes f n + if f n = f (n+1) then 0 else 1

theorem one_jump (f : Nat → Nat) (mono : ∀ i, f i ≤ f (i+1))
    (bit : ∀ i, f i ≤ 1) (n : Nat) : changes f n ≤ 1 := by
  have total : changes f n + f 0 = f n := by
    induction n with
    | zero => simp [changes]
    | succ i ih =>
      rw [changes]
      have hi := mono i
      have hj := bit (i+1)
      split <;> omega
  have hn := bit n
  omega

-- Rational checks, with no numerical exponential evaluation.
theorem constants :
    (3/8 : Rat)^4 < 1/32 ∧
    (1-1/32 : Rat)/4 = 31/128 ∧
    6*(31/128 : Rat)^2 ≥ 7/20 ∧
    1-(1-3/8 : Rat)*(7/20) = 25/32 ∧
    (25/32 : Rat)*(16/15)^2 = 8/9 ∧
    (8/9 : Rat)^6 < 1/2 ∧
    6*16 ≤ 32^2/8 ∧
    (8 : Rat)/2^16 < 1/4000 ∧
    (3999/4000 : Rat) - 1/4000 = 1999/2000 ∧
    (15/1999 : Rat) < 1/100 ∧
    8*2*(1/40 : Rat)^2 = 1/100 := by decide +kernel

theorem record_budget :
    3*(1+3)^2 = 48 ∧ 9+48 = 57 ∧ 57+48 = 105 ∧
    105 ≤ 11^2 ∧ 18*3 ≤ 8^2 ∧ 2*11+8+1 ≤ 32 ∧
    (32/31 : Rat)*(8/9) < 15/16 ∧ (15/16 : Rat)^12 < 1/2 ∧
    6*(32 : Rat)/2^30 < 1/16 ∧
    12*17*32 = 6*1088 ∧ (1088 : Rat)/2^30 < 1/500000 ∧
    (4 : Rat)/2^20 + 2/500000 < 1/16000 ∧
    (1/16000 : Rat) + 1/16000 = 1/8000 ∧
    (60/7999 : Rat) < 1/100 ∧
    7^64 * 9 * 16000^2 < 70 * 10^64 := by decide +kernel

#print axioms cover_good
#print axioms cover_bad
#print axioms contact_square
#print axioms contact_discriminant
#print axioms parity_support
#print axioms separated_arms
#print axioms one_jump
#print axioms cancellation
#print axioms sign_difference
#print axioms defect_identity
#print axioms binary_purity
#print axioms four_steps
#print axioms scaled_square
#print axioms constants
#print axioms record_budget
end PaperChecks
