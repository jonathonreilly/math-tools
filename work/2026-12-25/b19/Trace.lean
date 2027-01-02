import Init

/- Independent scalar checks. No Wilson, analytic, or convergence theorem is imported.
   S is the smaller cube's log defect. b is a half-period log defect on a fixed
   spatial shape. d is the corresponding full-period log defect. -/
open Lean Grind Std
namespace Reading
variable {R : Type} [CommRing R]

-- Pointwise surplus in the covariance estimate (four times the ordered pair cost).
theorem pairIdentity (c g x y : R) :
    2*(c*(x-y)^2 + (g-c)*(x^2+y^2)) - g*(x-y)^2 =
    c*(x-y)^2 + (g-c)*(x+y)^2 := by grind

theorem dualIdentity (a b c d : R) :
    d*(a-b-c+d) = (a*d-b*c)+(b-d)*(c-d) := by grind

theorem frameIdentity (a b x y : R) :
    (a+b)*(a*x^2+b*y^2)-a*b*(x+y)^2 = (a*x-b*y)^2 := by grind

-- Expanding a transverse axis by two in different orders.
theorem commute (a b c d : R) :
    2*b-d = 2*(2*a-c) + (2*c-d) - 2*(2*a-b) := by grind

theorem fourCuts (a b c d e : R) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by grind

theorem evenBudget (S t : R) (h : 3000*t = 1) :
    200*(8*t+4*t+2*t+t) = 1 ∧
    1500*(2*(2*(2*S+2*t)+2*t)+2*t) = 12000*S+7 := by grind

-- Log defects of the product example at n and 2n. a is the log of the base.
theorem extremal (a n : R) :
    16*(-a*(2*n-n)^4)-(-a*(4*n-n)^4) = 65*(a*n^4) ∧
    2*(-a*(n-n)*(4*n-n)^3)-(-a*(2*n-n)*(4*n-n)^3) = 27*(a*n^4) := by grind

-- In a coordinate plane the three unit rows are (1,0), (-1,±sqrt(3))/2.
theorem tightTriple (x y s : R) (hs : s^2 = 3) :
    (2*x)^2 + (-x+s*y)^2 + (-x-s*y)^2 = 6*(x^2+y^2) := by grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem pairBound (c g x y : R) (hc : 0 ≤ c) (hg : c ≤ g) :
    g*(x-y)^2 ≤ 2*(c*(x-y)^2 + (g-c)*(x^2+y^2)) := by
  have h := OrderedRing.mul_nonneg hc (OrderedRing.sq_nonneg (a := x-y))
  have k := OrderedRing.mul_nonneg (show 0 ≤ g-c by grind) (OrderedRing.sq_nonneg (a := x+y))
  have := pairIdentity c g x y
  grind

-- Three exchangeable coordinates sum to zero. v is the variance, k the
-- off-diagonal covariance. Nonzero sign changes keep the triangle negative.
theorem triangle (v k x y z : R) (hv : 0 < v) (h : 3*v+6*k = 0)
    (hx : x^2 = 1) (hy : y^2 = 1) (hz : z^2 = 1) :
    k < 0 ∧ ¬(0 ≤ x*y*k ∧ 0 ≤ y*z*k ∧ 0 ≤ z*x*k) := by
  have hk : k < 0 := by grind
  refine ⟨hk, ?_⟩
  rintro ⟨a,b,c⟩
  have hpos := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg a b) c
  have hneg := OrderedRing.mul_pos (OrderedRing.mul_pos
      (show 0 < -k by grind) (show 0 < -k by grind)) (show 0 < -k by grind)
  have eq : (x*y*k)*(y*z*k)*(z*x*k) = k^3 := by grind
  grind

-- After switching, a triangle of negative sign product has all three edges negative.
theorem triangleCost (x y z : R) :
    x^2+y^2+z^2 ≤ (x+y)^2+(y+z)^2+(z+x)^2 := by
  have h := OrderedRing.sq_nonneg (a := x+y+z)
  grind

-- Keep the signs of both summands, with y replaced by sign(C_ij)*y.
theorem signedCost (g c x y : R) (hg : c ≤ g) :
    (g+c)*(x-y)^2 ≤ 2*(c*(x-y)^2+(g-c)*(x^2+y^2)) := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ g-c by grind) (OrderedRing.sq_nonneg (a := x+y))
  grind

-- For a sign choice in each triple, four times the variance is at
-- least the squared norm. The off-diagonal corrections sum to zero.
theorem chooseTriple (x y z : R) :
    x*y+x*z+y*z ≤ 0 ∨ x*y-x*z-y*z ≤ 0 ∨
    -x*y+x*z-y*z ≤ 0 ∨ -x*y-x*z+y*z ≤ 0 := by grind

theorem negativeHessian (k m c : R) (hk : 4 < k) (hm : 0 < m)
    (hc : m ≤ 4*c) : k*m-k^2*c < 0 := by
  have h1 := OrderedRing.mul_pos (show 0 < k-4 by grind) (show 0 < c by grind)
  have h2 := OrderedRing.mul_pos (show 0 < k by grind) (show 0 < k*c-m by grind)
  grind

-- The coefficient in front of a plane-wave overlap is the parallel sum.
theorem frameBound (a b x y : R) :
    a*b*(x+y)^2 ≤ (a+b)*(a*x^2+b*y^2) := by
  have := OrderedRing.sq_nonneg (a := a*x-b*y)
  have := frameIdentity a b x y
  grind

-- Extrapolating one log-volume deficit by discrete concavity, for ratios 4 and 8.
theorem secants (u v w z : R) (hu : 0 ≤ u)
    (h4 : w + 2*u ≤ 3*v) (h8 : z + 6*u ≤ 7*v) :
    w ≤ 3*v ∧ z ≤ 7*v := by grind

-- Each of four directional defects is nonnegative. Leave the given one last.
theorem smallerCut (a b c d e S : R)
    (h0 : b ≤ 2*a) (h1 : c ≤ 2*b) (h2 : d ≤ 2*c) (h : 16*a-e ≤ S) :
    2*d-e ≤ S := by grind

theorem longerCut (a b c : R) (convex : 3*b ≤ 2*a+c) :
    2*b-c ≤ 2*a-b := by grind

theorem rectangle (S b0 b1 b2 b3 d0 d1 d2 d3 : R)
    (h : b0 ≤ S)
    (c0 : b1 ≤ 2*b0+d0) (c1 : b2 ≤ 2*b1+d1) (c2 : b3 ≤ 2*b2+d2)
    (m0 : d0 ≤ b0) (m1 : d1 ≤ b1) (m2 : d2 ≤ b2) (m3 : d3 ≤ b3) :
    b1 ≤ 3*S ∧ b2 ≤ 9*S ∧ b3 ≤ 27*S ∧
    8*d0 + 4*d1 + 2*d2 + d3 ≤ 65*S := by grind

-- Excited weights have sum p and sum of squares r.
theorem finiteTail (q : R) (xs : List R)
    (bounds : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ q) :
    (xs.map (fun x => x^2)).sum ≤ q * xs.sum := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    grind
  | cons x xs ih =>
    have hx := bounds x (by simp)
    have h := OrderedRing.mul_le_mul_of_nonneg_right hx.2 hx.1
    have ht := ih (by intro y hy; exact bounds y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    grind

-- cap is an upper bound on exp(b), using the earlier cuts.
-- t can vary with the cut, allowing unequal allocations of the trace budget.
theorem tailTest (q p r cap t : R) (hq : 0 ≤ q) (hQ : q ≤ 1)
    (hr : 0 ≤ r) (ht : 0 ≤ t)
    (h : r ≤ q*p) (hb : (1+p)^2 ≤ cap*(1+r))
    (hc : q^2*cap*(1+t) ≤ (q+t)^2) : r ≤ t := by
  have h1 : q+r ≤ q*(1+p) := by grind
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right h1 (show 0 ≤ q+r by grind)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left h1 (show 0 ≤ q*(1+p) by grind)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left hb (OrderedRing.sq_nonneg (a := q))
  have h5 := OrderedRing.mul_le_mul_of_nonneg_right hc (show 0 ≤ 1+r by grind)
  have h6 : (q+r)^2 ≤ q^2*cap*(1+r) := by grind
  have h7 := OrderedRing.mul_le_mul_of_nonneg_right h6 (show 0 ≤ 1+t by grind)
  apply Classical.byContradiction
  intro hn
  have h8 := OrderedRing.mul_nonneg hq (show 0 ≤ 2-q by grind)
  have h9 := OrderedRing.mul_nonneg hr ht
  have h10 : 0 < r+t+r*t+2*q-q^2 := by grind
  have h11 := OrderedRing.mul_pos (show 0 < r-t by grind) h10
  grind

-- cut j has a sufficient spectral test whenever its short log defect b
-- is within the indicated budget. d ≤ 2r uses log(1+r) ≤ r externally.
def Pass (b d v t : R) : Prop :=
  b ≤ v →
    ∃ q p r cap : R, 0 ≤ q ∧ q ≤ 1 ∧ 0 ≤ r ∧ 0 ≤ t ∧ r ≤ q*p ∧
        (1+p)^2 ≤ cap*(1+r) ∧ q^2*cap*(1+t) ≤ (q+t)^2 ∧ d ≤ 2*r

theorem oneCut (b d v t : R) (test : Pass b d v t) (hb : b ≤ v) :
    d ≤ 2*t := by
  obtain ⟨q,p,r,cap,hq,hQ,hr,ht,h,hb',hc,hd⟩ := test hb
  have := tailTest q p r cap t hq hQ hr ht h hb' hc
  grind

theorem seed (S b0 b1 b2 b3 d0 d1 d2 d3 : R)
    (v1 v2 v3 t0 t1 t2 t3 : R)
    (h : b0 ≤ S)
    (c0 : b1 ≤ 2*b0+d0) (c1 : b2 ≤ 2*b1+d1) (c2 : b3 ≤ 2*b2+d2)
    (e1 : v1 = 2*S+2*t0) (e2 : v2 = 2*v1+2*t1) (e3 : v3 = 2*v2+2*t2)
    (p0 : Pass b0 d0 S t0) (p1 : Pass b1 d1 v1 t1)
    (p2 : Pass b2 d2 v2 t2) (p3 : Pass b3 d3 v3 t3)
    (budget : 200*(8*t0+4*t1+2*t2+t3) ≤ 1) :
    100*(8*d0+4*d1+2*d2+d3) ≤ 1 := by
  have a0 := oneCut _ _ _ _ p0 (by grind)
  have a1 := oneCut _ _ _ _ p1 (by grind)
  have a2 := oneCut _ _ _ _ p2 (by grind)
  have a3 := oneCut _ _ _ _ p3 (by grind)
  grind

#print axioms pairIdentity
#print axioms pairBound
#print axioms triangle
#print axioms triangleCost
#print axioms signedCost
#print axioms tightTriple
#print axioms chooseTriple
#print axioms negativeHessian
#print axioms dualIdentity
#print axioms frameBound
#print axioms secants
#print axioms commute
#print axioms smallerCut
#print axioms longerCut
#print axioms rectangle
#print axioms fourCuts
#print axioms finiteTail
#print axioms tailTest
#print axioms seed
#print axioms evenBudget
#print axioms extremal
end Reading
