import Init
open Std Lean.Grind Lean.Grind.OrderedRing
namespace FilterBounds
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A nonnegative second difference with zero initial data.
theorem convexSeq (f : Nat → R) (h0 : f 0 = 0) (h1 : f 1 = 0)
    (h : ∀ n, 0 ≤ f (n+2) - 2*f (n+1) + f n) (n : Nat) : 0 ≤ f n := by
  suffices 0 ≤ f n ∧ f n ≤ f (n+1) from this.1
  induction n with
  | zero => grind
  | succ n ih => have hn := h n; grind

-- x n = n, s = sin² θ, u n = sin²(nθ). No trigonometry is assumed beyond
-- the displayed recurrence, the initial values and nonnegativity.
structure Wave (x u : Nat → R) (s : R) : Prop where
  start : x 0 = 0
  next : ∀ n, x (n+1) = x n + 1
  empty : u 0 = 0
  first : u 1 = s
  pos : ∀ n, 0 ≤ u n
  angle : 0 ≤ s
  recu : ∀ n, u (n+2) - 2*u (n+1) + u n = 2*s*(1-2*u (n+1))

variable {x u : Nat → R} {s : R}

def D (t v s : R) := t^2*s - v
def P (t s : R) := t^2*(t^2-1)*s^2
def Q (t s : R) := P t s * (15 - 2*(t^2-4)*s)

theorem upperSin (w : Wave x u s) (n : Nat) : 0 ≤ D (x n) (u n) s := by
  apply convexSeq (fun j => D (x j) (u j) s) _ _ _ n
  · simp only [D, w.start, w.empty]; grind
  · have hx : x 1 = x 0 + 1 := w.next 0
    simp only [D, hx, w.start, w.first]; grind
  · intro j
    have h := mul_nonneg w.angle (w.pos (j+1))
    have eq := w.recu j
    simp only [D, w.next]
    grind

theorem upperDefect (w : Wave x u s) (n : Nat) :
    0 ≤ P (x n) s - 3 * D (x n) (u n) s := by
  apply convexSeq (fun j => P (x j) s - 3 * D (x j) (u j) s) _ _ _ n
  · simp only [D,P,w.start,w.empty]; grind
  · have hx : x 1 = x 0 + 1 := w.next 0
    simp only [D,P,hx,w.start,w.first]; grind
  · intro j
    have h := mul_nonneg w.angle (upperSin w (j+1))
    have eq := w.recu j
    simp only [D, P, w.next] at h ⊢
    grind

theorem lowerDefect (w : Wave x u s) (n : Nat) :
    0 ≤ 45 * D (x n) (u n) s - Q (x n) s := by
  apply convexSeq (fun j => 45 * D (x j) (u j) s - Q (x j) s) _ _ _ n
  · simp only [D,Q,P,w.start,w.empty]; grind
  · have hx : x 1 = x 0 + 1 := w.next 0
    simp only [D,Q,P,hx,w.start,w.first]; grind
  · intro j
    have h := mul_nonneg w.angle (upperDefect w (j+1))
    have eq := w.recu j
    simp only [D, Q, P, w.next] at h ⊢
    grind

#print axioms upperSin
#print axioms upperDefect
#print axioms lowerDefect
end FilterBounds

namespace FilterBounds
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- After cancellation of t²s > 0 in upperDefect, b is the squared
-- normalized character. Both endpoints have b = 1 separately.
theorem guard (b z : R) (h : 3*(1-b) ≤ z) :
    3*(1-b*b) ≤ 2*z := by
  have hh : 0 ≤ (1-b)^2 := sq_nonneg
  grind

-- y = (d²-1)s, x = d²s, a = absolute normalized character.
theorem character (a x y s v : R) (h : 45*(1-a^2) ≥ y*(15-2*(x-4*s)))
    (h0 : 0 ≤ s) (hx : 0 ≤ x) (hd : 3*x ≤ 4*y)
    (ht : x*a^2 ≤ 1) (hv : v ≤ x) (hv1 : v ≤ 1) :
    v ≤ 10*(1-a) := by
  have e : 0 ≤ (1-a)^2 := sq_nonneg
  by_cases hh : 2*x ≤ 3
  · have k := mul_nonneg (show 0 ≤ y by grind) (show 0 ≤ 3-2*(x-4*s) by grind)
    grind
  · have k := mul_nonneg (show 0 ≤ 2*x-3 by grind) (show 0 ≤ a^2 from sq_nonneg)
    grind

-- z = squared axis dot product, A = product of squared transverse radii.
theorem axis (z A : R) (ha : 0 ≤ A) (hb : A ≤ 1) :
    4*z*(1-z) ≤ 1 ∧ 4*z*(1-z)*A ≤ 4*A*(1-z)*(1-A*(1-z)) := by
  have h : 0 ≤ (1-2*z)^2 := sq_nonneg
  have k := mul_nonneg (mul_nonneg ha (show 0 ≤ 1-A by grind))
    (show 0 ≤ (1-z)^2 from sq_nonneg)
  grind

-- f, g are the two guard deficits, b and c the radii squared.
-- t is any lower test parameter with K²t ≤ d² = n.
theorem multiplyGuards (K t n b c f g : R) (hK : 0 ≤ K) (ht : 0 ≤ t)
    (hn : K^2*t ≤ n) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hg : 0 ≤ g) (h : f ≤ 14*K*b) (k : g ≤ 8*K*c) :
    t*f*g ≤ 112*n*b*c := by
  have h1 := mul_le_mul_of_nonneg_right h (mul_nonneg ht hg)
  have h2 := mul_le_mul_of_nonneg_left k (mul_nonneg (mul_nonneg ht hK) hb)
  have h3 := mul_le_mul_of_nonneg_right hn (mul_nonneg hb hc)
  grind

-- The averaged deficit is at least (8/15)(2/3)^2 / (10*112).
-- Minorization costs 15 and passing from the fourth power costs 4.
theorem normLoss (v r deficit : R) (hr : 0 ≤ r)
    (ha : 32*v ≤ 15*9*10*112*deficit)
    (hm : deficit ≤ 15*(1-r^4)) : v ≤ 283500*(1-r) := by
  have h := mul_nonneg (show 0 ≤ (1-r)^2 from sq_nonneg)
    (show 0 ≤ r^2+2*r+3 by have : 0 ≤ r^2 := sq_nonneg; grind)
  grind

#print axioms guard
#print axioms character
#print axioms axis
#print axioms multiplyGuards
#print axioms normLoss
end FilterBounds
