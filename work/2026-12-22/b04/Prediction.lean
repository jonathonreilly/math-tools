import Init

/- Finite experiments with a hidden sign. w is mass under the mixture,
   m the posterior sign mean, a the sum of the terminal affinity masses,
   v the sum of mass times squared changes of m below this node.
   This formalizes the deterministic certificate only. -/
open Std Lean.Grind
namespace Prediction

variable {R : Type} [CommRing R]

theorem update (p q t m : R)
    (h : (t*p + (1-t)*q)*m = t*p - (1-t)*q) :
    (t*p + (1-t)*q)*(m - (2*t-1)) = 2*t*(1-t)*(p-q) := by
  grind

theorem fork_identity (u v l r m : R) (h : u*l + v*r = (u+v)*m) :
    u*(l-m)^2 + v*(r-m)^2 + (u+v)*m^2 = u*l^2 + v*r^2 := by
  have aux := congrArg (fun z => 2*m*z) h
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

inductive Tree (R : Type) [CommRing R] [LE R] : R → R → R → R → Prop where
  | leaf (w m g : R) (hw : 0 ≤ w) (hg : 0 ≤ g) (hu : g ≤ 1)
      (hc : m^2 + g^2 = 1) : Tree R w m (w*g) 0
  | fork {u v l r a b s t : R} (m : R)
      (left : Tree R u l a s) (right : Tree R v r b t)
      (balance : u*l + v*r = (u+v)*m) :
      Tree R (u+v) m (a+b) (s+t+u*(l-m)^2+v*(r-m)^2)

theorem sandwich {w m a v : R} (h : Tree R w m a v) :
    w-a ≤ v+w*m^2 ∧ v+w*m^2 ≤ 2*(w-a) := by
  induction h with
  | leaf w m g hw hg hu hc =>
    have hl := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hw hg)
      (OrderedAdd.sub_nonneg_iff.mpr hu)
    have hr := OrderedRing.mul_nonneg hw (OrderedRing.sq_nonneg (a := 1-g))
    have hc' := congrArg (fun z => w*z) hc
    grind
  | @fork u v l r a b s t m left right balance ihl ihr =>
    have he := fork_identity u v l r m balance
    grind

theorem budget {a v : R} (h : Tree R 1 0 a v) (hv : 1501*v ≤ 1) :
    1500*(1-a) ≤ a := by
  have h' := (sandwich h).1
  grind

theorem four_axes (d e f g : R) (hd : 1500*d ≤ 1) (he : 1500*e ≤ 1)
    (hf : 1500*f ≤ 1) (hg : 1500*g ≤ 1) :
    100*(8*d + 4*e + 2*f + g) ≤ 1 := by
  grind

#print axioms update
#print axioms fork_identity
#print axioms sandwich
#print axioms budget
#print axioms four_axes
end Prediction
