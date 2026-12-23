import Std

/- Finite algebra for binary refinements of a boundary law.
   This file contains no analytic or Wilson transfer assumptions.
   Powers and products below are in an arbitrary commutative ring.
   Cancellation and inequalities require its linear order. -/
open Std Lean.Grind
namespace Slice
variable {R : Type} [CommRing R]

-- The local purity loss splits into two within-cell and one between-cell term.
theorem split {a b l r c : R} (h : a+b=1) :
    1-(a*a*l+b*b*r+2*a*b*c) =
    a*(1-l)+b*(1-r)+a*b*(l+r-2*c) := by
  have hh : 1-(a*a*l+b*b*r+2*a*b*c) -
      (a*(1-l)+b*(1-r)+a*b*(l+r-2*c)) =
      (1-(a+b))*(1+a*l+b*r) := by grind
  rw [h] at hh
  grind

-- p is fixed across the tree. At each node, s is purity, t is the
-- cumulative contrast score, and e is the residual loss at its leaves.
inductive Tree (p : R) : R → R → R → Prop where
  | tip (s : R) : Tree p s 0 (1-s)
  | fork (a b l r c L G E F w : R) (mass : a+b=1)
      (score : p*w=a*b*(l+r-2*c))
      (left : Tree p l L E) (right : Tree p r G F) :
      Tree p (a*a*l+b*b*r+2*a*b*c) (a*L+b*G+w) (a*E+b*F)

theorem telescope {p s t e : R} (h : Tree p s t e) : 1-s=p*t+e := by
  induction h with
  | tip _ => grind
  | fork a b l r c L G E F w mass score _ _ il ir =>
    rw [split mass, il, ir]
    calc
      _ = a*(p*L+E)+b*(p*G+F)+p*w := by rw [score]
      _ = _ := by grind

theorem atRoot {p t e : R} (h : Tree p p t e) : p*(1+t)=1-e := by
  have ht := telescope h
  grind

-- For a two-cell root with symmetric doubled joint law U,W,W,V,
-- marginal U+W and single-cell reference mass a, subtract the marginal
-- product first. The remaining square is the one-slice drift.
theorem drift {a b U V W : R} (mass : a+b=1) (joint : U+V+2*W=1) :
    b*b*U+a*a*V-2*a*b*W = (U-(U+W)^2) + (U+W-a)^2 := by
  have hb : b=1-a := by grind
  have hV : V=1-U-2*W := by grind
  rw [hb,hV]
  grind

-- A binary split using the long torus alone. u,v,w are the square
-- roots of the two child diagonal masses and the parent diagonal mass.
-- c is the long joint mass of the ordered cross rectangle L x R.
theorem increment {w u v c : R} (h : w*w=u*u+v*v+2*c) :
    (u+v-w)*(u+v+w)=2*(u*v-c) := by
  calc
    _ = u*u+v*v+2*u*v-w*w := by grind
    _ = _ := by rw [h]; grind

-- Starting at w, charge each internal vertex its binary increment.
-- l is the terminal sum and t the sum of all charges.
inductive LongTree : R → R → R → Prop where
  | tip (w : R) : LongTree w w 0
  | fork (w u v l r x y : R) (left : LongTree u l x)
      (right : LongTree v r y) : LongTree w (l+r) ((u+v-w)+x+y)

theorem longSum {w l t : R} (h : LongTree w l t) : l=w+t := by
  induction h with
  | tip => grind
  | fork w u v l r x y _ _ il ir =>
    rw [il,ir]
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem gain {w u v c : R} (h : w*w=u*u+v*v+2*c)
    (psd : c ≤ u*v) (pos : 0 < u+v+w) : w ≤ u+v := by
  have eq := increment h
  have nn : 0 ≤ 2*(u*v-c) := by grind
  have hn : 0 ≤ (u+v-w)*(u+v+w) := by rw [eq]; exact nn
  have guard : ¬ u+v-w < 0 := by
    intro hneg
    exact (Std.not_lt_of_ge hn) (OrderedRing.mul_neg_of_neg_of_pos hneg pos)
  grind

-- a,b are conditional masses, l,r the child purities, c their overlap.
-- U,V,W are the doubled probabilities LL,RR,LR divided by the square
-- of the parent mass. The final hypothesis defines the contrast score.
theorem contrast {p a b l r c U V W w : R} (ha : 0 < a) (hb : 0 < b)
    (hU : p*U = a*a*l) (hV : p*V = b*b*r) (hW : p*W = a*b*c)
    (hw : a*b*w = b*b*U + a*a*V - 2*a*b*W) :
    p*w = a*b*(l+r-2*c) := by
  have h : a*b*(p*w) = a*b*(a*b*(l+r-2*c)) := by
    calc
      _ = p*(a*b*w) := by grind
      _ = p*(b*b*U+a*a*V-2*a*b*W) := by rw [hw]
      _ = b*b*(p*U) + a*a*(p*V) - 2*a*b*(p*W) := by grind
      _ = _ := by rw [hU,hV,hW]; grind
  have pos := OrderedRing.mul_pos ha hb
  have left : ¬ p*w < a*b*(l+r-2*c) := by
    intro hlt
    have contra := OrderedRing.mul_lt_mul_of_pos_left hlt pos
    exact (Std.not_lt_of_ge (Std.le_of_eq h.symm)) contra
  have right : ¬ a*b*(l+r-2*c) < p*w := by
    intro hlt
    have contra := OrderedRing.mul_lt_mul_of_pos_left hlt pos
    exact (Std.not_lt_of_ge (Std.le_of_eq h)) contra
  grind

-- If a good cell has directional overlap at least 1-d and purity at
-- least the square of that overlap, the terminal cost is at most 2d.
theorem terminal {s t d : R} (ht : 1-d ≤ t) (hs : t*t ≤ s) :
    1-s ≤ 2*d := by
  have sq : 0 ≤ (1-t)^2 := OrderedRing.sq_nonneg
  have lin : 0 ≤ 1-2*t+t*t := by
    have eq : (1-t)^2 = 1-2*t+t*t := by grind
    rw [eq] at sq
    exact sq
  grind

-- In eight equiprobable terminal cells, u is the total probability
-- of a doubled pair agreeing in its cell. The analytic identification
-- p*(8*u) = 1-e is an input, as is the nonnegative terminal loss e.
theorem reject {p u e : R} (pos : 0 ≤ p) (tail : 0 ≤ e)
    (balance : p*(8*u)=1-e) (bad : 100 ≤ 799*u) : 800*p ≤ 799 := by
  have hh := OrderedRing.mul_le_mul_of_nonneg_left bad pos
  have hh' : 100*p ≤ 799*(p*u) := by
    have eq₁ : p*100=100*p := by grind
    have eq₂ : p*(799*u)=799*(p*u) := by grind
    rw [eq₁,eq₂] at hh
    exact hh
  have hu : 8*(p*u)=1-e := by
    have eq : 8*(p*u)=p*(8*u) := by grind
    exact eq.trans balance
  grind

-- Two equiprobable neutral labels, transfer entries 3/2 and 1/2.
-- Equal and different pairs have squared weights 9 and 1 after
-- clearing the denominator. Eight independent uniform colors.
theorem neutralExample :
    let diag := (3/2 : Rat)
    let off := (1/2 : Rat)
    let z₂ := (diag^2+off^2)/2
    let p := z₂ / diag^2
    let agree := (8*(diag^2+off^2)) / (64*(diag^2+off^2))
    p = 5/9 ∧ agree = 1/8 ∧ 1-p*(8*agree)=4/9 := by decide +kernel

-- Finite log losses d are supplied from the analytic comparison.
theorem fourAxes {z₀ z₁ z₂ z₃ z₄ d₀ d₁ d₂ d₃ : R}
    (h₀ : 2*z₀-z₁ ≤ d₀) (h₁ : 2*z₁-z₂ ≤ d₁)
    (h₂ : 2*z₂-z₃ ≤ d₂) (h₃ : 2*z₃-z₄ ≤ d₃)
    (budget : 100*(8*d₀+4*d₁+2*d₂+d₃) ≤ 1) :
    100*(16*z₀-z₄) ≤ 1 := by grind

#print axioms split
#print axioms telescope
#print axioms atRoot
#print axioms drift
#print axioms contrast
#print axioms terminal
#print axioms increment
#print axioms longSum
#print axioms gain
#print axioms reject
#print axioms neutralExample
#print axioms fourAxes
end Slice
