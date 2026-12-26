import Std
open Lean.Grind

/- Scalar certificates for sequential conditional Hellinger costs.
   l = sqrt(q/p) on a prefix. d = (1-l)^2, h is the next conditional
   squared Hellinger distance. Under p the new d has mean d + l*h,
   and the new 2*l has mean 2*l - l*h. t is cumulative cost clipped at 1.
   The conditional expectation and spectral arguments are separate. -/
namespace Clipping
variable {A : Type} [Field A]

def d (l : A) := (1-l)^2
def lower (t x : A) := (12+9*t)*x - 8*t
def active (t x : A) := (60-20*t)*x - 105*t
def full (x twice : A) := 24*(x+twice) - 189

-- k = min(h,1-t). Works also after saturation.
theorem lowerStep (t l h k : A) :
    lower (t+k) (d l+l*h) - lower t (d l) =
    k*(3*l-1)^2 + 12*l*(h-k) + 9*(t+k)*l*h := by
  unfold lower d
  grind

theorem activeStep (t l h : A) :
    active t (d l) - active (t+h) (d l+l*h) =
    h*(5*(2*l-5)^2+20*(t+h)*l) := by
  unfold active d
  grind

theorem crossStep (t l h : A) :
    active t (d l) - full (d l+l*h) (2*l-l*h) =
    4*(2*l-5)^2 + (1-t)*(20*d l+105) := by
  unfold active full d
  grind

theorem fullStep (l h : A) :
    full (d l+l*h) (2*l-l*h) = full (d l) (2*l) := by
  unfold full
  grind

theorem terminal (t l : A) :
    (21*d l - 8*t) - lower t (d l) = 9*(1-t)*d l ∧
    active t (d l) - (24*d l-189*t) = (16+20*(1-t))*d l+84*t ∧
    full (d l) (2*l) - (24*d l-189) = 48*l := by
  unfold lower active full
  constructor
  · grind
  constructor <;> grind

theorem spectral (l : A) :
    3*(1-l^2)-2*(1-l^3) = (1-l)^2*(1+2*l) ∧
    4*(1-l)-(1-l^4) = (1-l)^2*(l^2+2*l+3) := by
  constructor <;> grind

section
open Std
variable [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A] [OrderedRing A]

-- H = terminal mean d, W = terminal mean t. Inputs are the telescope
-- and the two analytical comparisons H <= 3*(1-B) and 1-B <= 2*H.
theorem compare (H W B : A) (lo : 0 ≤ 21*H-8*W)
    (hi : 24*H-189*W ≤ 0) (left : H ≤ 3*(1-B)) (right : 1-B ≤ 2*H) :
    8*W ≤ 63*(1-B) ∧ 4*(1-B) ≤ 63*W := by
  constructor <;> grind

-- S is the weighted sum of W over the four slabs, D the weighted
-- sum of deficits, L the Wilson log deficit. 101*D <= 1 suffices.
theorem sufficient (S D : A) (hi : 4*D ≤ 63*S) (budget : 6363*S ≤ 4) :
    101*D ≤ 1 := by grind

theorem necessary (S D L : A) (lo : 8*S ≤ 63*D) (log : D ≤ L)
    (budget : 100*L ≤ 1) : 800*S ≤ 63 := by grind
end

#print axioms lowerStep
#print axioms activeStep
#print axioms crossStep
#print axioms fullStep
#print axioms terminal
#print axioms spectral
#print axioms compare
#print axioms sufficient
#print axioms necessary
end Clipping
