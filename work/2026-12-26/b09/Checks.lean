import Std

/- Scalar checks for the December notes. The assumptions on derivatives and
   moments are supplied by the handwritten argument. No analysis is imported. -/
open Std Lean.Grind

namespace Batch
variable {R : Type} [CommRing R]

-- Corner coordinates s=1-x and t=1+y. The coefficient of st in the
-- second moment is 2+4/3.  K(s,0)K(0,t)-K(s,t) has the desired orientation.
theorem corner (a b c : R) (hc : 3*c = -3*a+5*b) :
    3*(a*a-c) = 3*a+3*(a*a)-5*b := by
  grind

theorem one (u : R) :
    3*u+3*(u*u)-5*(u*u) = u*(3-2*u) := by
  grind

theorem two (u a b : R) (ha : 4*a = u*u) (hb : 24*b = (u*u)*(u*u)) :
    48*(3*a+3*(a*a)-5*b) = (u*u)*((6-u)*(6+u)) := by
  grind

-- The factor 2/(2k+1) in the series comparison is at most 2/3.
theorem coefficients (k : Nat) (hk : 1 ≤ k) : 2*3 ≤ 2*(2*k+1) := by omega

-- The two fluxes agree componentwise at the switching surface.
theorem flux (v w t E Z : R) (h : v*v-w*w = t*(v*v+w*w)) :
    v*v*(2*E-Z)+w*w*(-2*E-Z) = (v*v+w*w)*(2*t*E-Z) := by
  grind

-- Differentiating E_b - 2 G x v with G' = rho (b-c).
theorem primitive (b c r G x v : R) :
    2*b*x*(r*v) + 2*v*(-r*c*x) - 2*((r*(b-c))*x*v+G*(r*v)*v+G*x*(-r*c*x))
      = -2*r*G*(v*v-c*x*x) := by
  grind

-- The rectangular ratios telescope to the periodic defect.
theorem rectangles (a b c d e : R) :
    8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) = 16*a-e := by
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem signOne (u : R) (hu : 3 < 2*u) : u*(3-2*u) < 0 := by
  have h1 : 0 < u := by grind
  have h2 : 0 < 2*u-3 := by grind
  have hp := OrderedRing.mul_pos h1 h2
  grind

theorem signTwo (u : R) (hu : 6 < u) : (u*u)*((6-u)*(6+u)) < 0 := by
  have h1 : 0 < u := by grind
  have h2 : 0 < u-6 := by grind
  have h3 : 0 < 6+u := by grind
  have hp := OrderedRing.mul_pos (OrderedRing.mul_pos h1 h1) (OrderedRing.mul_pos h2 h3)
  grind

-- If a common submeasure is bounded off an event by p and on it by q.
theorem mass (inside outside p q : R) (hi : inside ≤ q) (ho : outside ≤ p) :
    inside+outside ≤ p+q := by grind

end Batch
#print axioms Batch.corner
#print axioms Batch.one
#print axioms Batch.two
#print axioms Batch.coefficients
#print axioms Batch.flux
#print axioms Batch.primitive
#print axioms Batch.rectangles
#print axioms Batch.signOne
#print axioms Batch.signTwo
#print axioms Batch.mass

namespace Batch
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- The scalar part of the affinity argument, with square root c.
theorem charge (b c : R) (hc : b*b + c*c = 1) :
    b*b ≤ 2*(1-c) := by
  have h : 0 ≤ (1-c)*(1-c) := by
    by_cases h1 : 0 < 1-c
    · have := OrderedRing.mul_pos h1 h1
      grind
    · by_cases h2 : 0 < c-1
      · have := OrderedRing.mul_pos h2 h2
        grind
      · have : 1-c = 0 := by grind
        rw [this]
        grind
  grind

-- H(1/50), with a nonnegative square root.
theorem thresholdPrice (c : R) (hc : 0 ≤ c) (eq : 2500*(c*c) = 2499) :
    4800*(1-c) ≤ 1 := by
  apply Classical.byContradiction
  intro h
  have h1 : 0 < 4800*c+4799 := by grind
  have h2 : 0 < 4799-4800*c := by grind
  have hp := OrderedRing.mul_pos h1 h2
  grind

-- A = mean tail excess = mean R, B = charged tail second moment.
theorem budget (L H A B e : R) (loss : L ≤ H+A)
    (tail : 4*A ≤ B+4*e) (charge : B ≤ 2*L)
    (price : 4800*H ≤ 1) (err : 10000*e ≤ 1) :
    1501*L ≤ 1 := by grind

-- Sufficient lower bound on each P = 1-L.
theorem budgetPurity (L : R) (hl : 1501*L ≤ 1) :
    1500 ≤ 1501*(1-L) := by grind

-- Clearing denominators in the circle drift example.
theorem drift (a : R) (ha : 1 ≤ 25*a) (hb : a ≤ 1) :
    1+150*(1-a*a) ≤ a*(1+3800*(1-a*a)) := by
  have h1 : 0 < 3800*a-151 := by grind
  have h2 : 0 < 1+a := by grind
  have hp := OrderedRing.mul_pos h1 h2
  by_cases h : 0 < 1-a
  · have h3 : 0 < (3800*a-150)*(1+a)-1 := by grind
    have := OrderedRing.mul_pos h h3
    grind
  · have : a = 1 := by grind
    grind

-- Uniform Bessel ratio comparison after clearing denominators.
-- a=1/r_(n-1), b=r_n, x=n/beta.  r_(n-1) >= r_n gives a*b <= 1.
theorem ratio (a b x : R) (hab : a*b ≤ 1) (hr : a-b = 2*x) :
    (b+x)*(b+x) ≤ 1+x*x := by
  have he : (b+x)*(b+x) = a*b+x*x := by grind
  grind

end Batch
#print axioms Batch.charge
#print axioms Batch.thresholdPrice
#print axioms Batch.budget
#print axioms Batch.budgetPurity
#print axioms Batch.drift
#print axioms Batch.ratio

namespace Batch
variable {R : Type} [CommRing R]

-- Work directly in the quotient modulo J^4, without inverting 2.
theorem jet (J u L d c c' e t : R) (nil : J^4 = 0) (half : 2*d = L^2)
    (expansion : t = J*u*L + J^2*d*(u+(c'-c)*u^2) + J^3*e) :
    t^2*(1+c*t) = (u+t)*(u*J^2*L^2 + c'*u^2*J^3*L^3) := by
  subst t
  grind

-- In the example with J=2 the denominator is invertible modulo 16.
-- The supposed congruence would require 16 = 4*5 mod 16.
theorem badHalf : 16 % 16 ≠ (4*5 : Nat) % 16 := by decide

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Tail error vanishes if the signed drift g and the signed score y pass.
-- d=H(s)-H(t), c=sqrt(1-s^2).
theorem tailPoint (s c g y d : R) (hs : 0 < s) (hd : 0 < d)
    (hg : 1 ≤ g) (hy : 4*c*y ≤ s) :
    4*(s*c*y + d*(1-g)) ≤ s*s := by
  have h1 : 4*s*c*y ≤ s*s := by
    by_cases he : 4*c*y = s
    · have : 4*s*c*y = s*s := by grind
      grind
    · have hq : 0 < s-4*c*y := by grind
      have := OrderedRing.mul_pos hs hq
      grind
  by_cases hz : g = 1
  · subst g
    grind
  · have hq : 0 < g-1 := by grind
    have := OrderedRing.mul_pos hd hq
    grind

-- Combining the two regulator increment equations at a sensor deficit.
theorem storeStep (ds dE dy dv up down reset D lam b : R)
    (hs : ds = dy+dv-D*reset) (he : dE = dy-lam*reset-b*(up-down))
    (hn : 0 ≤ b*down) :
    ds-dE ≤ dv-(D-lam)*reset+b*up := by grind

end Batch
#print axioms Batch.jet
#print axioms Batch.badHalf
#print axioms Batch.tailPoint
#print axioms Batch.storeStep

namespace Batch
variable {R : Type} [CommRing R]

-- Pointwise trilinear form of Ad-invariance. The hypotheses spell
-- out exactly which bracket and pairing identities the test uses.
theorem doubleBracket {G : Type} [Add G] (br : G → G → G) (ip : G → G → R)
    (symm : ∀ a b, ip a b = ip b a)
    (inv : ∀ a b c, ip a (br b c) = ip (br a b) c)
    (alt : ∀ a c, ip (br a a) c = 0)
    (skew : ∀ a b c, ip (br a b) c = -ip (br b a) c)
    (lin : ∀ a b c d, ip (br a (b+c)) d = ip (br a b) d + ip (br a c) d)
    (p q : G) :
    ip p (br p q) = 0 ∧ ip q (br p q) = 0 ∧
    ip p (br (p+q) (br p q)) = ip (br p q) (br p q) ∧
    ip q (br (p+q) (br p q)) = -ip (br p q) (br p q) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [inv, alt]
  · rw [inv, symm (br q p) q, inv, alt]
  · rw [inv, lin, alt]
    grind
  · rw [inv, lin, alt q, skew q p]
    grind

-- c and t are the square roots at the observed score and cutoff.
-- d is the signed divergence including the variable multiplier a.
theorem combineTail (s c t a C d : R) :
    2*a*s*c*C + (t-c)*(1+d+2*a*s*C) =
    (t-c)*(1+d) + 2*a*s*t*C := by grind

end Batch
#print axioms Batch.doubleBracket
#print axioms Batch.combineTail
