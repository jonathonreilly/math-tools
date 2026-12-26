import Std

/- Finite algebra only. No analytic or Wilson inputs are asserted. -/
open Lean.Grind Std
namespace Checks
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

-- The two off-diagonal signs are opposite. x and y are t*c and t*s.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem overlap (P M Q N x y h : R) (unit : x^2 + y^2 = h) :
    P*M*Q*N - x^2*(M*N + P*Q) - y^2*(M*Q + P*N) + (x^2+y^2)^2 =
    (P*Q-h)*(M*N-h) + y^2*(N-Q)*(M-P) := by
  subst h
  grind

-- Noncommutative ring of endomorphisms. The last term detects curvature.
theorem curved {A : Type} [Ring A] (D P H : A) :
    D*(P-H*(D*P-P*D)) - (P-H*(D*P-P*D))*D =
    (1-D*H-H*D)*(D*P-P*D) + H*(D*D*P-P*(D*D)) := by
  grind

-- Opposite sides of a breakpoint in the tent map.
theorem crossedTents (x y a b : R) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hax : a ≤ x) (hby : b ≤ y) :
    a^2 + b^2 ≤ (x+y)^2 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hax ha
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hax hx
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hby hb
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left hby hy
  have h5 := OrderedRing.mul_nonneg hx hy
  grind

-- u is the interval length and z the distance from its left end
-- to the crossing of the two upper cones. Work in units of four times area.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem tentIntegral (a b u z : R) :
    4*a*z + 2*z^2 + 4*b*(u-z) + 2*(u-z)^2 -
      (2*u*(a+b)+u^2) =
    (2*z-u+a-b)^2 - (a-b)^2 := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem hatLoss (s : R) (xs : List R) :
    (xs.map (fun x => s*(1-x))).sum =
    s*((xs.map (fun _ => (1:R))).sum - xs.sum) := by
  induction xs with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    grind

-- S = trace, B = upper bound, w = trace fraction, e = vacuum multiplicity.
theorem sectorWeight (B S w e : R) (hs : S ≤ B) (hw : 0 ≤ w) :
    w*S-e ≤ w*B-e := by
  have hh := OrderedRing.mul_le_mul_of_nonneg_left hs hw
  grind

-- v bounds the sum of squared vacuum projections of the normalized tents.
theorem sectorCap (b r v m : R) (loss : r ≤ b+v) (size : 2*b+2*v ≤ m) :
    2*r ≤ m := by grind

-- s is the common squared norm of completed hats, r the retention sum.
theorem tooMany (m r s E : R) (hs : 0 ≤ s) (cap : 2*r ≤ m)
    (budget : s*(m-r) ≤ E) (strict : 2*E < m*s) : False := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left cap hs
  grind

-- z denotes the square-root term in the sweep inequality.
theorem sweep (m h d E z gap : R) (hm : 0 ≤ m) (he : 0 ≤ E)
    (terr : d ≤ 2*E) (cs : 2*z^2 ≤ E*d)
    (coarea : h ≤ m*(E+4*z)) (ray : E ≤ gap) :
    h ≤ 5*m*gap := by
  have hh := OrderedRing.mul_le_mul_of_nonneg_left terr he
  have hz : z ≤ E := by
    apply Classical.byContradiction
    intro hn
    have lt : E < z := by grind
    have pos := OrderedRing.mul_pos (show 0 < z-E by grind) (show 0 < z+E by grind)
    grind
  have mult := OrderedRing.mul_le_mul_of_nonneg_left
      (show E+4*z ≤ 5*gap by grind) hm
  grind

theorem eigenBound (m h q x : R) (hm : 0 < m) (hh : h ≤ 5*m*(1-x))
    (hq : 5*m*(1-q) ≤ h) : x ≤ q := by
  apply Classical.byContradiction
  intro hn
  have l : q < x := by grind
  have pos := OrderedRing.mul_lt_mul_of_pos_left l hm
  grind

theorem powBounds (x q : R) (hx : 0 ≤ x) (hxq : x ≤ q) (n : Nat) :
    0 ≤ x^n ∧ x^n ≤ q^n := by
  induction n with
  | zero => simp only [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    have h1 := OrderedRing.mul_le_mul_of_nonneg_left hxq ih.1
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right ih.2 (show 0 ≤ q by grind)
    have h3 := OrderedRing.mul_nonneg ih.1 hx
    grind

-- All finite partial sums, so no exchange of infinite limits is formalized here.
theorem retainedTrace (q : R) (n : Nat) (xs : List R)
    (valid : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ q) :
    (xs.map (fun x => x^(n+1))).sum ≤ q^n * xs.sum := by
  induction xs with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih =>
    have h := valid x (by simp)
    have one := OrderedRing.mul_le_mul_of_nonneg_right (powBounds x q h.1 h.2 n).2 h.1
    have tail := ih (by intro a ha; exact valid a (by simp [ha]))
    simp only [List.map_cons, List.sum_cons, Semiring.pow_succ]
    grind

theorem fourCosts (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a + 4*b + 2*c + d) ≤ 1 := by grind

-- Sharpened and ordinary Cheeger calibrations at the same power and B=81/41.
theorem binaryImproved : 3000 * 40 * 149^1200 ≤ 41 * 150^1200 := by decide +kernel
theorem binaryOrdinary : 41 * 200^1200 < 3000 * 40 * 199^1200 := by decide +kernel

#print axioms overlap
#print axioms curved
#print axioms crossedTents
#print axioms tentIntegral
#print axioms hatLoss
#print axioms sectorWeight
#print axioms sectorCap
#print axioms tooMany
#print axioms sweep
#print axioms eigenBound
#print axioms powBounds
#print axioms retainedTrace
#print axioms fourCosts
#print axioms binaryImproved
#print axioms binaryOrdinary
end Checks
