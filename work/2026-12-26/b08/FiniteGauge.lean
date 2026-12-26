import Init

/- Independent integer check given the character numerators.
   The class reduction and the Python coefficient arrays are not imported. -/
namespace FiniteGauge

-- Z(D), Z(2D) from the powers of a plaquette operator on class functions.
def q (n : Nat) : Nat := 353^n + 255^n + 3*225^n
def c (n : Nat) : Nat := 289^n + 2*255^n + 225^n
def e (n : Nat) : Nat := 353^n + 4*255^n + 3*225^n

theorem quaternions : 1500 * (q 54)^2 < 1501 * q 108 := by decide +kernel
theorem cyclic : 1501 * c 108 < 1500 * (c 54)^2 := by decide +kernel
theorem elementary : 1500 * (e 54)^2 < 1501 * e 108 := by decide +kernel

-- A one-sided coefficient comparison with nonnegative weights. The
-- reverse comparison follows by exchanging the two numerator terms.
def tot (f : Nat → Nat) : List Nat → Nat
 | [] => 0
 | i :: is => f i + tot f is

theorem coefficient (p n d w : Nat → Nat) (r : Nat)
    (h : ∀ i, p i ≤ n i + r * d i) (indices : List Nat) :
    tot (fun i => p i * w i) indices ≤ tot (fun i => n i * w i) indices +
      r * tot (fun i => d i * w i) indices := by
  induction indices with
  | nil => simp [tot]
  | cons a tail ih =>
    have ha := Nat.mul_le_mul_right (w a) (h a)
    simp only [tot]
    rw [Nat.add_mul, Nat.mul_assoc] at ha
    rw [Nat.mul_add, ← Nat.add_assoc, Nat.add_right_comm (n a * w a),
        Nat.add_assoc (n a * w a + r * (d a * w a))]
    exact Nat.add_le_add ha ih

theorem price : 3002 * (6585845 : Nat) < 10^12 ∧
  3002 * (1648335 : Nat) < 10^12 ∧ 10^12 < 3002 * (2331819174 : Nat) := by decide +kernel

#print axioms quaternions
#print axioms cyclic
#print axioms elementary
#print axioms coefficient
#print axioms price
end FiniteGauge
