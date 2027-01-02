import Std

/- Finite steps of the score estimate and the three-rectangle zero.
   No analytic continuation or probabilistic hypotheses are introduced as axioms. -/
namespace Joined
open Lean.Grind
variable {R : Type} [CommRing R]

theorem energyBalance (b a u v slack : R) (h : b*(u-v) = a*v+slack) :
    (a+b)*v+slack = b*u := by grind

theorem blockGain (a r : Nat) :
    1 + r * a ≤ (1+a)^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.pow_succ]
    have e := Nat.mul_le_mul_right (1+a) ih
    have eq : (1+r*a)*(1+a) = 1+(r+1)*a+r*a*a := by grind
    rw [eq] at e
    exact Nat.le_trans (Nat.le_add_right _ _) e

theorem harmonicTail (k : Nat) :
    (k+1)^2 * k^2 ≤ (k*(k+2))^2 := by
  rw [Nat.mul_pow]
  rw [Nat.mul_comm ((k+1)^2)]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) _)

theorem cancelMiddle {G : Type} [Mul G] [One G] (l m u r : G)
    (assoc : ∀ x y z : G, x*y*z = x*(y*z))
    (cancel : u * m = 1) (unit : ∀ x : G, 1*x = x) :
    (l*u)*(m*r) = l*r := by
  rw [assoc l u, ← assoc u m, cancel, unit]

def axes (f : R → R → R → R → R) :=
  f 1 0 0 0 + f (-1) 0 0 0 + f 0 1 0 0 + f 0 (-1) 0 0
  + f 0 0 1 0 + f 0 0 (-1) 0 + f 0 0 0 1 + f 0 0 0 (-1)

theorem pairMoment (a b c d : R) :
    axes (fun w x y z => (w + (a*w - b*x - c*y - d*z))^2) =
    2 * (1 + 2*a + (a^2 + b^2 + c^2 + d^2)) := by
  simp [axes]
  grind

def mulC (z w : Int × Int) : Int × Int :=
  (z.1*w.1 - z.2*w.2, z.1*w.2 + z.2*w.1)

theorem direction : mulC (1,2) (1,2) = (-3,4) := by decide

#print axioms energyBalance
#print axioms blockGain
#print axioms harmonicTail
#print axioms cancelMiddle
#print axioms pairMoment
#print axioms direction
end Joined
