import Std

/- Rational checks for the two-cell expansion and the conditional
   trace test. The operator estimates and Wilson laws are hand proofs. -/
namespace Transfer

-- Count strings of n stay/switch decisions with exactly k switches.
-- Two choices of initial cell close a walk when k is even.
def ways : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | n+1, 0 => ways n 0
  | n+1, k+1 => ways n (k+1) + ways n k

theorem counts :
    ways 8 0 = 1 ∧ ways 8 2 = 28 ∧ ways 8 4 = 70 ∧
    ways 8 6 = 28 ∧ ways 8 8 = 1 := by decide +kernel

def factor (a b : Rat) :=
  2 * (28*a^6 + 70*a^4*b^2 + 28*a^2*b^4 + b^6)

theorem even_expansion (a b : Rat) :
    (a+b)^8 + (a-b)^8 = 2*a^8 + b^2 * factor a b := by
  unfold factor
  grind

theorem calibration (tails s : Rat) (ht : tails ≤ 1/5000) (hs : s ≤ 1/128) :
    tails + s * factor (1/4) (1/16) ≤ 1/3000 := by
  have h1 : 0 ≤ factor (1/4) (1/16) := by decide +kernel
  have h2 : (1:Rat)/5000 + 1/128 * factor (1/4) (1/16) ≤ 1/3000 := by decide +kernel
  have h3 := Rat.mul_nonneg (show 0 ≤ 1/128-s by grind) h1
  grind

theorem double_four (a b c d : Rat)
    (ha : a ≤ 2/3000) (hb : b ≤ 2/3000)
    (hc : c ≤ 2/3000) (hd : d ≤ 2/3000) :
    8*a+4*b+2*c+d ≤ 1/100 := by grind

-- v = full residual norm, u = conditional residual norm after dividing
-- by the Haar event probability, e = the relative density error.
theorem unpin (v u e : Rat) (hv : 0 ≤ v)
    (he : e ≤ 1/1000) (hu : u ≤ 7/20) (hs : v-u ≤ e*(1+v)) :
    v ≤ 9/25 := by
  have h := Rat.mul_nonneg (show 0 ≤ 1/1000-e by grind) (show 0 ≤ 1+v by grind)
  grind

theorem pow_mono (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (n : Nat) :
    x^n ≤ y^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hy : 0 ≤ y := by grind
    have hn : 0 ≤ y^n := Rat.pow_nonneg hy
    have h1 := Rat.mul_nonneg (show 0 ≤ y^n-x^n by grind) hx
    have h2 := Rat.mul_nonneg hn (show 0 ≤ y-x by grind)
    rw [Rat.pow_succ, Rat.pow_succ]
    grind

theorem unpin_cost (v u e : Rat) (hv : 0 ≤ v) (he : e ≤ 1/1000)
    (hu : u ≤ 7/20) (hs : v-u ≤ e*(1+v)) :
    v^8 ≤ 1/3000 := by
  have h := pow_mono _ _ hv (unpin v u e hv he hu hs) 8
  have b : ((9:Rat)/25)^8 ≤ 1/3000 := by decide +kernel
  exact Rat.le_trans h b

-- One simultaneous calibration. The two block tests apply to the
-- restricted residual AFTER dividing by its Haar event probability.
theorem simultaneous (tails s u v e : Rat) (hv : 0 ≤ v)
    (he : e ≤ 1/2000) (hs : v-u ≤ e*(1+v))
    (ht : tails ≤ 1/5000) (hm : s ≤ 1/128)
    (hb : u^8 ≤ tails + s * factor (1/4) (1/16)) :
    v^8 ≤ 1/3000 := by
  have hp : 0 ≤ factor (1/4) (1/16) := by decide +kernel
  have bound : (1:Rat)/5000 + 1/128 * factor (1/4) (1/16) < ((11:Rat)/30)^8 :=
    by decide +kernel
  have hpos := Rat.mul_nonneg (show 0 ≤ 1/128-s by grind) hp
  have hu : u ≤ 11/30 := by
    by_cases hh : 11/30 ≤ u
    · have hm8 := pow_mono _ _ (show (0:Rat) ≤ 11/30 by decide +kernel) hh 8
      grind
    · grind
  have hx := Rat.mul_nonneg (show 0 ≤ 1/2000-e by grind) (show 0 ≤ 1+v by grind)
  have hv' : v ≤ 147/400 := by grind
  have why : ((147:Rat)/400)^8 ≤ 1/3000 := by decide +kernel
  exact Rat.le_trans (pow_mono _ _ hv hv' 8) why

#print axioms simultaneous
#print axioms counts
#print axioms even_expansion
#print axioms calibration
#print axioms double_four
#print axioms unpin_cost
end Transfer
