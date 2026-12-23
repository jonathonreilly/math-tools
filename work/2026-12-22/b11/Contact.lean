import Std
namespace Reading
open Lean Grind
open OrderedRing

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

-- u,v are the magnitudes of the two sign parts of the second eigenvector.
-- a,b are their normalized diagonal expectations, c the cross term.
-- The two by two compression is at most identity. In particular a+b+2c <= 2.
theorem two_signs {u v a b c x : R} (hu : 0 < u) (hv : 0 < v) (hc : 0 ≤ c)
    (ha : (a-x)*u = c*v) (hb : (b-x)*v = c*u)
    (hupper : a+b+2*c ≤ 2) :
    x ≤ a ∧ x ≤ b ∧ x + 2*c ≤ 1 := by
  have uv := mul_pos hu hv
  have nv := mul_nonneg hc (Std.le_of_lt hv)
  have nu := mul_nonneg hc (Std.le_of_lt hu)
  have xa : x ≤ a := by
    apply Classical.byContradiction
    intro h
    have e := mul_pos (show 0 < x-a by grind) hu
    grind
  have xb : x ≤ b := by
    apply Classical.byContradiction
    intro h
    have e := mul_pos (show 0 < x-b by grind) hv
    grind
  refine ⟨xa, xb, ?_⟩
  have sq : 0 ≤ (u-v)*(u-v) := by
    rcases Std.le_total (a:=v) (b:=u) with h | h
    · exact mul_nonneg (by grind) (by grind)
    · have z := mul_nonneg (show 0 ≤ v-u by grind) (show 0 ≤ v-u by grind)
      grind
  have e := mul_nonneg hc sq
  have f := congrArg (fun s => s * v) ha
  have g := congrArg (fun s => s * u) hb
  have k := mul_le_mul_of_nonneg_right hupper (Std.le_of_lt uv)
  apply Classical.byContradiction
  intro bad
  have e' := mul_pos (show 0 < x+2*c-1 by grind) uv
  grind

-- y bounds the square root of the diagonal mass retained from one sign part.
theorem sign_mass {x y S B p : R}
    (hx : 9 ≤ 16*x) (hy : 0 ≤ y) (hcut : 16*x ≤ (4*y+1)^2)
    (hs : S ≤ B) (hp : 0 ≤ p) (hm : y*y = S*p) :
    1 ≤ 4*B*p := by
  have yy : 1 ≤ 2*y := by
    apply Classical.byContradiction
    intro bad
    have k := mul_pos (show 0 < 2-4*y by grind) (show 0 < 4*y+4 by grind)
    grind
  have w := mul_le_mul_of_nonneg_right yy hy
  have z := mul_le_mul_of_nonneg_right hs hp
  grind

-- c >= h/(16*S) from two-slice contact, and x + 2*c <= 1.
theorem contact_gap {x c S B h : R} (hs : S ≤ B) (hb : 0 < B) (hc : 0 ≤ c)
    (hh : h ≤ 16*S*c) (hx : x + 2*c ≤ 1) : 8*B*x + h ≤ 8*B := by
  have e := mul_le_mul_of_nonneg_right hs hc
  have f := mul_le_mul_of_nonneg_left hx (Std.le_of_lt hb)
  grind

#print axioms two_signs
#print axioms sign_mass
#print axioms contact_gap
end Reading
