import Init
import Std.Tactic

/- Signed sums on a strip. Horizontal and vertical edges are indexed by the
   column and row of the initial vertex. The array can be periodic. -/
def lineSum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n + 1 => lineSum f n + f n

theorem zeroLine (f : Nat → Int) (n : Nat)
    (hz : ∀ i, i < n → f i = 0) : lineSum f n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [lineSum, ih (fun i hi => hz i (by omega)), hz n (by omega)]
    rfl

theorem rowChange (h v : Nat → Nat → Int) (r n : Nat)
    (square : ∀ i, h i r + v (i+1) r = v i r + h i (r+1)) :
    lineSum (fun i => h i (r+1)) n + v 0 r =
    lineSum (fun i => h i r) n + v n r := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [lineSum]
    have := square n
    omega

theorem anchored (h v : Nat → Nat → Int) (n k : Nat)
    (square : ∀ i r, h i r + v (i+1) r = v i r + h i (r+1))
    (cross : lineSum (fun i => h i 0) n ≠ 0)
    (empty : ∀ i, i < n → h i k = 0) :
    ∃ r, r < k ∧ (v 0 r ≠ 0 ∨ v n r ≠ 0) := by
  have same : ∀ m, (∀ r, r < m → v 0 r = 0 ∧ v n r = 0) →
      lineSum (fun i => h i m) n = lineSum (fun i => h i 0) n := by
    intro m
    induction m with
    | zero => intro; rfl
    | succ m ih =>
      intro ends
      have prev := ih (fun r hr => ends r (by omega))
      have eq := rowChange h v m n (fun i => square i m)
      have both := ends m (by omega)
      omega
  apply Classical.byContradiction
  intro no
  have ends : ∀ r, r < k → v 0 r = 0 ∧ v n r = 0 := by
    intro r hr
    constructor
    · exact Classical.byContradiction (fun hn => no ⟨r, hr, Or.inl hn⟩)
    · exact Classical.byContradiction (fun hn => no ⟨r, hr, Or.inr hn⟩)
  exact cross ((same k ends).symm.trans (zeroLine _ n empty))

theorem anchorChoices (s : Nat) : 3*(s+1) ≤ 324*2^s := by
  induction s with
  | zero => decide
  | succ s ih =>
    rw [Nat.pow_succ]
    omega

/- After using log(64) ≤ 6, log(5184) ≤ 12 and log β ≤ β/128:
   128*(β/8 - (72 + 6*β/128) - 3*12) is nonnegative.
   In this integer version b is a lower bound on β, or a numerator. -/
theorem budget (b denominator : Nat) (large : 2048*denominator ≤ b) :
    128*72*denominator + 6*b + 128*3*12*denominator ≤ 16*b := by
  omega

#print axioms anchored
#print axioms anchorChoices
#print axioms budget

/- A finite code tree. A vertex of integral mass w splits a budget among
   children, at most w in total. This proves the leaf bound after multiplying
   by a common denominator. It does not assume uniform depth or branching. -/
inductive CodeTree where
  | stop
  | fork (n : Nat) (child : Fin n → CodeTree)

def childMass {n : Nat} (a : Fin n → Nat) :=
  ((List.finRange n).map a).sum

theorem sumDom {ι : Type} (xs : List ι) (f g : ι → Nat)
    (le : ∀ i, f i ≤ g i) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons i is ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (le i) ih

def Admits : CodeTree → Nat → Nat → Prop
  | .stop, w, l => l = w
  | .fork n child, w, l =>
    ∃ a b : Fin n → Nat, childMass a ≤ w ∧ childMass b = l ∧
      ∀ i, Admits (child i) (a i) (b i)

theorem leafBudget (tree : CodeTree) {w l : Nat} (h : Admits tree w l) : l ≤ w := by
  induction tree generalizing w l with
  | stop => exact Nat.le_of_eq h
  | fork n child ih =>
    obtain ⟨a,b,small,rfl,ok⟩ := h
    exact Nat.le_trans (sumDom _ b a (fun i => ih i (ok i))) small

/- Divide by 4^n. The mass of all component sizes up to n is bounded
   by sum_{m=1}^n (1296/5184)^m. -/
def fourths : Nat → Nat
  | 0 => 0
  | n+1 => 4 * fourths n + 1

theorem stepBudget (n : Nat) : 2 * fourths n + 4^n ≤ 2 * 4^n := by
  have id : 3 * fourths n + 1 = 4^n := by
    induction n with
    | zero => decide
    | succ n ih =>
      rw [fourths, Nat.pow_succ]
      omega
  omega

theorem secondBudget (beta t : Nat) (large : 2048*t ≤ beta) :
    128*93*t + beta ≤ 8*beta := by omega

/- Integers in common units after clearing denominators. u = βN³,
   b = β E|B|, m = β EM, a = EM, k = cost. -/
theorem areaBudget (u b m a k : Nat) (paths : 8*u ≤ 3*b + 8*m)
    (cost : b ≤ 8*k + 18*m + 64*a) :
    8*u ≤ 24*k + 62*m + 192*a := by omega

theorem sparseFailure (u m a k t : Nat) (unit : 0 < t) (size : 2048*t ≤ u)
    (beta : 2048*a ≤ m) (few : 8*m ≤ u)
    (area : 8*u ≤ 24*k + 62*m + 192*a) : t < 100*k := by omega

theorem repairEnergy (b h : Nat) (pos : 0 < b)
    (test : 300*h ≤ 16*(63*100+36*100+1)*b) : h < 529*b := by omega

#print axioms leafBudget
#print axioms stepBudget
#print axioms secondBudget
#print axioms areaBudget
#print axioms sparseFailure
#print axioms repairEnergy

