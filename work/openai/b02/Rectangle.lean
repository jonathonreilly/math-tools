import Init

/-!
Finite algebra for the rectangle comparison. The lists are arbitrary finite
quadrature grids with counting weights. No measure theory or field estimates
are imported. All identities below work over a commutative ring.
-/
namespace Rectangle

open Lean.Grind

variable {X Y R : Type} [CommRing R]

def total (xs : List X) (f : X → R) : R :=
  xs.foldr (fun x r => f x + r) 0

theorem total_sub (xs : List X) (f g : X → R) :
    total xs (fun x => f x - g x) = total xs f - total xs g := by
  induction xs with
  | nil => simp only [total, List.foldr_nil]; grind
  | cons x xs ih =>
    simp only [total, List.foldr_cons] at ih ⊢
    grind

theorem total_mul (xs : List X) (f g : X → R) :
    total xs (fun x => total xs (fun y => f x * g y)) = total xs f * total xs g := by
  have left (a : R) : total xs (fun x => a * g x) = a * total xs g := by
    induction xs with
    | nil => simp only [total, List.foldr_nil]; grind
    | cons x xs ih =>
      simp only [total, List.foldr_cons] at ih ⊢
      grind
  simp only [left]
  clear left
  generalize total xs g = a
  induction xs with
  | nil => simp only [total, List.foldr_nil]; grind
  | cons x xs ih =>
    simp only [total, List.foldr_cons] at ih ⊢
    grind

theorem total_twice_sub (xs : List X) (f g : X → R) :
    total xs (fun x => 2 * (f x - g x)) = 2 * (total xs f - total xs g) := by
  induction xs with
  | nil => simp only [total, List.foldr_nil]; grind
  | cons x xs ih =>
    simp only [total, List.foldr_cons] at ih ⊢
    grind

def dot (ys : List Y) (a b : Y → R) : R := total ys (fun y => a y * b y)

def minor (a b : Y → R) (y z : Y) : R := a y * b z - a z * b y

theorem row_minors (ys : List Y) (a b c d : Y → R) :
    total ys (fun y => total ys (fun z => minor a b y z * minor c d y z)) =
    2 * (dot ys a c * dot ys b d - dot ys a d * dot ys b c) := by
  let F := fun (y z : Y) => (a y * c y) * (b z * d z) - (a y * d y) * (b z * c z)
  let G := fun (y z : Y) => (b y * c y) * (a z * d z) - (b y * d y) * (a z * c z)
  have expand (y z : Y) : minor a b y z * minor c d y z = F y z - G y z := by
    dsimp [minor, F, G]
    grind
  simp only [expand, total_sub]
  dsimp [F, G, dot]
  simp only [total_sub, total_mul]
  grind

def mass (xs : List X) (ys : List Y) (A B : X → Y → R) : R :=
  total xs (fun x => dot ys (A x) (B x))

def doubled (xs : List X) (ys : List Y) (A B : X → Y → R) : R :=
  total xs (fun x => total xs (fun u => dot ys (A x) (B u) * dot ys (A u) (B x)))

theorem mixed_minors (xs : List X) (ys : List Y) (A B : X → Y → R) :
    total xs (fun x => total xs (fun u =>
      total ys (fun y => total ys (fun z =>
        minor (A x) (A u) y z * minor (B x) (B u) y z)))) =
    2 * (mass xs ys A B ^ 2 - doubled xs ys A B) := by
  simp only [row_minors, total_twice_sub, total_mul, mass, doubled]
  grind

-- A single split of a partition cell. The weight times the posterior bias
-- is the signed mass. This is the variance increment without division.
theorem split_variance (p q x y z : R) (h : p*x + q*y = (p+q)*z) :
    p*x^2 + q*y^2 - (p+q)*z^2 = p*(x-z)^2 + q*(y-z)^2 := by
  have h' := congrArg (fun v => 2*z*v) h
  grind

-- For nonnegative products, this writes the slack in the comparison with
-- the squared posterior as a sum of two nonnegative weighted squares.
theorem mixed_bias (a b c d : R) :
    (a*c-b*d)^2 - (a-b)*(c-d)*(a*c+b*d) =
    c*d*(a-b)^2 + a*b*(c-d)^2 := by grind

theorem even_lower (a b : R) :
    2*(a-b)^2*(a^2+b^2) - (a^2-b^2)^2 = (a-b)^4 := by grind

-- Weighted contribution of a binary refinement, with denominators cleared.
theorem split_cost (p q x y : R) :
    (p+q)*(p*x^2+q*y^2)-(p*x+q*y)^2 = p*q*(x-y)^2 := by grind

theorem rectangle_sum (a b c d e : R) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by grind

section Order

variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

theorem point_upper (a b c d t : R)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (ht : (a*c+b*d)*t = a*c-b*d) :
    (a-b)*(c-d) ≤ (a*c+b*d)*t^2 := by
  have h1 := OrderedRing.mul_nonneg
    (OrderedRing.mul_nonneg (show 0 ≤ c by grind) (show 0 ≤ d by grind))
    (OrderedRing.sq_nonneg (a := a-b))
  have h2 := OrderedRing.mul_nonneg
    (OrderedRing.mul_nonneg (show 0 ≤ a by grind) (show 0 ≤ b by grind))
    (OrderedRing.sq_nonneg (a := c-d))
  have hpos : 0 < a*c+b*d := by
    have h3 := OrderedRing.mul_pos ha hc
    have h4 := OrderedRing.mul_pos hb hd
    grind
  have hsq := congrArg (fun v => v^2) ht
  have hh := mixed_bias a b c d
  apply Classical.byContradiction
  intro hn
  have hlt : 0 < (a-b)*(c-d) - (a*c+b*d)*t^2 := by grind
  have hneg := OrderedRing.mul_pos hlt hpos
  have heq : ((a-b)*(c-d) - (a*c+b*d)*t^2)*(a*c+b*d) =
      -(c*d*(a-b)^2 + a*b*(c-d)^2) := by grind
  grind

theorem total_mono (xs : List X) (f g : X → R) (h : ∀ x, f x ≤ g x) :
    total xs f ≤ total xs g := by
  induction xs with
  | nil => simp only [total, List.foldr_nil]; grind
  | cons x xs ih =>
    have h0 := h x
    simp only [total, List.foldr_cons] at ih ⊢
    grind

def direct (A : X → Y → R) (x u : X) (y z : Y) := A x y * A u z

def pairing (A B : X → Y → R) (x u : X) (y z : Y) :=
  direct A x u y z * direct B x u y z

theorem finite_upper (xs : List X) (ys : List Y) (A B : X → Y → R)
    (ha : ∀ x y, 0 < A x y) (hb : ∀ x y, 0 < B x y)
    (t : X → X → Y → Y → R)
    (ht : ∀ x u y z,
      (pairing A B x u y z + pairing A B x u z y) * t x u y z =
      pairing A B x u y z - pairing A B x u z y) :
    2 * (mass xs ys A B ^ 2 - doubled xs ys A B) ≤
    total xs (fun x => total xs (fun u => total ys (fun y => total ys (fun z =>
      (pairing A B x u y z + pairing A B x u z y) * (t x u y z)^2)))) := by
  rw [← mixed_minors]
  apply total_mono
  intro x
  apply total_mono
  intro u
  apply total_mono
  intro y
  apply total_mono
  intro z
  exact point_upper (A x y * A u z) (A x z * A u y)
    (B x y * B u z) (B x z * B u y) (t x u y z)
    (OrderedRing.mul_pos (ha x y) (ha u z)) (OrderedRing.mul_pos (ha x z) (ha u y))
    (OrderedRing.mul_pos (hb x y) (hb u z)) (OrderedRing.mul_pos (hb x z) (hb u y))
    (ht x u y z)

end Order

#print axioms finite_upper
#print axioms mixed_minors
#print axioms split_variance
#print axioms mixed_bias
#print axioms even_lower
#print axioms split_cost
#print axioms rectangle_sum

end Rectangle
