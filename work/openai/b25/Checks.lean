import Std

/- Arithmetic used in the digit cost and equality example. -/
namespace Bits

theorem doubleDegree (n : Nat) : 2*n ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    cases n with
    | zero => decide
    | succ n => omega

def cost : Nat → Nat
  | 0 => 0
  | m+1 => cost m + 2^m

theorem costExact (m : Nat) : cost m + 1 = 2^m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [cost, Nat.pow_succ]
    omega

theorem block (w m : Nat) (h : w < 2^m) (hd : 2^(m+1) ∣ 2*w) : w = 0 := by
  rw [Nat.pow_succ] at hd
  apply Classical.byContradiction
  intro hn
  have hw : 0 < 2*w := by omega
  have := Nat.le_of_dvd hw hd
  omega

end Bits

open Std Lean.Grind Lean.Grind.OrderedRing Lean.Grind.Field.IsOrdered
namespace Trial

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/- Cell-wise estimate after Jensen. R2 is the squared radius, X and Z
   are second moments, W is the expected inner product. A is the total
   endpoint expectation of the nonnegative radial test in this cell.
   C is its midpoint expectation weighted by the geometric mean. -/
theorem cell (a b g R2 X Z W A C K D : R)
    (hg : 0 < g) (hg2 : g^2 = a*b) (ham : 2*g ≤ a+b)
    (ha : A = a*(R2-X)+b*(R2-Z)) (hapos : 0 ≤ A)
    (hc : 4*C = g*(4*R2-X-Z-2*W))
    (hj : K*g ≤ a^2*X + b^2*Z - 2*a*b*W)
    (hd : D*g = (a-b)^2*R2) : K+2*A ≤ D+4*C := by
  have gap := mul_le_mul_of_nonneg_right ham hapos
  have hcg : 4*C*g = a*b*(4*R2-X-Z-2*W) := by
    rw [hc, ← hg2]
    grind
  have he : a^2*X + b^2*Z - 2*a*b*W + (a+b)*A =
      (a-b)^2*R2 + a*b*(4*R2-X-Z-2*W) := by rw [ha]; grind
  apply (mul_le_mul_iff_of_pos_right hg).mp
  grind

def cells {ι : Type} (x : ι → R) : List ι → R
  | [] => 0
  | i::is => x i + cells x is

theorem aggregate {ι : Type} (K D A C : ι → R) (ids : List ι)
    (h : ∀ i, K i + 2*A i ≤ D i + 4*C i)
    (hmid : 2*cells C ids ≤ cells A ids) : cells K ids ≤ cells D ids := by
  have hu : ∀ l : List ι, cells K l + 2*cells A l ≤ cells D l + 4*cells C l := by
    intro l
    induction l with
    | nil => simp only [cells]; grind
    | cons i is ih =>
      simp only [cells]
      have hi := h i
      grind
  have := hu ids
  grind

/- Elementary tail inequalities for a finite spectrum. -/
def moment (k : Nat) : List R → R
  | [] => 0
  | x::xs => x^k + moment k xs

theorem tail (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ moment 1 xs ∧ moment 2 xs ≤ (moment 1 xs)^2 ∧
    (moment 2 xs)^2 ≤ moment 1 xs * moment 3 xs ∧
    ∀ y : R, 0 ≤ moment 3 xs - 2*y*moment 2 xs + y^2*moment 1 xs := by
  induction xs with
  | nil =>
    simp only [moment]
    grind
  | cons x xs ih =>
    have hx := h x (by simp)
    obtain ⟨ha, hb, hc, hv⟩ := ih (by intro y hy; exact h y (by simp [hy]))
    simp only [moment]
    refine ⟨?_, ?_, ?_, ?_⟩
    · grind
    · have := mul_nonneg hx ha
      grind
    · have := mul_nonneg hx (hv x)
      grind
    · intro y
      have := mul_nonneg hx (sq_nonneg (a := x-y))
      have h0 := hv y
      grind

theorem tailInputs (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x)
    (p m s : R) (ha : moment 1 xs = 1-p) (hb : moment 2 xs = m-p^2)
    (hc : moment 3 xs = s-p^3) :
    m ≤ p^2 + (1-p)^2 ∧ (m-p^2)^2 ≤ (1-p)*(s-p^3) := by
  obtain ⟨_, h1, h2, _⟩ := tail xs h
  rw [hb, ha] at h1
  rw [hb, ha, hc] at h2
  grind

/- p is the top normalized weight. m and s are the second and third
   power sums. q is the new top weight, r the one-step chi-square cost. -/
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem varianceIdentity (p m s : R) :
    p*(1-p)*(s-m^2) - p^2*(p-m)^2 =
      p*((1-p)*(s-p^3)-(m-p^2)^2) := by grind

theorem costLower (p q m s r : R) (hp : 0 < p) (hm : 0 < m)
    (hq : q*m = p^2) (hr : r*m^2 = s-m^2)
    (hcs : (m-p^2)^2 ≤ (1-p)*(s-p^3)) :
    (q-p)^2 ≤ p*(1-p)*r := by
  have hn : 0 ≤ (1-p)*(s-p^3)-(m-p^2)^2 := by grind
  have ha := mul_nonneg (Preorder.le_of_lt hp) hn
  have hb := varianceIdentity p m s
  have eq : (p*(1-p)*r - (q-p)^2)*m^2 =
      p*(1-p)*(s-m^2) - p^2*(p-m)^2 := by
    have aux : (q-p)*m = p*(p-m) := by grind
    have e : (p*(1-p)*r - (q-p)^2)*m^2 =
        p*(1-p)*(r*m^2) - ((q-p)*m)^2 := by grind
    rw [e, hr, aux]
    grind
  apply (mul_le_mul_iff_of_pos_right (mul_pos hm hm)).mp
  grind

theorem drift (p q m r : R) (hp : 0 < p) (hp' : p < 1) (hpq : p ≤ q)
    (hq : q*m = p^2) (ht : m ≤ p^2+(1-p)^2)
    (hc : (q-p)^2 ≤ p*(1-p)*r) : (q-p)*(2*q-1) ≤ r := by
  have eq : q-p - p*(1-p)*(2*q-1) = q*(p^2+(1-p)^2-m) := by grind
  have a := mul_nonneg (show 0 ≤ q by grind) (show 0 ≤ p^2+(1-p)^2-m by grind)
  have b : p*(1-p)*(2*q-1) ≤ q-p := by grind
  have c := mul_le_mul_of_nonneg_left b (show 0 ≤ q-p by grind)
  apply (mul_le_mul_iff_of_pos_left (mul_pos hp (show 0 < 1-p by grind))).mp
  grind

/- Four times the clipped top-weight variance. -/
def potential (p : R) [Decidable (1 ≤ 2*p)] : R :=
  if 1 ≤ 2*p then 4*p*(1-p) else 1

section Clipping
variable [DecidableLE R]

theorem step (p q r : R) (hpq : p ≤ q) (hr : 0 ≤ r)
    (hd : (q-p)*(2*q-1) ≤ r) :
    potential p ≤ 4*r + potential q := by
  have h := sq_nonneg (a := q-p)
  have h' := sq_nonneg (a := 2*q-1)
  unfold potential
  split <;> split
  · grind
  · grind
  · have u := mul_nonneg (show 0 ≤ 1-2*p by grind) (show 0 ≤ 2*q-1 by grind)
    grind
  · grind

def total (r : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => total r n + r n

theorem telescope (p r : Nat → R) (n : Nat)
    (hp : ∀ i, p i ≤ p (i+1)) (hr : ∀ i, 0 ≤ r i)
    (hd : ∀ i, (p (i+1)-p i)*(2*p (i+1)-1) ≤ r i) :
    potential (p 0) ≤ 4*total r n + potential (p n) := by
  induction n with
  | zero => rw [total]; grind
  | succ n ih =>
    rw [total]
    have h := step (p n) (p (n+1)) (r n) (hp n) (hr n) (hd n)
    grind

theorem threshold (p : R) (h : 3001^2 * potential p ≤ 4*3000) :
    3000 ≤ 3001*p := by
  unfold potential at h
  split at h
  · apply Classical.byContradiction
    intro bad
    have u := mul_pos (show 0 < 3000-3001*p by grind) (show 0 < 3001*p-1 by grind)
    grind
  · grind

theorem certify (p m s r : Nat → R)
    (hp : ∀ i, 0 < p i) (hone : ∀ i, p i ≤ 1)
    (hm : ∀ i, 0 < m i) (ht : ∀ i, m i ≤ p i^2 + (1-p i)^2)
    (hq : ∀ i, p (i+1)*m i = p i^2) (hr : ∀ i, 0 ≤ r i)
    (hrm : ∀ i, r i * m i^2 = s i - m i^2)
    (hcs : ∀ i, (m i-p i^2)^2 ≤ (1-p i)*(s i-p i^3))
    (hpq : ∀ i, p i ≤ p (i+1))
    (hsmall : ∀ n, 3001^2 * total r n ≤ 3000)
    (hterminal : ∀ ε : R, 0 < ε → ∃ n, potential (p n) < ε) :
    3000 ≤ 3001 * p 0 := by
  have hd : ∀ i, (p (i+1)-p i)*(2*p (i+1)-1) ≤ r i := by
    intro i
    by_cases h : p i < 1
    · exact drift _ _ _ _ (hp i) h (hpq i) (hq i) (ht i)
        (costLower _ _ _ _ _ (hp i) (hm i) (hq i) (hrm i) (hcs i))
    · have hs := hpq i
      have he := hone (i+1)
      have hn := hr i
      have hz : p (i+1)-p i = 0 := by grind
      rw [hz]
      grind
  apply threshold
  apply Classical.byContradiction
  intro hbad
  have hpos : 0 < 3001^2 * potential (p 0) - 4 * 3000 := by grind
  have hn : (0 : R) < 3001^2 := by grind
  let ε := (3001^2 * potential (p 0) - 4*3000) * (3001^2 : R)⁻¹
  have hε := mul_pos hpos (inv_pos_iff.mpr hn)
  have he : ε * 3001^2 = 3001^2 * potential (p 0) - 4*3000 := by
    unfold ε
    rw [Semiring.mul_assoc, Field.inv_mul_cancel (Preorder.ne_of_gt hn), Semiring.mul_one]
  obtain ⟨n, h⟩ := hterminal ε hε
  have a := telescope p r n hpq hr hd
  have b := mul_le_mul_of_nonneg_right a (Preorder.le_of_lt hn)
  have c := mul_lt_mul_of_pos_right h hn
  have w := hsmall n
  grind
end Clipping

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem rectangles (a b c d e : R) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by grind

theorem budget (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a + 4*b + 2*c + d) ≤ 1 := by grind

theorem terminalBudget (p h : R) (hp : 3000 ≤ 3001*p) (hh : h*p ≤ 2*(1-p)) :
    1500*h ≤ 1 := by
  have hpos : 0 < p := by grind
  apply (mul_le_mul_iff_of_pos_right hpos).mp
  grind

section Identities
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem twoState (x : R) :
    (1+x)*(1+x^3)-(1+x^2)^2 = x*(1-x)^2 := by grind

theorem rowSplit (a b u : R) :
    a^2 + b^2 - 2*a*b*u = (a-b)^2 + a*b*(2-2*u) := by grind

theorem angular (A B c s : R) :
    (A*s+B*c)*(A*c+B*s)-A*B*(c+s)^2 = s*c*(A-B)^2 := by grind

end Identities
end Trial

#print axioms Bits.doubleDegree
#print axioms Bits.costExact
#print axioms Bits.block
#print axioms Trial.cell
#print axioms Trial.aggregate
#print axioms Trial.tailInputs
#print axioms Trial.costLower
#print axioms Trial.drift
#print axioms Trial.telescope
#print axioms Trial.threshold
#print axioms Trial.certify
#print axioms Trial.rectangles
#print axioms Trial.terminalBudget
#print axioms Trial.budget
#print axioms Trial.twoState
#print axioms Trial.rowSplit
#print axioms Trial.angular

