import Std
open Lean.Grind

/- Algebra for the pairing test. No integration or Wilson estimate
   is inferred by these declarations. -/
namespace Pairing
variable {A : Type} [Field A]

-- a and b denote the two square roots, t the bounded test, w its
-- derivative multiplier with respect to log(p/q), all cleared of ratios.
theorem response (a b t w : A) (ht : (a+b)*t = a-b)
    (hw : (a+b)^2*w = a*b) :
    (a^2-b^2)*t = (a-b)^2 ∧
    (a-b)^2 - (a^2+b^2)*t^2 = 2*a*b*t^2 ∧
    (a+b)^2*(1-4*w) = (a-b)^2 := by
  constructor
  · calc
      _ = (a-b)*((a+b)*t) := by grind
      _ = _ := by rw [ht]; grind
  constructor
  · calc
      _ = ((a+b)*t)^2 - (a^2+b^2)*t^2 := by rw [ht]
      _ = _ := by grind
  · calc
      _ = (a+b)^2 - 4*((a+b)^2*w) := by grind
      _ = _ := by rw [hw]; grind

-- Exact polynomial for the two-row obstruction. K has diagonal 1,
-- off-diagonal s, divided by sqrt(2*(1+s^2)).
theorem binary (s : A) :
    (1+s)^4 + (1-s)^4 = 2*((1+s^2)^2+4*s^2) := by
  grind

-- Single cosine mode. b is the second harmonic and a is the first.
theorem mode [IsCharP A 0] (s x : A) :
    (1+s*x)^2 = (1+s^2/2) + 2*s*x + s^2/2*(2*x^2-1) ∧
    (1+s^2/2)^2 - (1+s^4/8) = s^2+s^4/8 := by
  constructor <;> grind => ring

-- Four steps, with log partition values z_i.
theorem telescope (a b c d e : A) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by
  grind

-- A central SU(2) loop on each cut. Write u and v for normalized
-- fundamental traces. Clear the two marginal denominators.
theorem loop [IsCharP A 0] (s u v : A) :
    let d := 1 + s^2/16
    d*(1+s*u*v)^2 - (1+s^2*u^2/4)*(1+s^2*v^2/4)
       = 2*s*d*u*v + s^2*(u^2-1/4)*(v^2-1/4) ∧
    d^2 - (1+s^4/256) = s^2/8 := by
  dsimp
  constructor <;> grind => ring

-- Divergence of the flux times d^2. For a single Haar link
-- Laplacian v = -3v and Laplacian v^2 = 2 - 8v^2.
theorem cancel [IsCharP A 0] (s u v d : A) :
    2*s*d*u*v + s^2*(u^2-1/4)*(v^2-1/4)
      + (2*s*d/3)*u*(-3*v) + (s^2/8)*(u^2-1/4)*(2-8*v^2) = 0 := by
  grind => ring

-- At s = 1/25, (3/4)(s/3 + s^2/16)(s/(1-s) + s^2/2)
-- = (3/4)(1/75 + 1/10000)(1/24 + 1/1250).
theorem loopBudget : (2000*3*(10000+75)*(1250+24) : Nat)
    < 4*75*10000*24*1250 := by decide

theorem reserve : (2*2000*1600 + 128^2*1600 : Nat) ≤ 128^2*2000 := by decide
theorem logBudget : (15*100 : Nat) < 1599 := by decide

section
open Std
variable [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A] [OrderedRing A]
-- D is the squared Hellinger distance without a factor of 1/2,
-- e is the norm of the residual. B is the purity.
theorem fluxBound (D e r C B : A) (hr : r^2 = D)
    (hs : 0 ≤ (r-e)^2)
    (hD : 4*D ≤ C + 4*e*r) (hB : 1-B ≤ 2*D) :
    1-B ≤ 2*e^2 + C := by
  have hy : 2*e*r ≤ D + e^2 := by
    have h : (r-e)^2 = r^2 + e^2 - 2*e*r := by grind
    grind
  grind

theorem cost (D e r C B : A) (hr : r^2 = D)
    (hs : 0 ≤ (r-e)^2)
    (hD : 4*D ≤ C + 4*e*r) (hB : 1-B ≤ 2*D)
    (he : 16384*e^2 ≤ 1) (hc : 2000*C ≤ 1) :
    1600*(1-B) ≤ 1 := by
  have h := fluxBound D e r C B hr hs hD hB
  grind
end

#print axioms loop
#print axioms cancel
#print axioms loopBudget
#print axioms fluxBound
#print axioms cost
#print axioms response
#print axioms binary
#print axioms mode
#print axioms telescope
#print axioms reserve
#print axioms logBudget
end Pairing
