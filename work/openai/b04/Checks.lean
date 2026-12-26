import Init

/- These are conditional lemmas. No lattice or representation hypotheses
   are axioms. They have to be supplied in an application. -/

open Std Lean.Grind
namespace Reading
attribute [local instance] Semiring.natCast Ring.intCast

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Transport the two first-slot operations through two distinct spare slots.
theorem moveSlots {V : Type} (δ : V → V → R)
    (tri : ∀ a b c, δ a c ≤ δ a b + δ b c)
    (a b x y : V → V) (h : V) (u v : R)
    (ha : ∀ t s, δ (a t) (a s) ≤ δ t s)
    (hb : ∀ t s, δ (b t) (b s) ≤ δ t s)
    (hx : ∀ t s, δ (x t) (x s) ≤ δ t s)
    (hy : ∀ t s, δ (y t) (y s) ≤ δ t s)
    (ay : ∀ t, a (y t) = y (a t))
    (bx : ∀ t, b (x t) = x (b t))
    (xy : ∀ t, x (y t) = y (x t))
    (ax : δ (a h) (x h) ≤ u) (xa : δ (x h) (a h) ≤ u)
    (by' : δ (b h) (y h) ≤ v) (yb : δ (y h) (b h) ≤ v) :
    δ (a (b h)) (b (a h)) ≤ 2 * (u + v) := by
  have t₁ := tri (a (b h)) (a (y h)) (b (a h))
  have t₂ := tri (y (a h)) (y (x h)) (b (a h))
  have t₃ := tri (x (y h)) (b (x h)) (b (a h))
  have l₁ := ha (b h) (y h)
  have l₂ := hy (a h) (x h)
  have l₃ := hx (y h) (b h)
  have l₄ := hb (x h) (a h)
  rw [ay] at t₁ l₁
  rw [xy, ← bx] at l₃
  rw [xy] at t₃
  grind only

-- The normalized variance test, with no divisions or square roots.
theorem spinLoss (x y e : R)
    (mx : 2*x + y ≤ 1 + 2*e)
    (vx : (1-x)^2 ≤ 12*e) (vy : (1-y)^2 ≤ 12*e) :
    1 ≤ 29*e := by
  have tx : 0 ≤ (1-3*x)^2 := OrderedRing.sq_nonneg
  have ty : 0 ≤ (1-3*y)^2 := OrderedRing.sq_nonneg
  have id₁ : 9*(1-x)^2 - (1-3*x)^2 = 8-12*x := by grind
  have id₂ : 9*(1-y)^2 - (1-3*y)^2 = 8-12*y := by grind
  grind only

theorem overlapCap (u : R) (h : 1 ≤ 29*(1-u^2)) :
    64*u ≤ 63 := by
  have := OrderedRing.sq_nonneg (a := 64*u-63)
  grind

-- d is the sum of the three diagonal squared norms, z the squared
-- synthesis norm. The other three variables are twice the cross terms.
theorem synthesisCap (a b c p q r z : R)
    (hp : 64*p ≤ 63*(a+b)) (hq : 64*q ≤ 63*(a+c))
    (hr : 64*r ≤ 63*(b+c)) (hz : z = a+b+c+p+q+r) :
    96*z ≤ 95*(3*(a+b+c)) := by grind

theorem powerLoss (u : R) (hu : 0 ≤ u) (hu' : u ≤ 1) (m : Nat) :
    1-u^m ≤ (m : R)*(1-u) := by
  induction m with
  | zero => rw [Semiring.natCast_zero, Semiring.pow_zero]; grind
  | succ m ih =>
    have um : u^m ≤ 1 := by
      clear ih
      induction m with
      | zero => rw [Semiring.pow_zero]; grind
      | succ k hk =>
        have hh := OrderedRing.mul_nonneg (a := u) (b := 1-u^k) hu (by grind)
        rw [Semiring.pow_succ]
        grind
    have h := OrderedRing.mul_nonneg (a := 1-u) (b := 1-u^m) (by grind) (by grind)
    rw [Semiring.pow_succ, Semiring.natCast_succ]
    grind

-- q=1/(4s+2) in the unequal, multiplicity-two example.
theorem unequalLoss (q z : R) (hq : 0 ≤ q) (h₂ : 2*q ≤ 1) (m : Nat)
    (hz : 1+((1-2*q)^2)^m+(1-q)^m ≤ 3*z) :
    3*(1-z) ≤ 5*(m : R)*q := by
  have hq' := OrderedRing.sq_nonneg (a := q)
  have hh := OrderedRing.mul_nonneg (a := q) (b := 1-q) hq (by grind)
  have h1 := powerLoss ((1-2*q)^2) OrderedRing.sq_nonneg (by grind) m
  have h2 := powerLoss (1-q) (by grind) (by grind) m
  have hm : 0 ≤ (m : R) := by
    rw [← Semiring.ofNat_eq_natCast]
    exact OrderedRing.ofNat_nonneg m
  have := OrderedRing.mul_nonneg hm hq'
  grind

-- At each step the bulk terms on the two volumes are literally the same.
theorem scaleError (bulk a b r : R) (ha : a ≤ r) (hb : -b ≤ 16*r) :
    16*(bulk+a) - (16*bulk+b) ≤ 32*r := by grind

def Budget : R → List R → Prop
  | b, [] => 0 ≤ b
  | b, x::xs => x ≤ b ∧ ∃ t, 2*t ≤ b ∧ Budget t xs

theorem finiteBudget (b : R) (xs : List R) (h : Budget b xs) :
    xs.sum ≤ 2*b := by
  induction xs generalizing b with
  | nil =>
    simp only [Budget] at h
    simp only [List.sum_nil]
    grind
  | cons x xs ih =>
    obtain ⟨hx, t, ht, hs⟩ := h
    have := ih t hs
    rw [List.sum_cons]
    grind

-- d is the joint TV distance. r is the covariance sum of the
-- selectors, s the sum for the tests, c their cross covariance.
theorem finiteTests (d e c r s : R) (approx : d ≤ c+2*e)
    (psd : 2*c ≤ r+s) (selector : r ≤ d) : d ≤ 4*e+s := by grind

-- A mean deficit bound: v = E(1-affinity), w = E(1-affinity^2).
theorem purityLoss (e s d v w : R)
    (he : 64000*e ≤ 1) (hs : 16000*s ≤ 1)
    (hd : d ≤ 4*e+s) (hv : v ≤ 2*d) (hw : w ≤ 2*v) :
    2000*w ≤ 1 := by grind

-- Apply with l = -log(1-w), via the analytic inequality (1-w)*l ≤ w.
theorem logCost (w l : R) (hw : 2000*w ≤ 1) (hl : 0 ≤ l)
    (hlog : (1-w)*l ≤ w) : 1999*l ≤ 1 := by
  have := OrderedRing.mul_nonneg (a := 1-2000*w) (b := l) (by grind) hl
  grind

theorem boxCost (a b c d : R) (ha : 1999*a ≤ 1) (hb : 1999*b ≤ 1)
    (hc : 1999*c ≤ 1) (hd : 1999*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

#print axioms finiteTests
#print axioms purityLoss
#print axioms logCost
#print axioms boxCost
#print axioms moveSlots
#print axioms spinLoss
#print axioms overlapCap
#print axioms synthesisCap
#print axioms powerLoss
#print axioms unequalLoss
#print axioms scaleError
#print axioms finiteBudget

end Reading
