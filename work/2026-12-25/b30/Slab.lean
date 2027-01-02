import Std
namespace Slab

-- Normalized Hilbert-Schmidt square is one. The scalar entries are rational.
def fourth (a j x y z : Rat) : Rat :=
  a^4 + 4*a^2*j + 2*j^2 + 4*a*x + 4*y + z

theorem upper_identity (a j s : Rat) (h : a^2 + 2*j + s^2 = 1) :
    fourth a j (j*s) (j*s^2) (s^4) = 1 - 2*(a*s-j)^2 := by
  unfold fourth
  calc
    _ = (a^2 + 2*j + s^2)^2 - 2*(a*s-j)^2 := by grind
    _ = _ := by rw [h]; grind

theorem upper (a j s x y z : Rat) (ha : 0 ≤ a)
    (h : a^2 + 2*j + s^2 = 1)
    (hx : x ≤ j*s) (hy : y ≤ j*s^2) (hz : z ≤ s^4) :
    fourth a j x y z ≤ 1 - 2*(a*s-j)^2 := by
  rw [← upper_identity a j s h]
  have hax : a*x ≤ a*(j*s) := Rat.mul_le_mul_of_nonneg_left hx ha
  unfold fourth
  grind

theorem lower (a j b u R : Rat) (ha : 0 < a) (hu : b ≤ a*u)
    (he : b = a^2 + j) (hj : 0 ≤ j) (hr : u^4 ≤ R) : b^4 ≤ a^4*R := by
  have ha0 := Rat.le_of_lt ha
  have haa : 0 ≤ a^2 := Rat.pow_nonneg ha0
  have hb : 0 ≤ b := by grind
  have hau := Rat.le_trans hb hu
  have step : b^4 ≤ (a*u)^4 := by
    have p1 : b*b ≤ a*u*b := Rat.mul_le_mul_of_nonneg_right hu hb
    have p2 : a*u*b ≤ a*u*(a*u) := Rat.mul_le_mul_of_nonneg_left hu hau
    have p3 : b*b ≤ (a*u)*(a*u) := by grind
    have p4 := Rat.mul_le_mul_of_nonneg_right p3 (Rat.mul_nonneg hb hb)
    have p5 := Rat.mul_le_mul_of_nonneg_left p3 (Rat.mul_nonneg hau hau)
    grind
  have p6 := Rat.mul_le_mul_of_nonneg_left hr (show 0 ≤ a^4 from Rat.pow_nonneg ha0)
  grind
theorem pass (a b R : Rat) (ha : 0 < a) (h : b^4 ≤ a^4*R)
    (test : 1500*a^4 ≤ 1501*b^4) : 1500 ≤ 1501*R := by
  have ha4 : 0 < a^4 := Rat.pow_pos ha
  by_cases contra : 1501*R < 1500
  · have h1 := Rat.mul_lt_mul_of_pos_left contra ha4
    grind
  · grind

theorem reject (a j s R w : Rat) (hw : 0 ≤ w)
    (hi : R ≤ 1 - 2*(a*s-j)^2) (test : 1 < 200*w*(a*s-j)^2) :
    1 < 100*w*(1 - R) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hi hw
  grind

theorem four (x y z t : Rat) (a : 1500*x ≤ 1) (b : 1500*y ≤ 1)
    (c : 1500*z ≤ 1) (d : 1500*t ≤ 1) :
    100*(8*x + 4*y + 2*z + t) ≤ 1 := by grind

end Slab
#print axioms Slab.upper
#print axioms Slab.lower
#print axioms Slab.pass
#print axioms Slab.reject
#print axioms Slab.four
