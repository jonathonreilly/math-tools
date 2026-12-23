import Init
/- Arithmetic used in the pressure tests. No spectral theorem, logarithm
   or Wilson estimate is assumed to be proved by this file. -/
open Std Lean.Grind
namespace Batch
attribute [local instance] Semiring.natCast

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- H and U are the sums of the retained and discarded half-time eigenvalues.
-- T is the discarded square sum. Every retained term is at least m and
-- every discarded term is at most m. k denotes the number retained.
theorem tail (H U T m k : R) (hu : 0 ≤ U) (hk : 0 ≤ k)
    (head : k*m ≤ H) (rest : T ≤ m*U) :
    4*k*T ≤ (H+U)^2 := by
  have x := OrderedRing.mul_le_mul_of_nonneg_left rest hk
  have y := OrderedRing.mul_le_mul_of_nonneg_right head hu
  have z := OrderedRing.sq_nonneg (a := H-U)
  grind

-- B is the full square sum. A bounds exp of the half-step log defect.
theorem omitted (H U T m k A B : R) (hu : 0 ≤ U) (hk : 0 < k) (hb : 0 ≤ B)
    (head : k*m ≤ H) (rest : T ≤ m*U)
    (pressure : (H+U)^2 ≤ A*B) (budget : 6001*A ≤ 4*k) :
    6001*T ≤ B := by
  have h := tail H U T m k hu (Std.le_of_lt hk) head rest
  have hh := OrderedRing.mul_le_mul_of_nonneg_right budget hb
  apply Classical.byContradiction
  intro bad
  have zz := OrderedRing.mul_lt_mul_of_pos_left (show B < 6001*T by grind) hk
  grind

-- t is the omitted mass fraction. Error E obeys
-- E ≤ 2t/(1-t) after using the elementary log inequality.
theorem oneStep (t E small full : R)
    (mass : 6001*t ≤ 1) (err : (1-t)*E ≤ 2*t)
    (trial : 3000*small ≤ 1) (estimate : full ≤ small+E) :
    1500*full ≤ 1 := by
  have pos : 0 < 1-t := by grind
  apply Classical.byContradiction
  intro bad
  have he : 1 < 3000*E := by grind
  have h := OrderedRing.mul_lt_mul_of_pos_left he pos
  grind

-- A_j is the accumulated log defect on the way from the small cube.
-- The four hypotheses step_i are the applications of the spectral estimate.
theorem scan (S a b c d x y z w M : R) (hs : 0 ≤ S)
    (limit : 1500*M = 12000*S+7)
    (ha : a ≤ S) (hb : b ≤ 2*a+x) (hc : c ≤ 2*b+y) (hd : d ≤ 2*c+z)
    (step0 : a ≤ M → 1500*x ≤ 1) (step1 : b ≤ M → 1500*y ≤ 1)
    (step2 : c ≤ M → 1500*z ≤ 1) (step3 : d ≤ M → 1500*w ≤ 1) :
    100*(8*x+4*y+2*z+w) ≤ 1 := by
  have hx := step0 (by grind)
  have hy := step1 (by grind)
  have hz := step2 (by grind)
  have hw := step3 (by grind)
  grind

-- Two sectors of ratio r^n, with 1-r bounded by e.
theorem twoSectors (r e : R) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (he : 1-r ≤ e) (n : Nat) : 1-r^n ≤ (n : R)*e := by
  induction n with
  | zero => grind
  | succ n ih =>
    have p := OrderedRing.mul_le_mul_of_nonneg_left ih hr
    have q : 0 ≤ (n : R)*e := OrderedRing.mul_nonneg (by grind) (by grind)
    have t := OrderedRing.mul_le_mul_of_nonneg_right hr' q
    rw [Semiring.pow_succ]
    grind

#print axioms tail
#print axioms omitted
#print axioms oneStep
#print axioms scan
#print axioms twoSectors
end Batch
