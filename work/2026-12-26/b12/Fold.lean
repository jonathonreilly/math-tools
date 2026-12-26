import Std

/- Scalar part of folded-purity. The fourth traces, exterior-square
estimates, Gaussian comparison and Wilson identifications are derived
in prose. No floating point evaluation. -/
namespace Fold

abbrev q := Rat

theorem square (a : q) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -a := by grind
    have hs := Rat.mul_nonneg h' h'
    grind

-- A and B are the squared block norms. d and k are squared distances.
theorem identity (z A B r s c f d k R : q)
    (ha : 4*A = 1+z) (hb : 4*B = 1-z)
    (hd : d = r+s-2*c) (hk : k = 2*(c-f))
    (hr : R = 2*A*A*r + 2*B*B*s + 8*A*B*c + 4*A*B*f) :
    8*(1-R) = 4*z*z + 2*(1+z)*(2-z)*(1-r) +
                      2*(1-z)*(2+z)*(1-s) + (1-z*z)*(3*d+k) := by
  grind

-- Lower bound after dropping the off-block and mismatch costs.
theorem lower (z delta L : q) (hz : 0 ≤ z) (hz' : z ≤ 1)
    (hd : 0 ≤ delta) (hl : 2*z*z+(1+z)*(2-z)*delta ≤ 4*L) :
    delta+z*z ≤ 2*L := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg hz (show 0 ≤ 1-z by grind)) hd
  grind

-- L=1-R, p=||E||_HS ||O||_HS, z=2 tr(EO), c=tr(E² O²).
-- k=tr(E³O+EO³), f=tr(EOEO). The three bounds on k,f,c use
-- positivity of both parity sectors in the hand proof.
theorem expansion (L R p z g k c f : q)
    (hl : L = 1-R) (he : g = (1+z)^2-(R+4*k+4*c+2*f))
    (hk : 2*k ≤ z) (hf : 4*f ≤ z*z) :
    L - 2*p*p + 2*(p*p + z*z/4 - 2*c) ≤ g := by grind

-- The mixed contribution is at least 2(p-z/2)².
theorem exterior (L p z c g : q)
    (hmix : L - 2*p*p + 2*(p*p + z*z/4 - 2*c) ≤ g)
    (hc : 2*c ≤ p*z) :
    L - 2*p*z + z*z/2 ≤ g := by grind

theorem bound (L p z g : q) (h : L - 2*p*z + z*z/2 ≤ g)
    (hp : 2*p*p ≤ L) : L ≤ 2*g+z*z := by
  have hs := square (p-z)
  grind

-- y is sqrt(2L), u is sqrt(2g). No computation of roots here.
theorem sharp (p z L g y u : q)
    (h : L - 2*p*z + z*z/2 ≤ g) (hz : 0 ≤ z)
    (hp : 2*p ≤ y) (hy : y*y = 2*L) (hu : u*u = 2*g) (hu0 : 0 ≤ u) :
    y ≤ u+z := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hp hz
  apply Classical.byContradiction
  intro hn
  have ha : 0 < y-z-u := by grind
  have hb : 0 < y-z+u := by grind
  have h2 := Rat.mul_pos ha hb
  grind

theorem budget (L g z : q) (h : L ≤ 2*g+z*z)
    (hb : 1600*(2*g+z*z) ≤ 1) : 1600*L ≤ 1 := by grind

theorem gaussian :
    (1 : q)+1+1/2+1/6+1/24+1/120+7/(6*720) < 68/25 ∧
    (68/25 : q)^3 * (7/6) + 1/2 < 24 ∧
    (1 : q)/6 / (22/7) = 7/132 ∧
    (1 : q)/100 < 4 * (7/132 : q)^2 := by decide +kernel

#print axioms identity
#print axioms lower
#print axioms expansion
#print axioms exterior
#print axioms bound
#print axioms sharp
#print axioms budget
#print axioms gaussian
end Fold
