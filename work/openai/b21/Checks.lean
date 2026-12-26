import Init

/- Finite scalar lemmas only. All variables in inequalities range over exact
   rationals. Operator reductions, logarithms and infinite sums are separate. -/
namespace Scan

theorem clip_budget (eps y diag err : Rat) (he : 0 < eps) (hu : eps ≤ 1)
    (hy : 16*y ≥ 16-eps) (hd : 16*diag ≤ eps)
    (hc : 8*err ≤ 7*eps) : err + diag ≤ eps*y := by
  have h : (15 : Rat) ≤ 16*y := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left h (show 0 ≤ eps by grind)
  grind

theorem clip_ratio (eps a b : Rat) (ha : 4*a = 3*eps) (hb : 8*b = 7*eps) :
    7*a = 6*b := by grind

theorem pin_budget (a m e f b d pos neg newCost : Rat) (hb : b = 4*m+2*a)
    (hd : d = m+e+f) (hp : pos ≤ 4*m+e) (hn : neg ≤ f)
    (h : newCost ≤ pos + neg + (4*b-8*a)) : newCost ≤ d+19*m := by grind

theorem witness_cost (x t b c : Rat) (hx : 0 < x) (hs : x*(1-b) ≤ t)
    (hc : x*c = x-t) : c ≤ b := by
  apply Rat.le_of_mul_le_mul_left _ hx
  grind

-- The polynomial on the right of 3*x*charge = 6*s*x-4*s*s
-- telescopes at successive thresholds s and h=s/2.
def potential (x s : Rat) := 6*s*x-4*s*s

theorem step (x s h : Rat) (he : s = 2*h) :
    potential x s = 3*s*(x-s) + potential x h := by
  unfold potential
  subst s
  grind

def partialCost (x s : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => 3*s*(x-s) + partialCost x (s/2) n

def leftover (s : Rat) : Nat → Rat
  | 0 => s
  | n+1 => leftover (s/2) n

theorem telescope (x s : Rat) (n : Nat) :
    partialCost x s n + potential x (leftover s n) = potential x s := by
  induction n generalizing s with
  | zero =>
    simp only [partialCost, leftover]
    grind
  | succ n ih =>
    simp only [partialCost, leftover]
    have eq := step x s (s/2) (by grind)
    have old := ih (s/2)
    grind

theorem remainder_bound (x s : Rat) (hs : 0 ≤ s) (hx : s ≤ x) :
    0 ≤ potential x s ∧ potential x s ≤ 6*s*x := by
  have hs2 := Rat.mul_nonneg hs hs
  have hm := Rat.mul_nonneg hs (show 0 ≤ x-s by grind)
  unfold potential
  grind

theorem square (a : Rat) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -a := by grind
    have := Rat.mul_nonneg h' h'
    grind

theorem dyadic_atom (x s c : Rat) (hx : 0 < x) (hs : s ≤ x) (ht : x ≤ 2*s)
    (hc : 3*x*c = potential x s) : 2*x ≤ 3*c ∧ 4*c ≤ 3*x := by
  have lo := Rat.mul_nonneg (show 0 ≤ x-s by grind) (show 0 ≤ 2*s-x by grind)
  have hi := square (3*x-4*s)
  unfold potential at hc
  constructor
  · apply Rat.le_of_mul_le_mul_left _ hx
    grind
  · apply Rat.le_of_mul_le_mul_left _ hx
    grind

structure Atom where
  x : Rat
  s : Rat
  c : Rat
  hx : 0 < x
  hs : s ≤ x
  ht : x ≤ 2*s
  hc : 3*x*c = potential x s

def mass : List Atom → Rat
  | [] => 0
  | a :: l => a.x + mass l

def charge : List Atom → Rat
  | [] => 0
  | a :: l => a.c + charge l

theorem dyadic_list (l : List Atom) :
    2*mass l ≤ 3*charge l ∧ 4*charge l ≤ 3*mass l := by
  induction l with
  | nil => simp [mass, charge]
  | cons a l ih =>
    have := dyadic_atom a.x a.s a.c a.hx a.hs a.ht a.hc
    simp only [mass, charge]
    grind

def tailSquares : List Atom → Rat
  | [] => 0
  | a :: l => a.x * a.x + tailSquares l

theorem purity (l : List Atom) (p : Rat) (h : ∀ a ∈ l, a.x ≤ p)
    (hn : p + mass l = 1) :
    p*p ≤ p*p + tailSquares l ∧ p*p + tailSquares l ≤ p := by
  suffices 0 ≤ tailSquares l ∧ tailSquares l ≤ p*mass l by
    have := congrArg (fun z => p*z) hn
    grind
  clear hn
  induction l with
  | nil => simp [mass, tailSquares]
  | cons a l ih =>
    have hl := ih (by intro b hb; exact h b (List.mem_cons_of_mem a hb))
    have hs := square a.x
    have hp := Rat.mul_le_mul_of_nonneg_right (h a (by simp)) (show 0 ≤ a.x from Rat.le_of_lt a.hx)
    simp only [mass, tailSquares]
    grind

-- e is the fraction outside the leading singular direction,
-- d is a discarded squared norm and w bounds the retained charge.
theorem one_axis (l : List Atom) (e d w h : Rat)
    (hl : e ≤ d + mass l) (hw : charge l ≤ w)
    (hb : 6002*d+9003*w ≤ 2) (hr : h*(1-e) ≤ 2*e) :
    1500*h ≤ 1 := by
  have hm := dyadic_list l
  have he : 3001*e ≤ 1 := by grind
  have hpos : 0 < 1-e := by grind
  apply Rat.le_of_mul_le_mul_right _ hpos
  grind

theorem four_axes (a b c d : Rat)
    (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100 * (8*a + 4*b + 2*c + d) ≤ 1 := by grind

theorem asymptotic_slots (f d : Int) (hf : f ≥ 30) (hd : 4*d = 322+f) :
    2*d < 9*f+1-12*6 ∧ 2*(d+1) < 9*(f+5)-8-12*6 ∧
    2*(d+2) < 9*(f+9)-8-12*6 ∧ 2*(d+1) < 9*(f+4)+1-12*6 := by omega

theorem parity_key (k : Int) (hk : 0 ≤ k) (hk' : k < 3)
    (h : (-21-372*k)%9 = 0) : k = 2 := by omega

theorem detector_tail (j : Nat) (hj : 4 ≤ j) : (40*3^(j-2))%9 = 0 := by
  have h : j-2 = (j-4)+2 := by omega
  rw [h, Nat.pow_add]
  omega

#print axioms clip_budget
#print axioms clip_ratio
#print axioms pin_budget
#print axioms witness_cost
#print axioms step
#print axioms telescope
#print axioms remainder_bound
#print axioms purity
#print axioms square
#print axioms dyadic_atom
#print axioms dyadic_list
#print axioms one_axis
#print axioms four_axes
#print axioms asymptotic_slots
#print axioms parity_key
#print axioms detector_tail
end Scan
