import Init

/- Finite spectra in common integer units. Rectangular traces can have
   different denominators at successive stages if each denominator is
   the square of the preceding one. No assertion about Wilson inputs. -/
namespace Box
def sixth (xs : List Nat) : Nat := (xs.map (fun x => x^6)).sum
def tail (blocks : List (List Nat)) : Nat := (blocks.map sixth).sum

theorem weighted (xs : List Nat) (b : Nat) (h : xs.sum ≤ b) :
    sixth xs ≤ xs.sum * b^5 := by
  induction xs with
  | nil => exact Nat.zero_le _
  | cons x xs ih =>
    rw [List.sum_cons] at h
    have hx := Nat.le_trans (Nat.le_add_right x xs.sum) h
    have ht := Nat.le_trans (Nat.le_add_left xs.sum x) h
    change x^6 + sixth xs ≤ (x + xs.sum) * b^5
    rw [Nat.add_mul]
    apply Nat.add_le_add _ (ih ht)
    rw [show (6 : Nat) = 5+1 from rfl, Nat.pow_succ, Nat.mul_comm (x^5)]
    exact Nat.mul_le_mul_left x (Nat.pow_le_pow_left hx 5)

theorem perBlock (xs : List Nat) (b : Nat) (h : xs.sum ≤ b) :
    sixth xs ≤ b^6 := by
  apply Nat.le_trans (weighted xs b h)
  rw [show (6 : Nat) = 5+1 from rfl, Nat.pow_succ b 5, Nat.mul_comm (b^5)]
  exact Nat.mul_le_mul_right (b^5) h

def C : Nat := 6^6
def U : Nat := C + 8

theorem budget (bs : List (List Nat)) (x : Nat)
    (h : ∀ ys ∈ bs, 6 * ys.sum ≤ x) :
    C * tail bs ≤ bs.length * x^6 := by
  induction bs with
  | nil => exact Nat.zero_le _
  | cons ys bs ih =>
    have hy := h ys (List.Mem.head bs)
    have hb := ih (fun zs hz => h zs (List.Mem.tail ys hz))
    change C * (sixth ys + tail bs) ≤ (bs.length + 1) * x^6
    rw [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.add_comm (bs.length * x^6)]
    apply Nat.add_le_add _ hb
    apply Nat.le_trans (Nat.mul_le_mul_left C (perBlock ys ys.sum (Nat.le_refl _)))
    unfold C
    rw [← Nat.mul_pow]
    exact Nat.pow_le_pow_left hy 6

theorem oneStep (bs : List (List Nat)) (x z : Nat)
    (hn : bs.length ≤ 8) (h : ∀ ys ∈ bs, 6 * ys.sum ≤ x)
    (hz : (x^6)^2 ≤ z) :
    (x^6 + tail bs)^2 * C^2 ≤ z * U^2 := by
  have h1 := Nat.le_trans (budget bs x h) (Nat.mul_le_mul_right (x^6) hn)
  have h2 : (x^6 + tail bs) * C ≤ x^6 * U := by
    unfold U
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_comm (tail bs), Nat.mul_comm (x^6) 8]
    exact Nat.add_le_add_left h1 _
  rw [← Nat.mul_pow]
  apply Nat.le_trans (Nat.pow_le_pow_left h2 2)
  rw [Nat.mul_pow]
  exact Nat.mul_le_mul_right (U^2) hz

theorem extendStep {a b c n k : Nat}
    (h : a^n * C^k ≤ b * U^k) (g : b^2 * C^2 ≤ c * U^2) :
    a^(n*2) * C^(k*2+2) ≤ c * U^(k*2+2) := by
  rw [Nat.pow_add, Nat.pow_add, Nat.pow_mul, Nat.pow_mul, Nat.pow_mul,
      ← Nat.mul_assoc, ← Nat.mul_pow]
  apply Nat.le_trans (Nat.mul_le_mul_right (C^2) (Nat.pow_le_pow_left h 2))
  rw [Nat.mul_pow, Nat.mul_right_comm (b^2), Nat.mul_comm ((U^k)^2),
      ← Nat.mul_assoc]
  exact Nat.mul_le_mul_right _ g

theorem fourSteps (a b c d e : Nat)
    (h1 : a^2 * C^2 ≤ b * U^2) (h2 : b^2 * C^2 ≤ c * U^2)
    (h3 : c^2 * C^2 ≤ d * U^2) (h4 : d^2 * C^2 ≤ e * U^2) :
    100 * a^16 ≤ 101 * e := by
  have h : a^16 * C^30 ≤ e * U^30 :=
    extendStep (extendStep (extendStep h1 h2) h3) h4
  have r : 100 * U^30 ≤ 101 * C^30 := by decide +kernel
  apply Nat.le_of_mul_le_mul_right (c := C^30) _ (by decide +kernel)
  rw [Nat.mul_assoc, Nat.mul_assoc]
  apply Nat.le_trans (Nat.mul_le_mul_left 100 h)
  rw [Nat.mul_left_comm 100, Nat.mul_left_comm 101]
  exact Nat.mul_le_mul_left e r

#print axioms budget
#print axioms oneStep
#print axioms fourSteps
end Box
