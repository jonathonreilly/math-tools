import Std

/- Algebra only. No axiom about the Wilson measure occurs here. -/
namespace Corner
variable {R : Type} [Lean.Grind.CommRing R]

structure H (R : Type) where
  a : R
  b : R
  c : R
  d : R

def mul (x y : H R) : H R :=
  ⟨x.a*y.a - x.b*y.b - x.c*y.c - x.d*y.d,
   x.a*y.b + x.b*y.a + x.c*y.d - x.d*y.c,
   x.a*y.c - x.b*y.d + x.c*y.a + x.d*y.b,
   x.a*y.d + x.b*y.c - x.c*y.b + x.d*y.a⟩

def unitQ : H R := ⟨1,0,0,0⟩
def rotI (u v : R) : H R := ⟨u,v,0,0⟩
def rotJ (u v : R) : H R := ⟨u,0,v,0⟩
def rotK (u v : R) : H R := ⟨u,0,0,v⟩

def box (f : H R → H R → R) (x y : H R) :=
  f x y - f x unitQ - f unitQ y + f unitQ unitQ

def odds (A B : H R → R) (β : R) (Q k x y : H R) :=
  A (mul k x) + B y + β * (mul (mul (mul k x) y) Q).a

def anti (A B : H R → R) (β : R) (Q k x y : H R) :=
  box (odds A B β Q k) x y - box (odds A B β Q k) y x

theorem cancel (A B : H R → R) (β : R) (Q k x y : H R) :
    anti A B β Q k x y =
    β * ((mul (mul (mul k x) y) Q).a - (mul (mul (mul k y) x) Q).a) := by
  simp only [anti, box, odds, mul, unitQ]
  grind

theorem recover (A B : H R → R) (β u v : R) (Q : H R) :
    anti A B β Q (rotK u v) (rotI u v) (rotJ u v) -
    anti A B β Q (rotK u (-v)) (rotI u v) (rotJ u v)
      = -(4 * β * v^3 * Q.a) := by
  rw [cancel, cancel]
  simp only [mul, rotK, rotI, rotJ]
  grind

#print axioms cancel
#print axioms recover
end Corner
