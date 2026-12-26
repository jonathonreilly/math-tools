import Init
namespace Charge

-- Children (reference mass, conditional amplitude), with denominators cleared.
def mass (l : List (Int × Int)) := (l.map fun p => p.1).sum
def linear (l : List (Int × Int)) := (l.map fun p => p.1*p.2).sum
def energy (l : List (Int × Int)) := (l.map fun p => p.1*p.2^2).sum
def loss (l : List (Int × Int)) (a : Int) := (l.map fun p => p.1*(p.2-a)^2).sum

theorem expand (l : List (Int × Int)) (a : Int) :
    loss l a = energy l - 2*a*linear l + a^2 * mass l := by
  induction l with
  | nil => simp [mass, energy, linear, loss]
  | cons p t ih =>
    simp only [mass, energy, linear, loss, List.map_cons, List.sum_cons] at ih ⊢
    grind

-- c/d bounds the conditional variance of the child-to-parent multiplier.
-- z is terminal squared mass below this node, not its reference probability.
theorem step (l : List (Int × Int)) (a c d z : Int)
    (mean : linear l = a * mass l) (hc : 0 ≤ c) (hd : 0 < d)
    (variance : d*loss l a ≤ c*(a^2*mass l)) (terminal : energy l ≤ z) :
    energy l - a^2 * mass l = loss l a ∧
      (c+d) * (energy l - a^2 * mass l) ≤ c*z := by
  have e := expand l a
  rw [mean] at e
  have eq : energy l - a^2 * mass l = loss l a := by grind
  have t := Int.mul_le_mul_of_nonneg_left terminal hc
  rw [← eq] at variance
  exact ⟨eq, by grind⟩

-- Each level supplies parent and child energies and its cleared charge.
inductive Chain : Int → Int → Int → Int → Prop where
  | nil (d x : Int) : Chain d x x 0
  | next {d x y z p q : Int} (cost : d*(y-x) ≤ p) (tail : Chain d y z q) :
      Chain d x z (p+q)

theorem telescope {d x z q : Int} (h : Chain d x z q) : d * (z-x) ≤ q := by
  induction h with
  | nil => simp
  | next cost _ ih => grind

-- h=4 gives 15/(13*2^14), h=5 gives 19/(17*2^18).
theorem scales :
    3001*4*15 ≤ 13*2^14 ∧ 3001*64*19 ≤ 17*2^18 ∧
    1024*1501 < 1025*1500 ∧
    2*(4^2+2*1^2) = (4+2*1)^2 := by decide

#print axioms step
#print axioms telescope
#print axioms scales
end Charge
