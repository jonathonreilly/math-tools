import Std
open Std Lean.Grind

namespace FourthTree
variable {R S : Type} [Ring R]

/-- Cyclic trace of a padded diagonal block. -/
theorem rotate (t : R → S) (cyc : ∀ a b, t (a*b) = t (b*a)) (a b c d : R) :
    t ((a*b)*(c*d)) = t ((d*a)*(b*c)) := by
  rw [← Semiring.mul_assoc (a*b) c d, cyc _ d]
  simp only [Semiring.mul_assoc]

variable [CommRing S]

theorem diagonal (t : R → S) (add : ∀ a b, t (a+b) = t a + t b)
    (cyc : ∀ a b, t (a*b) = t (b*a)) (a x y : R) :
    t ((a*a+x*y)*(a*a+x*y)) =
    t ((a*a)*(a*a)) + 2*t ((y*a)*(a*x)) + t ((x*y)*(x*y)) := by
  simp only [Semiring.left_distrib, Semiring.right_distrib, add]
  rw [cyc (x*y) (a*a), rotate t cyc a a x y]
  grind

/-- The two signs of a cross block give a parallelogram identity. -/
theorem cross (t : R → S) (add : ∀ a b, t (a+b) = t a + t b)
    (neg : ∀ a, t (-a) = -t a)
    (cyc : ∀ a b, t (a*b) = t (b*a)) (a c x y : R) :
    t ((a*x+x*c)*(y*a+c*y)) + t ((a*x-x*c)*(y*a-c*y)) =
      2*t ((y*a)*(a*x)) + 2*t ((x*c)*(c*y)) := by
  simp only [Semiring.left_distrib, Semiring.right_distrib, Ring.sub_eq_add_neg, Ring.mul_neg, Ring.neg_mul, add, neg]
  rw [cyc (a*x) (y*a)]
  grind

variable [LE S] [LT S] [LawfulOrderLT S] [IsLinearOrder S] [OrderedRing S]

theorem charge (l r p u v w k b : S)
    (eq : p = l+r+2*u+2*v+2*k+2*w)
    (hw : w ≤ 2*u+2*v) (hu : u+k ≤ b) (hv : v+k ≤ b) :
    p + 10*k ≤ l+r+12*b := by
  grind

/-- Algebraic split. The second argument of lower is a trace of the
    cross product AXDX*, nonnegative when the two diagonal blocks are PSD. -/
theorem split (t : R → S) (add : ∀ a b, t (a+b) = t a + t b)
    (neg : ∀ a, t (-a) = -t a) (cyc : ∀ a b, t (a*b) = t (b*a))
    (a c x y : R) (p : S)
    (block : p = t ((a*a+x*y)*(a*a+x*y)) + t ((c*c+y*x)*(c*c+y*x)) +
                 2*t ((a*x+x*c)*(y*a+c*y)))
    (squared : 0 ≤ t ((a*x-x*c)*(y*a-c*y)))
    (positive : 0 ≤ t ((a*x)*(c*y))) :
    let l := t ((a*a)*(a*a))
    let r := t ((c*c)*(c*c))
    let k := t ((x*y)*(x*y))
    let h := t ((y*a)*(a*x)) + t ((x*c)*(c*y))
    l+r+4*h+2*k ≤ p ∧ p ≤ l+r+6*h+2*k := by
  have rot : t ((y*x)*(y*x)) = t ((x*y)*(x*y)) := rotate t cyc y x y x
  have w : t ((a*x+x*c)*(y*a+c*y)) =
      t ((y*a)*(a*x)) + t ((x*c)*(c*y)) + 2*t ((a*x)*(c*y)) := by
    simp only [Semiring.left_distrib, Semiring.right_distrib, add]
    rw [cyc (a*x) (y*a)]
    have e : t ((x*c)*(y*a)) = t ((a*x)*(c*y)) := rotate t cyc x c y a
    rw [e]
    grind
  have bound := cross t add neg cyc a c x y
  rw [diagonal t add cyc a x y, diagonal t add cyc c y x, rot] at block
  dsimp only
  grind

/-- A finite binary partition. Arguments are the true moment, the sum of
    leaf bounds, and the aggregated cross costs h and k. -/
inductive Ledger : S → S → S → S → Prop
  | leaf (v : S) (hv : 0 ≤ v) : Ledger v v 0 0
  | fork {l r ll lr hl hr kl kr : S} (p h k : S)
      (lo : l+r+4*h+2*k ≤ p) (hi : p ≤ l+r+6*h+2*k)
      (hk : 0 ≤ k)
      (left : Ledger l ll hl kl) (right : Ledger r lr hr kr) :
      Ledger p (ll+lr) (hl+hr+h) (kl+kr+k)

theorem sumTree {p d h k : S} (L : Ledger p d h k) :
    d+4*h+2*k ≤ p ∧ p ≤ d+6*h+2*k ∧ 2*(d+6*h+2*k) ≤ 3*p := by
  induction L with
  | leaf => grind
  | fork => grind

/-- Four successive time-doublings, with logarithmic bounds given. -/
theorem fourAxes (a b c d e s t u v : S)
    (h0 : 2*a-b ≤ 2*s) (h1 : 2*b-c ≤ 2*t)
    (h2 : 2*c-d ≤ 2*u) (h3 : 2*d-e ≤ 2*v)
    (budget : 200*(8*s+4*t+2*u+v) ≤ 1) :
    100*(16*a-e) ≤ 1 := by
  grind

theorem equalBudget (s t u v : S)
    (h0 : 3000*s ≤ 1) (h1 : 3000*t ≤ 1)
    (h2 : 3000*u ≤ 1) (h3 : 3000*v ≤ 1) :
    200*(8*s+4*t+2*u+v) ≤ 1 := by
  grind

#print axioms rotate
#print axioms diagonal
#print axioms cross
#print axioms charge
#print axioms split
#print axioms sumTree
#print axioms fourAxes
#print axioms equalBudget
end FourthTree
