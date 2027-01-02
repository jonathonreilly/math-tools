import Init

open Lean.Grind
namespace Parity
variable {R : Type} [Ring R]
theorem localX (x z : R) (xx : x*x=1) (zz : z*z=1) (zx : z*x= -(x*z)) :
    (x+x*z)*(x-x*z) = 2-2*z ∧ (x*z)*x - x*(x*z) = -(2*z) := by
  have xzx : x*z*x = -z := by
    rw [Semiring.mul_assoc, zx, Ring.mul_neg, ← Semiring.mul_assoc, xx, Semiring.one_mul]
  have xzxz : x*z*(x*z) = -1 := by
    rw [← Semiring.mul_assoc,xzx,Ring.neg_mul,zz]
  have xxz : x*(x*z) = z := by
    rw [← Semiring.mul_assoc,xx,Semiring.one_mul]
  constructor
  · rw [Ring.sub_eq_add_neg,Semiring.left_distrib,Semiring.right_distrib,
        Ring.mul_neg, Semiring.right_distrib, xx, xzx, xxz, xzxz]
    grind
  · rw [xzx, xxz]
    grind

abbrev Pair (R : Type) := R × R
def tot (f : Pair R → R) : List (Pair R) → R
  | [] => 0
  | p::l => f p + tot f l
def k : List (Pair R) → R := tot (fun _ => 1)
def S : List (Pair R) → R := tot Prod.fst
def Z : List (Pair R) → R := tot Prod.snd
def A : List (Pair R) → R := tot (fun p => p.1*p.2)
def F (p : Pair R) : R := p.1 + p.1*p.2
def G (p : Pair R) : R := p.1 - p.1*p.2
def H (p : Pair R) : R := F p * G p

-- Only the two mixed commutations with the remaining sum are needed.
inductive Good : List (Pair R) → Prop where
| nil : Good []
| cons (x z : R) (l : List (Pair R))
    (xx : x*x=1) (zz : z*z=1) (zx : z*x= -(x*z))
    (c : x*A l=A l*x) (d : x*z*S l=S l*(x*z)) (old : Good l) :
    Good ((x,z)::l)

theorem split (l : List (Pair R)) :
    tot F l = S l + A l ∧ tot G l = S l - A l := by
  induction l with
  | nil => simp only [S,A,tot]; constructor <;> grind
  | cons p l ih =>
    simp only [S,A,tot, F, G] at *
    constructor <;> grind

theorem agg {l : List (Pair R)} (g : Good l) :
    tot H l = 2*(k l - Z l) ∧ A l*S l - S l*A l = -(2*Z l) := by
  induction g with
  | nil => simp only [S,A,tot,k,Z]; constructor <;> grind
  | cons x z l xx zz zx c d _ ih =>
    obtain ⟨fst,snd⟩ := localX x z xx zz zx
    change H (x,z) + tot H l = 2*((1+k l) - (z+Z l)) ∧
      (x*z+A l)*(x+S l)-(x+S l)*(x*z+A l) = -(2*(z+Z l))
    constructor
    · change H (x,z) = 2-2*z at fst
      rw [fst,ih.1]
      grind
    · rw [Semiring.left_distrib, Semiring.right_distrib,
          Semiring.right_distrib, Semiring.left_distrib, Semiring.right_distrib,
          Semiring.right_distrib,c,d]
      calc
        _ = (x*z*x - x*(x*z)) + (A l*S l - S l*A l) := by grind
        _ = _ := by rw [snd,ih.2]; grind

def dif (p q : Pair R) : R := (F p - F q)*(G p - G q)
def energy : List (Pair R) → R
 | [] => 0
 | p::l => tot (dif p) l + energy l

theorem row (p : Pair R) (l : List (Pair R)) :
    tot (dif p) l = k l * H p - F p * tot G l - tot F l * G p + tot H l := by
  induction l with
  | nil => simp only [k,tot]; grind
  | cons q l ih =>
    change dif p q + tot (dif p) l = (1+k l) * H p -
      F p * (G q+tot G l) - (F q+tot F l)*G p + (H q+tot H l)
    rw [ih]
    unfold dif H
    grind

theorem variance (l : List (Pair R)) :
    energy l = k l * tot H l - tot F l * tot G l := by
  induction l with
  | nil => simp only [k,tot,energy]; grind
  | cons p l ih =>
    change tot (dif p) l + energy l =
       (1+k l)*(H p+tot H l) - (F p+tot F l)*(G p+tot G l)
    rw [ih, row]
    unfold H
    grind

-- In a star representation with self-adjoint generators, the LHS is a sum
-- of squares.  A is skew adjoint, and F is the adjoint of G.
theorem sos (l : List (Pair R)) (g : Good l) :
    energy l + (-A l)*A l = 2*(k l-1)*(k l-Z l) + 2*k l - S l*S l := by
  rw [variance, (agg g).1, (split l).1, (split l).2]
  calc
    _ = 2*k l*(k l-Z l) - S l*S l - (A l*S l - S l*A l) := by grind
    _ = _ := by rw [(agg g).2]; grind
#print axioms sos

end Parity
