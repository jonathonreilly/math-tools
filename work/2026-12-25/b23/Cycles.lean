import Init

/- Algebra for joint-cycle-cost, with no choice of a real-number implementation.
   Vectors are scalar-first Hamilton quaternions. -/
namespace Cycles
variable {R : Type} [Lean.Grind.CommRing R]

structure Q (R : Type) where
  a : R
  b : R
  c : R
  d : R

def mul (x y : Q R) : Q R :=
  ⟨x.a*y.a - x.b*y.b - x.c*y.c - x.d*y.d,
   x.a*y.b + x.b*y.a + x.c*y.d - x.d*y.c,
   x.a*y.c + x.c*y.a + x.d*y.b - x.b*y.d,
   x.a*y.d + x.d*y.a + x.b*y.c - x.c*y.b⟩
def im (x : Q R) : Q R := ⟨0,x.b,x.c,x.d⟩
def sub (x y : Q R) : Q R := ⟨x.a-y.a,x.b-y.b,x.c-y.c,x.d-y.d⟩
def dot (x y : Q R) : R := x.a*y.a + x.b*y.b + x.c*y.c + x.d*y.d
def sq (x : Q R) : R := dot x x
def vel (u v x : Q R) : Q R := sub (mul (im u) x) (mul x (im v))
def L (u v x y : Q R) : R := dot (vel u v x) y

theorem alternating (u v x : Q R) : L u v x x = 0 := by
  simp only [L, dot, vel, sub, mul, im]
  grind

theorem shiftEdge (u v p q g : Q R) :
    L u v q p = L u v (sub q g) (sub p g) + (L u v q g - L u v p g) := by
  simp only [L, dot, vel, sub, mul, im]
  grind

def walk (u v p : Q R) : List (Q R) → R
  | [] => 0
  | q :: tail => L u v q p + walk u v q tail

theorem shiftPath (u v p r g : Q R) (xs : List (Q R)) :
    walk u v p (xs ++ [r]) =
    walk u v (sub p g) ((xs ++ [r]).map (fun q => sub q g)) +
      (L u v r g - L u v p g) := by
  induction xs generalizing p with
  | nil =>
    simp only [List.nil_append, List.map_cons, List.map_nil, walk]
    have h := shiftEdge u v p r g
    grind
  | cons q xs ih =>
    simp only [List.cons_append, List.map_cons, walk]
    have h := shiftEdge u v p q g
    have k := ih q
    grind

theorem cancel (u v g : Q R) (xs : List (Q R)) :
    walk u v g (xs ++ [g]) =
    walk u v (sub g g) ((xs ++ [g]).map (fun q => sub q g)) := by
  have h := shiftPath u v g g g xs
  grind

-- Twice the negative quadratic coefficient at equal spins.
theorem second (u v g : Q R) :
    sq (vel u v g) = (sq (im u) + sq (im v)) * sq g +
      2 * dot (mul (mul (im u) g) (im v)) g := by
  simp only [sq, dot, vel, sub, mul, im]
  grind

#print axioms alternating
#print axioms shiftEdge
#print axioms shiftPath
#print axioms cancel
#print axioms second
end Cycles
