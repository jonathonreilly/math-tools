import Std

/- Finite weighted visibility with errors. Ground state excluded.
   h is the lower approximation to the half-period weight, obtained
   by adding a finite set of nonnegative observation windows.
   Analytic trace identities and the window hypotheses are external. -/
namespace Bands
open Lean Grind
open OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R]
    [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

structure Mode (R : Type) where
  x : R
  w : R

structure Test (R : Type) where
  f : Mode R → R
  a : R
  d : R

def total (L : List (Mode R)) (f : Mode R → R) : R := (L.map f).sum
def mask (W : List (Test R)) (v : Mode R) : R := (W.map fun p => p.a*p.f v).sum
def loss (W : List (Test R)) : R := (W.map fun p => p.a*p.d).sum
def bill (c : R) (f : Mode R → R) (v : Mode R) : R := f v * (2*c*v.x - v.w)
def Covers (r : R) (h : Mode R → R) (v : Mode R) :=
  0 ≤ v.x ∧ 0 ≤ v.w ∧ 0 ≤ h v ∧ h v ≤ v.x ∧ (v.x ≤ r ∨ v.x ≤ 2*h v)

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem add_test (L : List (Mode R)) (c : R) (p : Test R) (W : List (Test R)) :
    total L (bill c (mask (p :: W))) =
      p.a*total L (bill c p.f) + total L (bill c (mask W)) := by
  induction L with
  | nil => simp [total]; grind
  | cons v L ih =>
    simp only [total, bill, mask, List.map_cons, List.sum_cons] at *
    grind

theorem combine (L : List (Mode R)) (c : R) (W : List (Test R))
    (ok : ∀ p ∈ W, 0 ≤ p.a ∧ 0 ≤ p.d ∧ total L (bill c p.f) ≤ p.d) :
    0 ≤ loss W ∧ total L (bill c (mask W)) ≤ loss W := by
  induction W with
  | nil =>
    have h0 : ∀ T : List (Mode R), total T (bill c (mask [])) = 0 := by
      intro T
      induction T with
      | nil => simp [total]
      | cons v T ih =>
        change bill c (mask []) v + total T (bill c (mask [])) = 0
        rw [ih]
        simp [bill, mask]
        grind
    rw [h0]
    simp [loss]
  | cons p W ih =>
    obtain ⟨ha,hd,hb⟩ := ok p (List.mem_cons_self ..)
    obtain ⟨hl,hi⟩ := ih (fun q hq => ok q (List.mem_cons_of_mem _ hq))
    have a := mul_nonneg ha hd
    have b := mul_le_mul_of_nonneg_left hb ha
    rw [add_test]
    simp only [loss,List.map_cons,List.sum_cons] at *
    grind

theorem pay (c r : R) (hc : 0 < c) (hr : 0 ≤ r)
    (h : Mode R → R) (v : Mode R) (hv : Covers r h v) :
    c*(v.x*v.x) ≤ c*r*v.x + v.x*v.w + bill c h v := by
  obtain ⟨hx, hw, hh, hhx, lo⟩ := hv
  have a := mul_le_mul_of_nonneg_right hhx hw
  have cx := mul_nonneg (Std.le_of_lt hc) hx
  have b := mul_nonneg cx hh
  have d := mul_nonneg cx hr
  unfold bill
  rcases lo with lo | lo
  · have e := mul_le_mul_of_nonneg_left lo cx
    grind
  · have e := mul_le_mul_of_nonneg_left lo cx
    grind

theorem sum_pay (c r : R) (hc : 0 < c) (hr : 0 ≤ r)
    (h : Mode R → R) (L : List (Mode R)) (ok : ∀ v ∈ L, Covers r h v) :
    c*total L (fun v => v.x*v.x) ≤
      c*r*total L Mode.x + total L (fun v => v.x*v.w) + total L (bill c h) := by
  induction L with
  | nil => simp [total]; grind
  | cons v L ih =>
    have a := pay c r hc hr h v (ok v (List.mem_cons_self ..))
    have b := ih (fun u hu => ok u (List.mem_cons_of_mem _ hu))
    simp only [total, List.map_cons,List.sum_cons] at *
    grind

theorem seed (L : List (Mode R)) (W : List (Test R)) (c r B C : R)
    (hc : 0 < c) (hr : 0 ≤ r) (hB : 1 ≤ B)
    (windows : ∀ p ∈ W, 0 ≤ p.a ∧ 0 ≤ p.d ∧ total L (bill c p.f) ≤ p.d)
    (cover : ∀ v ∈ L, Covers r (mask W) v)
    (short : total L Mode.x ≤ B-1)
    (cov : 2*total L (fun v => v.x*v.w) ≤ C*(1+total L (fun v => v.x*v.x)))
    (budget : 6000*(c*r*(B-1)+loss W)+3001*C ≤ 2*c) :
    3000*total L (fun v => v.x*v.x) ≤ 1 := by
  obtain ⟨hd,hp⟩ := combine L c W windows
  have a := sum_pay c r hc hr (mask W) L cover
  have cr := mul_nonneg (Std.le_of_lt hc) hr
  have b := mul_le_mul_of_nonneg_left short cr
  have z := mul_nonneg cr (show 0 ≤ B-1 by grind)
  have pos : 0 < 2*c-C := by grind
  apply Classical.byContradiction
  intro bad
  have k := mul_pos pos (show 0 < 3000*total L (fun v => v.x*v.x)-1 by grind)
  grind

attribute [local instance] Semiring.natCast

theorem geometric (x : R) (hx : 0 ≤ x) (hu : x ≤ 1) (m : Nat) :
    0 ≤ (Nat.cast m : R) ∧ 0 ≤ (1-x)^m ∧ (1+(Nat.cast m : R)*x)*(1-x)^m ≤ 1 := by
  induction m with
  | zero =>
    rw [Semiring.pow_zero, Semiring.natCast_zero]
    grind
  | succ m ih =>
    obtain ⟨hm,hy,h⟩ := ih
    rw [Semiring.pow_succ, Semiring.natCast_succ]
    have pos := mul_nonneg hy (show 0 ≤ 1-x by grind)
    have drop := mul_nonneg (show 0 ≤ (Nat.cast m : R)+1 by grind)
      (mul_nonneg (mul_nonneg hx hx) hy)
    grind

theorem polynomial (v : Mode R) (hx : 0 ≤ v.x) (hu : v.x ≤ 1)
    (hw : 0 ≤ v.w) (m : Nat) (r : R) (hr : 1 ≤ (Nat.cast m : R)*r) :
    Covers r (fun t => t.x*(1-(1-t.x)^m)) v := by
  obtain ⟨hm,hy,h⟩ := geometric v.x hx hu m
  have hxy := mul_nonneg hx hy
  have hu' := mul_nonneg hm hxy
  have hy' : (1-v.x)^m ≤ 1 := by grind
  have hp := mul_nonneg hx (show 0 ≤ 1-(1-v.x)^m by grind)
  refine ⟨hx, hw, hp, ?_, ?_⟩
  · grind
  · by_cases lo : v.x ≤ r
    · exact Or.inl lo
    · have high := mul_le_mul_of_nonneg_left (show r ≤ v.x by grind) hm
      have two := mul_nonneg (show 0 ≤ (Nat.cast m : R)*v.x-1 by grind) hy
      have last := mul_nonneg hx (show 0 ≤ 1-2*(1-v.x)^m by grind)
      exact Or.inr (by grind)

-- A chain of eight one-coordinate doublings. z4 is the intermediate
-- cube only on a path through that cube. m is the cube on all paths.
theorem anchors (z0 z1 z2 z3 z4 z5 z6 z7 z8 m : R)
    (h0 : z1 ≤ 2*z0) (h1 : z2 ≤ 2*z1) (h2 : z3 ≤ 2*z2) (h3 : z4 ≤ 2*z3)
    (h4 : z5 ≤ 2*z4) (h5 : z6 ≤ 2*z5) (h6 : z7 ≤ 2*z6) (h7 : z8 ≤ 2*z7) :
    let P := 16*(16*z0-m)+(16*m-z8)
    16*(2*z3-z4) ≤ P ∧ 8*(2*z4-z5) ≤ P ∧
    4*(2*z5-z6) ≤ P ∧ 2*(2*z6-z7) ≤ P := by
  grind

#print axioms add_test
#print axioms combine
#print axioms pay
#print axioms sum_pay
#print axioms seed
#print axioms geometric
#print axioms polynomial
#print axioms anchors
end Bands
