import Init

set_option Elab.async false

/- Integer parts of the checks in coverage.md. All sums are finite.
   No representation-theoretic or analytic premises are inferred by the code. -/

namespace Stencil

def oddProduct : Nat → Nat
  | 0 => 1
  | n+1 => (2*n+1) * oddProduct n

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * factorial n

-- Numerator and denominator of the sum of the first n Newton increments.
def increments : Nat → Nat × Nat
  | 0 => (0, 1)
  | n+1 =>
    let p := increments n
    let a := 2^(2*n) * (oddProduct (n+1))^2
    let b := 4^(n+1) * factorial (2*(n+1))
    (p.1*b + a*p.2, p.2*b)

theorem coefficient :
    0 < (increments 7).2 ∧
    8192 * (increments 7).1 = 4387 * (increments 7).2 ∧
    1000 * (increments 7).1 < 536 * (increments 7).2 := by
  decide +kernel

-- h/R = 5/72. The midpoint factors supply one further 2 per node.
theorem remainder : 100000 * 400000 * 5^16 * (oddProduct 8)^2 < 144^16 := by
  decide +kernel

end Stencil

namespace Packing

theorem squareNonneg (x : Int) : 0 ≤ x*x := by
  rcases Int.le_total 0 x with hx | hx
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos hx hx

variable {α : Type}

def dot (xs : List α) (f g : α → Int) : Int :=
  (xs.map fun i => f i * g i).sum

theorem normNonneg (xs : List α) (f : α → Int) : 0 ≤ dot xs f f := by
  induction xs with
  | nil => exact Int.le_refl _
  | cons x xs ih => exact Int.add_nonneg (squareNonneg (f x)) ih

private theorem crossStep (a b u v x y z : Int) :
    a*a*(v*v+y) + b*b*(u*u+x) - 2*a*b*(u*v+z) =
    (a*v-b*u)*(a*v-b*u) + (a*a*y + b*b*x - 2*a*b*z) := by
  rw [Int.two_mul a]
  simp only [Int.mul_add, Int.mul_sub, Int.mul_comm, Int.mul_left_comm]
  omega

private theorem squareStep (a b x y z : Int) :
    (a*a+x)*(b*b+y) - (a*b+z)*(a*b+z) =
    (a*a*y + b*b*x - 2*a*b*z) + (x*y-z*z) := by
  rw [Int.two_mul a]
  simp only [Int.mul_add, Int.mul_comm, Int.mul_left_comm]
  omega

theorem cross (xs : List α) (f g : α → Int) (a b : Int) :
    0 ≤ a*a * dot xs g g + b*b * dot xs f f - 2*a*b * dot xs f g := by
  induction xs with
  | nil => simp [dot]
  | cons x xs ih =>
    simp only [dot, List.map_cons, List.sum_cons]
    rw [crossStep]
    exact Int.add_nonneg (squareNonneg _) ih

theorem cauchy (xs : List α) (f g : α → Int) :
    dot xs f g * dot xs f g ≤ dot xs f f * dot xs g g := by
  induction xs with
  | nil => exact Int.le_refl _
  | cons x xs ih =>
    apply Int.sub_nonneg.mp
    simp only [dot, List.map_cons, List.sum_cons]
    rw [squareStep]
    exact Int.add_nonneg (cross xs f g (f x) (g x)) (Int.sub_nonneg.mpr ih)

theorem overlap (ys : List α) (d a b : α → Int) (u v : Int)
    (bounds : ∀ i ∈ ys, 0 ≤ a i ∧ a i ≤ d i*u ∧ 0 ≤ b i ∧ b i ≤ d i*v) :
    dot ys a b ≤ dot ys d d * (u*v) := by
  induction ys with
  | nil => simp [dot]
  | cons i ys ih =>
    obtain ⟨ha,ha',hb,hb'⟩ := bounds i (by simp)
    have h := Int.mul_le_mul_of_nonneg_left hb' (Int.le_trans ha ha')
    have e := Int.le_trans (Int.mul_le_mul_of_nonneg_right ha' hb) h
    rw [show d i*u*(d i*v) = d i*d i*(u*v) by ac_rfl] at e
    simp only [dot, List.map_cons, List.sum_cons]
    rw [Int.add_mul]
    exact Int.add_le_add e (ih (fun j hj => bounds j (List.mem_cons_of_mem i hj)))

-- xs is the product support and ys is the common self-product support.
-- The two equalities encode evaluation at the identity and the fourth moment.
theorem fusion (xs ys : List α) (d c a b : α → Int) (u v : Int)
    (hu : 0 < u) (hv : 0 < v)
    (value : dot xs d c = u*v)
    (moment : dot xs c c = dot ys a b)
    (bounds : ∀ i ∈ ys, 0 ≤ a i ∧ a i ≤ d i*u ∧ 0 ≤ b i ∧ b i ≤ d i*v) :
    u*v ≤ dot xs d d * dot ys d d := by
  apply Int.le_of_mul_le_mul_right _ (Int.mul_pos hu hv)
  calc
    u*v*(u*v) = dot xs d c * dot xs d c := by rw [value]
    _ ≤ dot xs d d * dot xs c c := cauchy xs d c
    _ = dot xs d d * dot ys a b := by rw [moment]
    _ ≤ dot xs d d * (dot ys d d * (u*v)) :=
      Int.mul_le_mul_of_nonneg_left (overlap ys d a b u v bounds) (normNonneg xs d)
    _ = dot xs d d * dot ys d d * (u*v) := (Int.mul_assoc ..).symm

-- h is the dimension on retained labels, zero elsewhere. For a retained
-- fraction at least p/q, only its scalar mass and the full energy are needed.
theorem retained (xs ys : List α) (h d c a b : α → Int) (u v p q : Int)
    (hu : 0 < u) (hv : 0 < v) (hp : 0 ≤ p)
    (mass : p*(u*v) ≤ q * dot xs h c)
    (moment : dot xs c c = dot ys a b)
    (bounds : ∀ i ∈ ys, 0 ≤ a i ∧ a i ≤ d i*u ∧ 0 ≤ b i ∧ b i ≤ d i*v) :
    (p*p)*(u*v) ≤ (q*q)*(dot xs h h * dot ys d d) := by
  have huv := Int.mul_pos hu hv
  have he := overlap ys d a b u v bounds
  rw [← moment] at he
  have hs := Int.le_trans (cauchy xs h c)
    (Int.mul_le_mul_of_nonneg_left he (normNonneg xs h))
  apply Int.le_of_mul_le_mul_right _ huv
  calc
    p*p*(u*v)*(u*v) = (p*(u*v))*(p*(u*v)) := by ac_rfl
    _ ≤ (q * dot xs h c)*(q * dot xs h c) :=
      Int.mul_self_le_mul_self (Int.mul_nonneg hp (Int.le_of_lt huv)) mass
    _ = (q*q)*(dot xs h c * dot xs h c) := by ac_rfl
    _ ≤ (q*q)*(dot xs h h * (dot ys d d * (u*v))) :=
      Int.mul_le_mul_of_nonneg_left hs (squareNonneg q)
    _ = q*q*(dot xs h h * dot ys d d)*(u*v) := by ac_rfl

-- At least 4/9 of the mass survives when the mean deficit is at most
-- 10 units and excluded labels have deficit at least 18 units.
theorem fourNinths (mass hit : Int) (h : 18*(mass-hit) ≤ 10*mass) :
    4 * mass ≤ 9 * hit := by
  omega

end Packing

namespace Budget

theorem fourAxes (a b c d e : Int) :
    16*a-e = 8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) := by
  omega

-- -2 log(1-1/4000) ≤ 2/3999. Budget the four weights together.
theorem price : (8+4+2+1)*2*100 < 3999 ∧ 2*1500 < 3999 := by
  decide +kernel

-- Twice the trace angle cosines are x and x^3-3x.
theorem traceProduct (x : Int) : x*(x^3 - 3*x) = (x^4 - 3*x^2 + 1) - 1 := by
  rw [Int.add_sub_cancel, Int.mul_sub, Int.pow_succ' x 3,
      ← Int.mul_assoc x 3 x, Int.mul_comm x 3, Int.mul_assoc 3 x x,
      Int.pow_succ' x 1, Int.pow_one]

end Budget

#print axioms Stencil.coefficient
#print axioms Stencil.remainder
#print axioms Packing.cauchy
#print axioms Packing.fusion
#print axioms Packing.retained
#print axioms Packing.fourNinths
#print axioms Budget.fourAxes
#print axioms Budget.price
#print axioms Budget.traceProduct
