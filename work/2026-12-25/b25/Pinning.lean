import Std

/- Scalar certificates for plaquette-pinning. No spectral or measure theory is imported. -/
namespace Pinning
open Std Lean.Grind

section Ring
variable {R : Type} [CommRing R]

-- The moving kernel of the three-dimensional alternating pencil.
theorem kernel_row (x y : R) : x * y - y * x = 0 := by grind

-- Coordinate identity for the Gram determinant of two axes.
theorem gram (a b c d e f : R) :
    (a*a + b*b + c*c) * (d*d + e*e + f*f) - (a*d + b*e + c*f)^2 =
    (b*f-c*e)^2 + (c*d-a*f)^2 + (a*e-b*d)^2 := by grind

-- Framing block parameters for the three independent generators.
def coord (a l m c : R) := (2*l+m-a*m)*c - m*c*c
theorem framed (i j : R) (hi : i*i=i) :
    (2:R)*(4*1+2*0-2*0) = 8 ∧ coord 0 1 0 i = 2*i ∧
    coord 0 0 (-1) i = 0 ∧ -(-1:R)*i*j = i*j := by
  unfold coord
  grind
end Ring

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- R and S here are squared lengths. D = small eigenvalue, H = transverse square.
theorem pivot (r s d h a : R) (rd : 0 < r) (sd : s ≤ r)
    (hd : 0 ≤ d) (cap : 4*d < a) (det : r*h = d*(r+s-d)) :
    2*h < a := by
  have i := OrderedRing.mul_le_mul_of_nonneg_left sd hd
  have j := OrderedRing.mul_lt_mul_of_pos_left cap rd
  have k := OrderedRing.sq_nonneg (a := d)
  apply Classical.byContradiction
  intro hn
  have hc : a ≤ 2*h := by grind
  have z := OrderedRing.mul_le_mul_of_nonneg_left hc (Preorder.le_of_lt rd)
  grind

-- Sum-of-squares cost after the path and two loop estimates are summed over sites.
theorem pin (a m u e p b : R) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hp : 0 ≤ p) (hu : u ≤ 2*b+2*p) (hb : a*b ≤ 32*m*e)
    (he : p ≤ (2*(m-1))^2*e) :
    a*u ≤ (64*m+8*(m-1)^2)*e := by
  have i := OrderedRing.mul_le_mul_of_nonneg_left hu ha
  have j := OrderedRing.mul_le_mul_of_nonneg_right ha' hp
  grind

-- Rank test after exp(-1/8) >= 7/8 and the scalar trace <= 101/100.
theorem low_rank (n : Nat) (h : 700*n ≤ 8*3*101) : n ≤ 3 := by omega

-- Integral of the high spectrum on one coordinate, denominators cleared.
theorem high_cost : (16*9 + 81*9 + 16*16 : Nat) < 8*16*9 := by decide

-- Update from a dyadic spectral band, in units with t = 2^j and x = 36k/(D^4 s).
theorem band (t x y : R) (ht : 1 ≤ t) (h : y ≤ 2*t*x) :
    1 + y ≤ t*(1+2*x) := by grind

-- If the comparison holds on the event in one fibre, integrate over the fibre twice.
theorem normalize (bad total scale mass : R) (h : bad ≤ scale * total * mass)
    (ht : 0 < total) (ratio : R) (hr : ratio * total = bad) :
    ratio ≤ scale * mass := by
  apply Classical.byContradiction
  intro hne
  have hn : scale * mass < ratio := by grind
  have i := OrderedRing.mul_lt_mul_of_pos_right hn ht
  grind
end Ordered

-- Explicit untilted budget at the stated size threshold.
theorem costs : 64*32+8*(32-1)^2 ≤ (2:Nat)^14 ∧
    (2:Nat)^27 ≥ 64^4 ∧
    (4*2^14:Nat) = 8*2^13 ∧ (8:Nat)^32 ≤ 2^15*(2^27)^3 ∧
    200*(96*4+48*16*2^15) < (2:Nat)^108 := by decide

#print axioms kernel_row
#print axioms gram
#print axioms framed
#print axioms pivot
#print axioms pin
#print axioms low_rank
#print axioms high_cost
#print axioms band
#print axioms normalize
#print axioms costs
end Pinning
