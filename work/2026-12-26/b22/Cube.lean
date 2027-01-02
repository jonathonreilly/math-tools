-- Lean 4 core only. Components are integer numerators in the order 1,i,j,k.
import Init
namespace CenterCube
structure Q where
  a : Int
  b : Int
  c : Int
  d : Int

def mul (x y : Q) : Q :=
  ⟨x.a*y.a-x.b*y.b-x.c*y.c-x.d*y.d,
   x.a*y.b+x.b*y.a+x.c*y.d-x.d*y.c,
   x.a*y.c-x.b*y.d+x.c*y.a+x.d*y.b,
   x.a*y.d+x.b*y.c-x.c*y.b+x.d*y.a⟩
def conj (x : Q) : Q := ⟨x.a,-x.b,-x.c,-x.d⟩
def normSq (x : Q) : Int := (mul x (conj x)).a
def face (x y z w : Q) := (mul (mul (mul x y) (conj z)) (conj w)).a
def A : Q := ⟨5,12,0,0⟩
def B : Q := ⟨5,0,12,0⟩
def E : Q := ⟨13,0,0,0⟩
theorem norms : normSq A = 169 ∧ normSq B = 169 ∧ normSq E = 169 := by decide +kernel

-- x00,x10 are the bottom x edges ordered by y. x01,x11 lie above them.
-- The analogous indices for y are x,z and those for z are x,y.
def neg (a b c d : Q) : Bool := decide (face a b c d < 0)
theorem faces :
    face A B A B = -12911 ∧ face E E E E = 28561 ∧
    face A E E E = 10985 ∧ face B E E E = 10985 := by decide +kernel

def flip (x y z w : Bool) := x ^^ y ^^ z ^^ w
local instance : Std.Commutative (fun a b : Bool => a ^^ b) := ⟨Bool.xor_comm⟩
theorem obstruction (x00 x10 x01 x11 y00 y10 y01 y11 z00 z10 z01 z11 : Bool) :
    ((neg A B A B ^^ flip x00 y10 x10 y00) ^^
     (neg E E E E ^^ flip x01 y11 x11 y01) ^^
     (neg A E E E ^^ flip x00 z10 x01 z00) ^^
     (neg A E E E ^^ flip x10 z11 x11 z01) ^^
     (neg B E E E ^^ flip y00 z01 y01 z00) ^^
     (neg B E E E ^^ flip y10 z11 y11 z10)) = true := by
  have h₁ : neg A B A B = true := by decide +kernel
  have h₂ : neg E E E E = false := by decide +kernel
  have h₃ : neg A E E E = false := by decide +kernel
  have h₄ : neg B E E E = false := by decide +kernel
  rw [h₁,h₂,h₃,h₄]
  unfold flip
  have regroup :
      (true ^^ (x00 ^^ x00) ^^ (x10 ^^ x10) ^^ (x01 ^^ x01) ^^ (x11 ^^ x11) ^^
       (y00 ^^ y00) ^^ (y10 ^^ y10) ^^ (y01 ^^ y01) ^^ (y11 ^^ y11) ^^
       (z00 ^^ z00) ^^ (z10 ^^ z10) ^^ (z01 ^^ z01) ^^ (z11 ^^ z11) ^^
       false ^^ false ^^ false ^^ false ^^ false) = true := by simp
  exact Eq.trans (by ac_rfl) regroup
#print axioms norms
#print axioms faces
#print axioms obstruction
end CenterCube
