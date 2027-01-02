import Init
namespace Probe

structure Atom where
  p : Int
  x : Int
  hp : 0 ≤ p
  hx : 0 ≤ x

def moment (a : Atom) := a.p*a.x
def cubic (a : Atom) := a.p*a.x^3

-- Cubic Jensen for a finite spectral measure, with a common scale cleared.
theorem tangent (a : Atom) (r : Int) (hr : 0 ≤ r) :
    3*r^2 * moment a ≤ cubic a + 2*r^3 * a.p := by
  have hx := a.hx
  have nonneg := Int.mul_nonneg a.hp
    (Int.mul_nonneg (Int.sq_nonneg (a.x-r)) (show 0 ≤ a.x+2*r by omega))
  have h : a.p*((a.x-r)^2*(a.x+2*r)) =
      cubic a + 2*r^3*a.p - 3*r^2 * moment a := by
    unfold moment cubic
    grind
  omega

theorem totalTangent (l : List Atom) (r : Int) (hr : 0 ≤ r) :
    3*r^2 * (l.map moment).sum ≤ (l.map cubic).sum + 2*r^3 * (l.map Atom.p).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h := tangent a r hr
    simp only [List.map_cons, List.sum_cons, Int.mul_add]
    omega

theorem cubicMean (l : List Atom) (r : Int) (hr : 0 ≤ r)
    (h : (l.map moment).sum = r * (l.map Atom.p).sum) :
    r^3 * (l.map Atom.p).sum ≤ (l.map cubic).sum := by
  have b := totalTangent l r hr
  rw [h] at b
  have e : 3*r^2 * (r * (l.map Atom.p).sum) = 3*(r^3 * (l.map Atom.p).sum) := by grind
  have e' : 2*r^3 * (l.map Atom.p).sum = 2*(r^3 * (l.map Atom.p).sum) := by grind
  omega

theorem zeroMode (p q : Nat) (h : 3072*(3*p^3) ≤ q^3) : 9216*p^3 ≤ q^3 := by omega

#print axioms cubicMean
#print axioms zeroMode
end Probe
