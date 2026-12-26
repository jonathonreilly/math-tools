import Init
open Std Lean.Grind

namespace Observation
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
         [IsLinearOrder R] [OrderedRing R]

-- For a normalized eigenvector e of A with eigenvalue x, put y = ||Qe||².
-- The hypothesis x*y ≤ q is supplied by the compression in the hand proof.
def heat (s : List (R × R)) := (s.map (fun v => v.1)).sum
def full (s : List (R × R)) := (s.map (fun v => v.1^2)).sum
def seen (s : List (R × R)) := (s.map (fun v => v.1^2*(1-v.2))).sum

theorem traceCompression (s : List (R × R)) (q : R)
    (h : ∀ v ∈ s, 0 ≤ v.1 ∧ v.1*v.2 ≤ q) :
    full s - seen s ≤ q * heat s := by
  induction s with
  | nil => simp [full, seen, heat]; grind
  | cons v t ih =>
    have hv := h v (by simp)
    have step := OrderedRing.mul_le_mul_of_nonneg_left hv.2 hv.1
    have tail := ih (fun w hw => h w (List.mem_cons_of_mem _ hw))
    simp only [full, seen, heat, List.map_cons, List.sum_cons] at tail ⊢
    grind
#print axioms traceCompression

-- Two Cauchy inequalities between positive moments of orders 1,2,3,4.
theorem purityMonotone (b c d e : R)
    (hc : 0 < c) (p : c^2 ≤ b*d) (q : d^2 ≤ c*e) :
    c^3 ≤ b^2*e := by
  have hs : 0 ≤ c^2 := OrderedRing.sq_nonneg
  have ht : 0 ≤ b*d := by grind
  have hb : 0 ≤ b^2 := OrderedRing.sq_nonneg
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_left p hs
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_right p ht
  have h₃ := OrderedRing.mul_le_mul_of_nonneg_left q hb
  have h : c*(c^3) ≤ c*(b^2*e) := by grind
  apply Classical.byContradiction
  intro hbad
  have hgt : b^2*e < c^3 := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left hgt hc
  grind
#print axioms purityMonotone

-- D0 is the smaller cube defect, D1,D2,D3 are path costs.
theorem oneAnchor (D0 D1 D2 D3 s t0 t1 t2 t3 p0 p1 p2 : R)
    (a : D0 ≤ s)
    (b0 : t0 ≤ D0) (b1 : t1 ≤ D1) (b2 : t2 ≤ D2) (b3 : t3 ≤ D3)
    (c0 : p0 ≤ t0) (c1 : p1 ≤ t1) (c2 : p2 ≤ t2)
    (f0 : D1 = 2*D0+p0) (f1 : D2 = 2*D1+p1) (f2 : D3 = 2*D2+p2) :
    t0 ≤ s ∧ t1 ≤ 3*s ∧ t2 ≤ 9*s ∧ t3 ≤ 27*s := by grind
#print axioms oneAnchor

theorem traceTarget (w x y z p0 p1 p2 p3 : R)
    (a : 3000*w ≤ 1) (b : 3000*x ≤ 1) (c : 3000*y ≤ 1) (d : 3000*z ≤ 1)
    (aw : p0 ≤ 2*w) (ax : p1 ≤ 2*x) (ay : p2 ≤ 2*y) (az : p3 ≤ 2*z) :
    100*(8*p0+4*p1+2*p2+p3) ≤ 1 := by grind
#print axioms traceTarget

end Observation
