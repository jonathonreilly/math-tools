import Std

/- Algebraic checks for the local reading notes. The analytic steps involving
   heat kernels, Wilson integrals and limiting constructions are hand arguments. -/
namespace Batch31
set_option autoImplicit false
open Lean.Grind

section Poly
variable {R : Type} [CommRing R]

theorem squareGate (a b c : R) :
    (16 * (a + b))^2 - (16*a)^2 - (16*b)^2 - 32*(16*c) =
      512 * (a*b-c) := by grind

theorem normalResidual (s u t o : R) :
    (1+o)*u + (s-2*u+t) - s = t-(1-o)*u := by grind

theorem momentStep (s b : R) :
    3*(s+b)^2-2*b^2 = 3*s^2+6*b*s+b^2 := by grind

theorem tracialDefect (a b : R) :
    a*b - (a*b)^2 = b*(a-a^2)+a^2*(b-b^2) := by grind

theorem heatGap (a b : R) :
    2*(a^2+b^2)-(a+b)^2 = (a-b)^2 := by grind

theorem fourCycle (a b : R) : a^2+b^2-2*a*b=(a-b)^2 := by grind

-- m, l and q are total mass and unnormalized first and second moments.
-- d is the sum over unordered pairs of the product of weights times squared difference.
structure Row (R : Type) where
  m : R
  l : R
  q : R
  d : R

def row : List (R × R) → Row R
  | [] => ⟨0, 0, 0, 0⟩
  | (w,a) :: xs =>
    let t := row xs
    ⟨t.m+w, t.l+w*a, t.q+w*a^2, t.d+w*(t.q-2*a*t.l+a^2*t.m)⟩

theorem gramVariance (xs : List (R × R)) :
    (row xs).d = (row xs).m * (row xs).q - (row xs).l^2 := by
  induction xs with
  | nil =>
    simp only [row]
    grind
  | cons h xs ih =>
    cases h
    simp only [row]
    rw [ih]
    grind

def against (a : R) : List (R × R) → R
  | [] => 0
  | (w,b) :: xs => w*(a-b)^2 + against a xs

def pairs : List (R × R) → R
  | [] => 0
  | (w,a) :: xs => w*against a xs + pairs xs

theorem scoreSum (a : R) (xs : List (R × R)) :
    against a xs = (row xs).q - 2*a*(row xs).l + a^2*(row xs).m := by
  induction xs with
  | nil =>
    simp only [against,row]
    grind
  | cons h xs ih =>
    cases h
    simp only [against,row,ih]
    grind

theorem pairIdentity (xs : List (R × R)) :
    pairs xs = (row xs).m * (row xs).q - (row xs).l^2 := by
  rw [← gramVariance]
  induction xs with
  | nil => rfl
  | cons h xs ih =>
    cases h
    simp only [pairs,row,scoreSum,ih]
    grind

theorem predictorError (m l q b : R) :
    m*(q-2*b*l+b^2*m) = (m*q-l^2)+(l-m*b)^2 := by grind

end Poly

theorem braidAtTwenty :
    ((20-1)*(20-2)-(3*20-4))*513 = 143*3*((20-1)*(20-2)) ∧
    4*143 > (513 : Nat) := by decide

theorem fourthMargin : 3*1000 > (15*64 : Nat) := by decide

theorem blockConstants (a b : Nat) :
    2*b + 2*(3*a+4*b) = 6*a+10*b := by omega

theorem tensorPacking : 3*4^4 < (2*3)^4 := by decide

-- n a^4 <= 1/1000^4 and 100a <= 1/10. Count each connected
-- support by a rooted traversal, then sum the geometric series.
theorem supports :
    10^6*10*900000 ≤ (1000:Nat)^4*9 := by decide

theorem endBounds :
    2*18*100000 ≤ (3600000 : Nat) ∧
    4*100000 ≤ (900000-1-4 : Nat) := by decide

theorem rectangleBudget :
    (8+4+2+1)*(100000+2*1600)*100 < (100000*1600 : Nat) := by decide

-- Counts of the four successive pressure differences, no sign assumption.
theorem telescope (a b c d e : Int) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e)=16*a-e := by omega

#print axioms squareGate
#print axioms normalResidual
#print axioms momentStep
#print axioms tracialDefect
#print axioms heatGap
#print axioms fourCycle
#print axioms gramVariance
#print axioms scoreSum
#print axioms pairIdentity
#print axioms predictorError
#print axioms braidAtTwenty
#print axioms fourthMargin
#print axioms blockConstants
#print axioms tensorPacking
#print axioms supports
#print axioms endBounds
#print axioms rectangleBudget
#print axioms telescope
end Batch31
