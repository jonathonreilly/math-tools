import Init
open Std Lean Grind
namespace TwoLists
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem fractionalProduct (p x y : R) :
    (p*x + (1-p)*y) * ((1-p)*x + p*y) =
      x*y + p*(1-p)*(x-y)^2 := by grind

-- d is the change of slope when one item is exchanged.
theorem exchangeSquares {u v Q d : R} (hd : d = u-v) (hq : u^2+v^2 ≤ Q) :
    d^2 ≤ 2*Q := by
  have h := OrderedRing.sq_nonneg (a := u+v)
  have eq : d^2 + (u+v)^2 = 2*(u^2+v^2) := by rw [hd]; grind
  grind

-- H is the common value of the active affine lines. The best of the two
-- rounding choices is at least their p-weighted average of the lower scores.
theorem weightedLower {p H Q d : R} (p0 : 0 ≤ p) (p1 : p ≤ 1)
    (h : p*(1-p)*Q ≤ H) (hq : d^2 ≤ 2*Q) :
    -1 ≤ 8*(H-p*(1-p)*d) := by
  have hp : 0 ≤ 1-p := by grind
  have ht := OrderedRing.mul_nonneg p0 hp
  have a := OrderedRing.mul_le_mul_of_nonneg_left hq ht
  have b := OrderedRing.mul_nonneg ht (OrderedRing.sq_nonneg (a := d-1))
  have c := OrderedRing.sq_nonneg (a := 2*p-1)
  grind

-- At a minimizing breakpoint, A,B are the two adjusted deficits (as gains)
-- of one active set and C,D are those of an adjacent active set.
theorem oneEighth {p H Q A B C D u v : R} (p0 : 0 < p) (p1 : p < 1)
    (left : A ≤ B) (right : D ≤ C)
    (hx : p*A+(1-p)*B = H) (hy : p*C+(1-p)*D = H)
    (swap : (C-D)-(A-B) = u-v) (hq : u^2+v^2 ≤ Q)
    (h : p*(1-p)*Q ≤ H) :
    (-1 ≤ 8*A ∧ -1 ≤ 8*B) ∨ (-1 ≤ 8*C ∧ -1 ≤ 8*D) := by
  have lb := weightedLower (Preorder.le_of_lt p0) (Preorder.le_of_lt p1)
    h (exchangeSquares swap hq)
  have eq : H-p*(1-p)*((C-D)-(A-B)) = p*A+(1-p)*D := by
    have a := congrArg (fun x => p*x) hx
    have b := congrArg (fun x => (1-p)*x) hy
    grind
  rw [eq] at lb
  by_cases aa : -1 ≤ 8*A
  · exact Or.inl ⟨aa, by grind⟩
  have dd : -1 ≤ 8*D := by
    apply LinearOrder.le_of_not_lt
    intro bad
    have pa := OrderedRing.mul_lt_mul_of_pos_left (LinearOrder.lt_of_not_le aa) p0
    have pd := OrderedRing.mul_lt_mul_of_pos_left bad (show 0 < 1-p by grind)
    grind
  exact Or.inr ⟨by grind, dd⟩

-- t = 1, values in quarters, dot product and gaps in sixteenths.
theorem tight :
    let f : Bool → Nat := fun i => if i then 3 else 1
    let g : Bool → Nat := fun i => if i then 1 else 3
    f true + f false = 4 ∧ g true + g false = 4 ∧
    ∀ i : Bool, 4 * min (f i) (g i) + 2 = f true*g true + f false*g false :=
  by decide +kernel

#print axioms fractionalProduct
#print axioms exchangeSquares
#print axioms weightedLower
#print axioms oneEighth
#print axioms tight
end TwoLists
