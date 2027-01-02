import Std

/- Standalone scalar and finite checks. Analytic and operator assumptions stay explicit. -/
open Lean.Grind Std
namespace Reading

section
variable {R : Type} [CommRing R]

theorem telescope (a b c d e : R) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by grind

theorem paritySplit (x y u v : R) :
    2*((x+y)^2-u-v) = ((x+y)^2-(x-y)^2)+2*((x^2-u)+(y^2-v)) := by grind

theorem fluxInterpolation (a b u v : R) :
    (a+b)*(b*u^2+a*v^2)-a*b*(u+v)^2 = (b*u-a*v)^2 := by grind

theorem varianceSquare (a b t : R) :
    (1-a)*(2*(1-a)*b^2-4*a*t*b)+2*a^2*t^2 = 2*((1-a)*b-a*t)^2 := by grind

theorem phaseProduct (x y z u v w : R) (hx : x*x=1) (hy : y*y=1) (hz : z*z=1) :
    (x*y*u)*(y*z*v)*(z*x*w) = u*v*w := by
  have h : (x*y*u)*(y*z*v)*(z*x*w) = x*x*(y*y)*(z*z)*(u*v*w) := by grind
  rw [h, hx, hy, hz]
  grind
end

section
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- p is the mass of a fixed leading line, v the squared mass sum on its complement,
   w the squared mass sum remaining after a contraction. -/
theorem filteredLoss (p r s v w B : R)
    (h0 : 0 ≤ r) (h1 : p+r=1) (h2 : r ≤ s)
    (h3 : s=1-p*p-v) (h4 : v ≤ r*r)
    (h5 : 0 ≤ w) (h6 : w ≤ v) (h7 : B=1-p*p-w) :
    s ≤ B ∧ B ≤ s+s*s ∧ (4*s ≤ 1 → 2*B ≤ 2*s+s*s) := by
  have hs : 0 ≤ s := by grind
  have h8 := OrderedRing.mul_le_mul_of_nonneg_right h2 h0
  have h9 := OrderedRing.mul_le_mul_of_nonneg_left h2 hs
  refine ⟨by grind, by grind, ?_⟩
  intro hsmall
  have heq : s + r*r + v = 2*r := by
    have hp : p = 1-r := by grind
    rw [h3, hp]
    grind
  have h10 := OrderedRing.mul_le_mul_of_nonneg_right hsmall h0
  have h11 := OrderedRing.mul_le_mul_of_nonneg_right (show 3*r ≤ 2*s by grind) h0
  have h12 := OrderedRing.mul_le_mul_of_nonneg_left (show 3*r ≤ 2*s by grind) hs
  grind

/- The log inequalities below are assumptions. They follow by integrating 1/(1-t). -/
theorem necessaryBudget (s B e : R) (h : 2*B ≤ 2*s+s*s)
    (hl : 2*s+s*s ≤ 2*e) : B ≤ e := by grind

theorem sufficientBudget (s B e : R) (hs : 0 ≤ s) (h : s ≤ B)
    (hb : 20000*B ≤ 199) (hu : 2*(1-s)*e ≤ (2-s)*s) :
    199*e ≤ 200*B := by
  have h0 : 201*s ≤ 2 := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right h0 hs
  have h2 : (199*e)*(1-s) ≤ (200*s)*(1-s) := by grind
  have h3 : 0 < 1-s := by grind
  by_cases h4 : 199*e ≤ 200*s
  · grind
  · have h5 := OrderedRing.mul_lt_mul_of_pos_right (show 200*s < 199*e by grind) h3
    grind

theorem fourBudgets (a b c d x y z t : R)
    (ha : 199*a ≤ 200*x) (hb : 199*b ≤ 200*y)
    (hc : 199*c ≤ 200*z) (hd : 199*d ≤ 200*t)
    (hs : 20000*(8*x+4*y+2*z+t) ≤ 199) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind
end

/- Coordinates in the six words with two 1s, lexicographic order, scaled by 2. -/
def dot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum
def singA : List Int := [0,1,-1,-1,1,0]
def singB : List Int := [1,0,-1,-1,0,1]
def singC : List Int := [1,-1,0,0,-1,1]
theorem spinSigns :
    dot singA singA=4 ∧ dot singB singB=4 ∧ dot singC singC=4 ∧
    dot singA singB=2 ∧ dot singB singC=2 ∧ dot singC singA= -2 := by decide

/- Twice a unit quaternion and four times the real part of its square. -/
theorem faceSigns : (1: Int)^2+1^2+1^2+1^2=4 ∧
    (1:Int)^2-1^2-1^2-1^2= -2 ∧ (-2:Int)*2*2*4*4*4 < 0 := by decide

theorem walshStrict : (2*4+1)^2 < (2^2+1)*(4^2+1) := by decide

/- 5*44=1 mod 73. The five exponents are -3, -2, -1, 0, 1. -/
theorem quarticFilter :
    5*44%73=1 ∧ [16*44^3%73,8*44^2%73,4*44%73,2,5] = [34,12,30,2,5] := by decide
theorem cubicInputs :
    3^12%73=1 ∧ 75%3=0 ∧ 75%73=2 ∧
    31*151%219=(151-75)^2%219 ∧ 166%219=31*(151-75)%219 := by decide

end Reading
#print axioms Reading.telescope
#print axioms Reading.paritySplit
#print axioms Reading.fluxInterpolation
#print axioms Reading.varianceSquare
#print axioms Reading.phaseProduct
#print axioms Reading.filteredLoss
#print axioms Reading.necessaryBudget
#print axioms Reading.sufficientBudget
#print axioms Reading.fourBudgets
#print axioms Reading.spinSigns
#print axioms Reading.faceSigns
#print axioms Reading.walshStrict
#print axioms Reading.quarticFilter
#print axioms Reading.cubicInputs
