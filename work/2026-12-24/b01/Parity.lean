import Std
/- Conditional on the Fourier reduction written in the card.
   No dependence on the formal library of the articles. -/
namespace Fold
-- Translation by j between symmetric arrays makes 2j a period.
-- The arrays here are extended periodically to the integers.
theorem even_shift_period (F G : Int → Int) (j : Int)
    (fs : ∀ k, F (-k) = F k) (gs : ∀ k, G (-k) = G k)
    (shift : ∀ k, F k = G (k - j)) (k : Int) :
    G (k + 2*j) = G k := by
  calc
    G (k + 2*j) = G (-(k + 2*j)) := (gs _).symm
    _ = G (-(k+j) - j) := by congr 1; omega
    _ = F (-(k+j)) := (shift _).symm
    _ = F (k+j) := fs _
    _ = G (k+j-j) := shift _
    _ = G k := by rw [Int.add_sub_cancel]

-- For n > 2 the constant offset cannot absorb a negative sign.
theorem sign (n c e : Int) (large : n > 2)
    (unit : e = 1 ∨ e = -1) (mass : n*c = 1-e) : e = 1 ∧ c = 0 := by
  have aux : c = 0 := by
    rcases Int.lt_trichotomy c 0 with h|h|h
    · have low := Int.mul_le_mul_of_nonneg_left (show c ≤ -1 by omega) (show 0 ≤ n by omega)
      rw [Int.mul_neg_one] at low
      omega
    · exact h
    · have high := Int.mul_le_mul_of_nonneg_left (show 1 ≤ c by omega) (show 0 ≤ n by omega)
      rw [Int.mul_one] at high
      omega
  rw [aux, Int.mul_zero] at mass
  omega

-- The only nonzero possible translation would swap zero and a paired endpoint.
theorem shift_zero (n j : Int) (f g : Int → Int)
    (positive : 0 < n) (lo : 0 ≤ j) (hi : j < n)
    (twice : (2*j) % n = 0) (shift : f j = g 0)
    (endpt : 2*j = n → ∃ a, f j = 2*a)
    (central : ∃ a, g 0 = 2*a+1) : j = 0 := by
  by_cases h : 2*j < n
  · rw [Int.emod_eq_of_lt (by omega) h] at twice
    omega
  · have hh : (2*j - n) % n = 0 := by rw [Int.sub_emod_right]; exact twice
    rw [Int.emod_eq_of_lt (by omega) (by omega)] at hh
    obtain ⟨a,ha⟩ := endpt (by omega)
    obtain ⟨b,hb⟩ := central
    omega

-- At order two normalized symmetric integral polynomials have values 1 mod 4.
theorem small (a b : Int) (sample : 1-4*a = 1-4*b ∨ 1-4*a = -(1-4*b)) :
    a = b := by omega
#print axioms even_shift_period
#print axioms sign
#print axioms shift_zero
#print axioms small
end Fold
