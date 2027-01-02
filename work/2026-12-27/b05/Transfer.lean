import Std

-- Doubling the log defect in the decoupled model, and allowing 320/u
-- for positive transverse weights. Here u is the square of the small side.
theorem pressure_bounds (u : Nat) (hu : 256 ≤ u) :
    159 * (u + 1) ≤ 160 * u ∧ 400 * u + 1 ≤ u^4 ∧ 4 * 320 ≤ 5 * u := by
  have ha := Nat.mul_le_mul_right u hu
  have hb := Nat.mul_le_mul_right (u*u) hu
  have hc := Nat.mul_le_mul_right (u*(u*u)) hu
  have h : u^4 = u*(u*(u*u)) := by grind
  omega

theorem pressure_margin :
    (14 : Rat) < 159/10 - 1/100 - 5/4 := by decide +kernel

-- Recurrence for the tangent error of a power at one. The coefficient
-- m^2 is slightly looser than m*(m-1).
def err (q : Rat) (m : Nat) : Rat := q^m - 1 - (m : Rat)*(q-1)
theorem err_next (q : Rat) (m : Nat) :
    err q (m+1) = q*err q m + (m : Rat)*(q-1)^2 := by
  unfold err
  rw [Rat.pow_succ]
  grind

theorem overlap_tail (q H : Rat) (hq : 0 ≤ q) (h : q ≤ H) (hH : 1 ≤ H)
    (m : Nat) :
    0 ≤ err q m ∧ 2*err q m ≤ (m : Rat)^2 * H^m * (q-1)^2 := by
  induction m with
  | zero => simp [err] <;> grind
  | succ n ih =>
    have hn : (0 : Rat) ≤ (n : Rat) := by grind
    have h2 : (0 : Rat) ≤ (q-1)^2 := by
      rcases Rat.nonneg_total (q-1) with hpos | hneg
      · exact Rat.pow_nonneg hpos
      · have hsq := Rat.mul_nonneg hneg hneg
        grind
    have hpow : (1 : Rat) ≤ H^(n+1) := by
      clear ih hn
      induction n with
      | zero => simpa using hH
      | succ k hk =>
        rw [Rat.pow_succ]
        exact Rat.le_trans hk (by simpa using Rat.mul_le_mul_of_nonneg_left hH (Rat.le_trans (by decide : (0 : Rat) ≤ 1) hk))
    have hstep := Rat.mul_le_mul_of_nonneg_left ih.2 hq
    have hh := Rat.mul_le_mul_of_nonneg_right h
      (Rat.mul_nonneg (Rat.mul_nonneg (Rat.pow_nonneg (n := 2) hn) (Rat.pow_nonneg (n := n) (Rat.le_trans hq h))) h2)
    have hl := Rat.mul_le_mul_of_nonneg_left hpow (Rat.mul_nonneg hn h2)
    have hr := Rat.mul_le_mul_of_nonneg_right hpow h2
    have hnn := Rat.add_nonneg (Rat.mul_nonneg hq ih.1) (Rat.mul_nonneg hn h2)
    rw [err_next]
    constructor
    · exact hnn
    · rw [Rat.pow_succ H] at hl hr ⊢
      grind

#print axioms pressure_bounds
#print axioms pressure_margin
#print axioms overlap_tail

-- Singlet contractions for two equal spin labels. Each normalized
-- pairing has d^2 nonzero entries, with d common to both pairings.
theorem singlet_bound (d : Nat) (hd : 2 ≤ d) :
    4 * d^2 ≤ d^2 * d^2 := by
  have h := Nat.mul_le_mul hd hd
  rw [Nat.pow_two]
  exact Nat.mul_le_mul_right (d*d) h

-- If the crossed projection loses at most 1/1800 of the trace
-- per axis in the antisymmetric channel, then the total log bound
-- follows from the four edge girth and the logarithmic majorant.
theorem crossed_budget :
    (15 : Rat) * ((1/1800) / (1 - (5/8)^4 - 1/1800)) ≤ 1/100 := by
  decide +kernel
#print axioms singlet_bound
#print axioms crossed_budget
