import Init

/- Bounds for the expansion of a finite list of interaction factors.
   The input A evaluates the terms with exactly the selected factors.
   No independence or analytic estimate is hidden in the conclusion. -/
namespace Block

class Laws (R : Type) [Add R] [Mul R] [OfNat R 1] [LE R] : Prop where
  trans : ∀ {x y z : R}, x ≤ y → y ≤ z → x ≤ z
  mono : ∀ {a b c d : R}, a ≤ b → c ≤ d → a + c ≤ b + d
  mul_one : ∀ a : R, a * 1 = a
  one_mul : ∀ a : R, 1 * a = a
  mul_assoc : ∀ a b c : R, (a * b) * c = a * (b * c)
  mul_comm : ∀ a b : R, a * b = b * a
  mul_add : ∀ a b c : R, a * (b+c) = a*b + a*c
  add_mul : ∀ a b c : R, (a+b) * c = a*c + b*c

open Laws
variable {ι E R : Type} [Add E] [Add R] [Mul R] [OfNat R 1] [LE R] [Laws R]

def expand (A : List ι → E) (selected : List ι) : List ι → E
  | [] => A selected
  | i :: more => expand A selected more + expand A (i :: selected) more

def charge (w : ι → R) : List ι → R
  | [] => 1
  | i :: more => w i * charge w more

def budget (w : ι → R) : List ι → R
  | [] => 1
  | i :: more => (1 + w i) * budget w more

theorem bound (A : List ι → E) (w : ι → R) (C : R)
    (N : E → R) (tri : ∀ a b, N (a + b) ≤ N a + N b)
    (h : ∀ s, N (A s) ≤ C * charge w s) (todo selected : List ι) :
    N (expand A selected todo) ≤ C * charge w selected * budget w todo := by
  induction todo generalizing selected with
  | nil => simpa only [expand, budget, mul_one] using h selected
  | cons i t ih =>
    rw [expand, budget]
    apply trans (tri _ _)
    have step := mono (ih selected) (ih (i :: selected))
    rw [charge, mul_comm (w i) (charge w selected)] at step
    rw [add_mul, one_mul, mul_add]
    simpa only [mul_assoc] using step

theorem interaction_bound (A : List ι → E) (w : ι → R) (C : R)
    (N : E → R) (tri : ∀ a b, N (a + b) ≤ N a + N b)
    (h : ∀ s, N (A s) ≤ C * charge w s) (todo : List ι) :
    N (expand A [] todo) ≤ C * budget w todo := by
  simpa only [charge, mul_one] using bound A w C N tri h todo []

#print axioms interaction_bound
end Block
