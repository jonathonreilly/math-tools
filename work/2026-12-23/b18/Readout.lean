import Std

/- Finite algebra for the binary readout. Probabilistic steps (conditional
   independence, variances, infinite series) are separate hand proofs. -/
namespace Readout

theorem innovation (p u v a b : Rat) :
    (1-p)*u*a+p*v*b - ((1-p)*u+p*v)*((1-p)*a+p*b)
    = p*(1-p)*(v-u)*(b-a) := by grind

/- After dividing the squared innovation by p(1-p) and the squared
   difference of the two means, the remaining term g satisfies
   m g = p(1-p)(v-u)^2.  Here u c = (v-u)^2. -/
theorem replace (p u v m g c : Rat) (hp : 0 ≤ p) (hv : 0 ≤ v) (hm : 0 < m)
    (hc : 0 ≤ c) (mix : m = (1-p)*u+p*v)
    (mass : u*c = (v-u)*(v-u)) (gain : m*g = p*(1-p)*((v-u)*(v-u))) :
    g ≤ p*c := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg hp hp) (Rat.mul_nonneg hv hc)
  apply Rat.le_of_mul_le_mul_left _ hm
  rw [gain, ← mass, mix]
  grind

theorem halfShift (j : Nat) :
    3*(j*(j+2)) ≤ (2*j+1)*(2*j+1) := by
  cases j with
  | zero => decide
  | succ k => grind

theorem secondShift (j : Nat) :
    j*(2*j+5) ≤ (2*j+1)*(j+2) := by grind

theorem lastShift (j : Nat) :
    4*(j*(j+2)) ≤ (2*j+1)*(2*j+3) := by grind

/- h and s stand for E[1/(L+3)] and E[1/(L+3)^2]. -/
theorem spread (u h s : Rat) (hu : 18 ≤ u)
    (hs : u*u*s ≤ 1) (hh : 3*u*u*h ≥ 3*u-2) :
    u*u*u * (9*(s-h*h)) ≤ 12 := by
  have hpos : 0 < u := by grind
  have hz : 0 ≤ u := by grind
  have ss := Rat.mul_le_mul_of_nonneg_left hs (Rat.mul_nonneg hz hz)
  have hj : 0 ≤ 3*u-2 := by grind
  have hi : 0 ≤ 3*u*u*h := by grind
  have e1 := Rat.mul_le_mul_of_nonneg_left hh hj
  have e2 := Rat.mul_le_mul_of_nonneg_right hh hi
  apply Rat.le_of_mul_le_mul_left _ hpos
  grind

/- a = mean multiplier. c = variance divided by a^2. -/
theorem channel (b a c : Rat) (hb : 9 ≤ b) (ha : 5 ≤ 6*a) (hc : 0 ≤ c)
    (var : (2*b)*(2*b)*(2*b)*(a*a*c) ≤ 12) :
    25*(b*b*b)*c ≤ 54 := by
  have hn : 0 ≤ b := by grind
  have hp : 0 ≤ 6*a := by grind
  have h0 := Rat.mul_le_mul_of_nonneg_right ha hp
  have h1 : 25 ≤ 36*(a*a) := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1
    (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hn hn) hn) hc)
  grind

theorem covariance (b mu a y s m1 m0 : Rat) (a0 : b*a = b-y)
    (mean0 : m0 = mu-y) (mean1 : b*a*m1 = b*mu - (b+mu)*y+s) :
    b*a*(m1-m0) = s-y*y := by
  rw [mean0]
  have he : b*a*(m1-(mu-y)) = b*a*m1 - (b*a)*(mu-y) := by grind
  rw [he, mean1, a0]
  grind

theorem seamSigns (x y t : Rat) (ht : t*(y-x) = 2) :
    1-t*(x-x) = 1 ∧ 1-t*(y-x) = -1 := by grind

theorem seamMoment (s m t : Rat) :
    1 - 2*t*(m-m) + t*t*(s-2*m*m+m*m) = 1+t*t*(s-m*m) := by grind

end Readout
#print axioms Readout.innovation
#print axioms Readout.replace
#print axioms Readout.halfShift
#print axioms Readout.secondShift
#print axioms Readout.lastShift
#print axioms Readout.spread
#print axioms Readout.channel
#print axioms Readout.covariance
#print axioms Readout.seamSigns
#print axioms Readout.seamMoment
