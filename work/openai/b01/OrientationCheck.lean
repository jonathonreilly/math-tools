import Init

namespace OrientationCheck

structure Q (R : Type) where
  s : R
  x : R
  y : R
  z : R

section Algebra
variable {R : Type} [Lean.Grind.CommRing R]

def mul (a b : Q R) : Q R :=
  ⟨a.s*b.s - a.x*b.x - a.y*b.y - a.z*b.z,
   a.s*b.x + b.s*a.x + a.y*b.z - a.z*b.y,
   a.s*b.y + b.s*a.y + a.z*b.x - a.x*b.z,
   a.s*b.z + b.s*a.z + a.x*b.y - a.y*b.x⟩

def distSq (a b : Q R) : R :=
  (a.s-b.s)^2 + (a.x-b.x)^2 + (a.y-b.y)^2 + (a.z-b.z)^2

theorem reversal (a b c : Q R) :
    (mul (mul a b) c).s - (mul (mul c b) a).s =
      -(2 * ((a.y*b.z-a.z*b.y)*c.x + (a.z*b.x-a.x*b.z)*c.y +
              (a.x*b.y-a.y*b.x)*c.z)) := by
  simp only [mul]
  grind

theorem commutator (a b : Q R) :
    distSq (mul a b) (mul b a) =
      4 * ((a.y*b.z-a.z*b.y)^2 + (a.z*b.x-a.x*b.z)^2 +
           (a.x*b.y-a.y*b.x)^2) := by
  simp only [mul, distSq]
  grind
end Algebra

theorem spacing (n : Nat) (hn : 12 ≤ n) :
    n ≤ 4 * (n / 3) ∧ 3 * (n / 3) ≤ n := by omega

theorem legs (d n z : Nat) (hd : 12 ≤ d) (hn : d ≤ n) (hz : z < n / 2) :
    0 < d / 5 ∧ z + 2 * (d / 5) ≤ n - 1 := by omega

theorem majority (k bad near losses : Nat) (hb : 4*bad < k)
    (hn : 4*near < k) (hl : losses ≤ bad+near) :
    2*losses < k := by omega

#print axioms reversal
#print axioms commutator
#print axioms spacing
#print axioms legs
#print axioms majority

end OrientationCheck
