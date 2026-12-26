import Std

/- Arithmetic for the two-block estimate. Matrix entries are rational,
   as are the toy eigenvalues. No operator or Wilson input is assumed proved. -/
namespace Slab

structure Matrix2 where
  a : Rat
  b : Rat
  c : Rat
  d : Rat

def mul (x y : Matrix2) : Matrix2 :=
  ⟨x.a*y.a+x.b*y.c, x.a*y.b+x.b*y.d, x.c*y.a+x.d*y.c, x.c*y.b+x.d*y.d⟩

def tr (x : Matrix2) := x.a+x.d

def six (x : Matrix2) : Rat :=
  let y := mul (mul x x) x
  tr (mul y y)

def visits (a b d : Rat) : Rat :=
  d^6 + 6*b^2*(a^4+a^3*d+a^2*d^2+a*d^3+d^4)
  + b^4*(9*a^2+12*a*d+9*d^2) + 2*b^6

theorem expand (a b d : Rat) :
    six ⟨a,b,b,d⟩ - a^6 = visits a b d := by
  simp only [six, tr, mul, visits]
  grind

theorem leakage (all seen inside : Rat) :
    inside + 2*(seen-inside) + (all-2*seen+inside) = all := by
  grind

theorem ratio (odd even num den : Rat) (ho : odd ≤ num) (he : den ≤ even)
    (h : 3001*num ≤ den) : 3000*(2*odd) ≤ 2*(even-odd) := by
  grind

theorem rectangular (h₀ h₁ h₂ h₃ : Rat) (a : 1500*h₀ ≤ 1)
    (b : 1500*h₁ ≤ 1) (c : 1500*h₂ ≤ 1) (d : 1500*h₃ ≤ 1) :
    100*(8*h₀+4*h₁+2*h₂+h₃) ≤ 1 := by
  grind

-- One retained eigenvalue. The discarded squared norm is e₂(K²).
theorem oneMode : 3001 * ((1/4 : Rat)^2)^3 ≤ 1 := by decide +kernel

-- Four unprojected SU(2) coordinates, two circle coordinates,
-- and two independent projected copies, at six steps.
def large (p s : Rat) : Prop := 2999 * (p^2-s) > p^2+s
instance (p s : Rat) : Decidable (large p s) := by unfold large; infer_instance

theorem unprojected :
    large (1+4*(1/4)^6) (1+4*(1/4)^12) := by decide +kernel
theorem circle :
    large (1+2*(1/2)^6) (1+2*(1/2)^12) := by decide +kernel
theorem multiplicity :
    large ((1+(1/4)^6)^2) ((1+(1/4)^12)^2) := by decide +kernel

-- 3-state kernel with eigenvalues 1,1/5,1/5. Keeping one direction fails.
-- Keeping any cell contrast leaves no cross term, and denominator ≥ 1.
theorem coarse : 3001 * (2*(1/5 : Rat)^2+(1/5)^4)^3 > 1 := by decide +kernel
theorem refined :
    3001 * ((1/5 : Rat)^6 + ((1/5)^2+(1/5)^4)^3) ≤ 1 := by decide +kernel

#print axioms Slab.expand
#print axioms Slab.leakage
#print axioms Slab.ratio
#print axioms Slab.rectangular
#print axioms Slab.oneMode
#print axioms Slab.unprojected
#print axioms Slab.circle
#print axioms Slab.multiplicity
#print axioms Slab.coarse
#print axioms Slab.refined
end Slab
