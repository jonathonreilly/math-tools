import Std

/- Finite algebra for the score test. Analytic inputs remain hypotheses.
   Use a commutative ordered ring. All divisions are cleared. -/
namespace Score
open Std Lean.Grind

section Trace
variable {R : Type} [CommRing R]

-- A matrix of four scalars represents its action on the two affected
-- endpoint planes, ordered (x1,x2,y1,y2). The axial entries are zero.
structure Vec (R : Type) where
  a : R
  b : R
  c : R
  d : R

def tr4 (op : Vec R → Vec R) : R :=
    (op ⟨1,0,0,0⟩).a + (op ⟨0,1,0,0⟩).b + (op ⟨0,0,1,0⟩).c + (op ⟨0,0,0,1⟩).d

def green (u v : R) (z : Vec R) : Vec R :=
  ⟨u*z.a+v*z.c, u*z.b+v*z.d, v*z.a+u*z.c, v*z.b+u*z.d⟩

def deriv (z : Vec R) : Vec R := ⟨2*z.d, -2*z.c, -2*z.b, 2*z.a⟩
def deriv2 (z : Vec R) : Vec R := ⟨4*z.c, 4*z.d, 4*z.a, 4*z.b⟩

theorem score_trace (u v : R) :
    tr4 (green u v ∘ deriv) = 0 ∧
    tr4 (green u v ∘ deriv2) -
      tr4 ((green u v ∘ deriv) ∘ (green u v ∘ deriv)) =
        16*(v - (u*u-v*v)) := by
  simp only [tr4, Function.comp_apply, green, deriv, deriv2]
  grind

-- Combining the two integration by parts identities.
theorem shift (r xa xx ax xf af ff df : R)
    (ha : xa + ax + r * af = 0) (hb : df + af + r * ff = 0)
    (hxa : xa + ax = xx) (hxf : xf = df + r * ff) :
    xx = r * xf := by grind
end Trace

-- Closed paths of length 0,2,4 and the adjacent-pair subset of length 6.
theorem walk_budget :
    (8^6 + 8*8^4 + (4*6+6*24)*8^2 + 8^3:Nat)*2048 = 299*8^7 := by decide

section Bound
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem curvature (u v : R) (h : 8*(u-v)=1) (lower : 299 ≤ 2048*u) :
    1 ≤ 1024*(8*(v - (u*u-v*v))) := by
  have z : (8*(u-v)-1)*(u+v)=0 := by rw [h]; grind
  grind

-- t = -d/(128*K^2). s is the mean sum of centered scores under the tilt.
theorem entropy (t K d n s H : R) (ht : t ≤ 0) (hk : 128*K^2*t = -d)
    (hs : s ≤ -(n*d)) (hH : t*s - 64*n*K^2*t^2 ≤ H) :
    n*d^2 ≤ 256*K^2*H := by
  have i := OrderedRing.mul_le_mul_of_nonneg_left hs (show 0 ≤ -t by grind)
  have j := OrderedRing.sq_nonneg (a := K)
  have k := OrderedRing.mul_le_mul_of_nonneg_left (show -(t*n*d) - 64*n*K^2*t^2 ≤ H by grind) j
  have a : (128*K^2*t + d)*(n*d) = 0 := by rw [hk]; grind
  have b : (128*K^2*t + d)*(n*K^2*t) = 0 := by rw [hk]; grind
  grind

-- J1 = log E G^r, J16 = log E G^(16r), b = r E_tilt log G.
theorem mismatch (K d n H J1 J16 b V : R) (hn : V ≤ 27*n)
    (he : n*d^2 ≤ 256*K^2*H) (h : H = b - J1)
    (hj : 15*b ≤ J16-J1) :
    15*V*d^2 ≤ 6912*K^2*(J16-16*J1) := by
  have i := OrderedRing.mul_le_mul_of_nonneg_right hn (OrderedRing.sq_nonneg (a := d))
  have j := OrderedRing.mul_le_mul_of_nonneg_left (show 15*H ≤ J16-16*J1 by grind)
    (OrderedRing.sq_nonneg (a := K))
  grind
end Bound
#print axioms score_trace
#print axioms shift
#print axioms walk_budget
#print axioms curvature
#print axioms entropy
#print axioms mismatch
end Score
