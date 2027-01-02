import Init

open Std Lean Grind
namespace OppositePin

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

open OrderedRing

private theorem square_mono {x y : R} (hx : 0 ≤ x) (hxy : x ≤ y) :
    x^2 ≤ y^2 := by
  have hy : 0 ≤ y := by grind
  have h₁ := mul_le_mul_of_nonneg_left hxy hx
  have h₂ := mul_le_mul_of_nonneg_right hxy hy
  grind

-- d = K(z,z), b = (K^2)(z,z), a = operator norm, w = fourth trace.
-- The common factor (second trace)^2 has already been cancelled.
theorem pin_ratio (a d b w : R) (hb : 0 ≤ b)
    (returnBound : b ≤ a * d) (spectral : a^4 ≤ w) :
    b^4 ≤ w * d^4 := by
  have h₁ := square_mono hb returnBound
  have h₂ := square_mono (sq_nonneg (a := b)) h₁
  have hd : 0 ≤ d^4 := by
    have h := sq_nonneg (a := d^2)
    grind
  have h₃ := mul_le_mul_of_nonneg_right spectral hd
  grind

-- Each e is the log defect, each i the log ratio for the same shape.
theorem four_axes (e f g h i j k l : R)
    (a : e ≤ 2*i) (b : f ≤ 2*j) (c : g ≤ 2*k) (d : h ≤ 2*l)
    (p : 3000*i ≤ 1) (q : 3000*j ≤ 1) (r : 3000*k ≤ 1) (s : 3000*l ≤ 1) :
    100*(8*e + 4*f + 2*g + h) ≤ 1 := by grind

#print axioms pin_ratio
#print axioms four_axes
end OppositePin
