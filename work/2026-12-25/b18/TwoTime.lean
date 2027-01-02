import Std

/- Scalar and finite spectral part of the two-time test.
   The Hilbert-space identifications and min-max are hand arguments. -/
namespace TwoTime
open Lean Grind OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

-- b is the form on the probe component, d the squared leakage,
-- h = q - c. The third hypothesis is nonnegativity of a square.
theorem pencil {q c u v b d e s : R}
    (hc : c < q) (hprobe : d ≤ (q-c)*(q*u-b))
    (hsquare : 0 ≤ d-2*(q-c)*s+(q-c)^2*v) (htail : e ≤ c*v) :
    b+2*s+e ≤ q*(u+v) := by
  apply Classical.byContradiction
  intro bad
  have a : 0 < q-c := by grind
  have f := mul_lt_mul_of_pos_left (show q*(u+v) < b+2*s+e by grind) a
  have g := mul_le_mul_of_nonneg_left htail (Std.le_of_lt a)
  grind

-- Frobenius norms squared of the four blocks are g, d, d, w.
omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem residual {g d w tr2 k : R}
    (h : tr2 = g+d+d+w) (hk : k = g+d) :
    tr2 - 2*k+g = w := by grind

def moment (n : Nat) (xs : List R) := (xs.map (fun x => x^n)).sum

theorem oneMode (n : Nat) {x r : R} (hx : 0 ≤ x) (hr : x ≤ r) :
    x^(n+2) ≤ r^n*x^2 := by
  induction n with
  | zero => simp only [Semiring.pow_zero, Semiring.one_mul]; grind
  | succ n ih =>
    have h1 := mul_le_mul_of_nonneg_right ih hx
    have hn : 0 ≤ r^n := by
      clear h1 ih
      induction n with
      | zero => rw [Semiring.pow_zero]; exact Std.le_of_lt zero_lt_one
      | succ j hj => rw [Semiring.pow_succ]; exact mul_nonneg hj (by grind)
    have h2 := mul_le_mul_of_nonneg_left hr (mul_nonneg hn (sq_nonneg (a:=x)))
    rw [show n+1+2 = n+2+1 by omega, Semiring.pow_succ, Semiring.pow_succ r]
    grind

theorem allModes (n : Nat) {r : R} (xs : List R)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ r) :
    moment (n+2) xs ≤ r^n * moment 2 xs := by
  induction xs with
  | nil => simp only [moment, List.map_nil, List.sum_nil, Semiring.mul_zero]; grind
  | cons x xs ih =>
    have t := h x (List.mem_cons_self ..)
    have a := oneMode n t.1 t.2
    have b := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    unfold moment at *
    simp only [List.map_cons, List.sum_cons]
    grind

-- xs are the non-leading eigenvalues divided by the true leading one.
-- S is an upper bound on their second moment including multiplicities.
theorem period (n : Nat) {r S : R} (xs : List R)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ r) (hr : 0 ≤ r)
    (hs : moment 2 xs ≤ S) (budget : 3000 * (r^n * S) ≤ 1) :
    3000 * moment (n+2) xs ≤ 1 := by
  have hn : 0 ≤ r^n := by
    clear budget
    induction n with
    | zero => rw [Semiring.pow_zero]; exact Std.le_of_lt zero_lt_one
    | succ j hj => rw [Semiring.pow_succ]; exact mul_nonneg hj hr
  have a := mul_le_mul_of_nonneg_left hs hn
  have b := allModes n xs h
  grind

-- h_i are log defects, each bounded by twice its excited trace.
theorem fourShapes {a b c d u v w z : R}
    (hu : a ≤ 2*u) (hv : b ≤ 2*v) (hw : c ≤ 2*w) (hz : d ≤ 2*z)
    (hu' : 3000*u ≤ 1) (hv' : 3000*v ≤ 1) (hw' : 3000*w ≤ 1)
    (hz' : 3000*z ≤ 1) : 100*(8*a+4*b+2*c+d) ≤ 1 := by grind

-- Arithmetic after the orthogonal change of basis described in the card.
theorem exampleBudget :
    let L : Rat := 4/5
    let q : Rat := (2/3)*L
    let c : Rat := 9/25
    let tr2 : Rat := 1+6*(1/2)^2
    let kg : Rat := 16/25+6*(1/2)^2
    let bg : Rat := (16/25)^2+6*(1/2)^2
    L^2 = 16/25 ∧ tr2-2*kg+bg = c^2 ∧ c < q ∧ (1/2 : Rat) < q ∧
    (12/25 : Rat)^2 > (q-c)*(q-1/2) ∧
    tr2/L^2-1 = 93/32 ∧ 3000*((2/3 : Rat)^23*(tr2/L^2-1)) ≤ 1 ∧
    3000*(6*(1/2 : Rat)^25) ≤ 1 ∧ c^2+1 > q^2 := by decide +kernel

-- The sharp oscillation estimate for the regression card.
theorem scoreRange {y g M : R} (yl : -M ≤ y) (yh : y ≤ M)
    (gl : -M ≤ g) (gh : g ≤ M) :
    -3*M^2 ≤ 2*g*y-g^2 ∧ 2*g*y-g^2 ≤ M^2 := by
  have a := mul_nonneg (show 0 ≤ M-y by grind) (show 0 ≤ M+y by grind)
  have b := mul_nonneg (show 0 ≤ M-g by grind) (show 0 ≤ M+g by grind)
  have c := sq_nonneg (a := g-y)
  have d := sq_nonneg (a := g+y)
  grind

-- mu is the common dominating measure, D is the signed difference
-- of expectations, L is its L1 norm. An expectation under P or Q
-- equals its own conditional second moment at the optimal score.
theorem scoreComparison {p q M L s t : R}
    (hp : p ≤ s+q) (hq : q ≤ t+p)
    (hs : s ≤ 2*M^2*L) (ht : t ≤ 2*M^2*L) :
    -2*M^2*L ≤ p-q ∧ p-q ≤ 2*M^2*L := by grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem twoPoint (e M : R) :
    M^2-((1-e)*M+e*(-M))^2 = 4*e*(1-e)*M^2 := by grind

#print axioms pencil
#print axioms residual
#print axioms oneMode
#print axioms allModes
#print axioms period
#print axioms fourShapes
#print axioms exampleBudget
#print axioms scoreRange
#print axioms scoreComparison
#print axioms twoPoint
end TwoTime
