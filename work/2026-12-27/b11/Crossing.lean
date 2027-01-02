import Std

/- A finite list of normalized eigenweights. No spectral, continuity or
   gauge-theoretic assumption is hidden in the arithmetic. -/
open Std Lean.Grind
namespace Crossing
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def mass : List R → R
  | [] => 0
  | a :: l => a + mass l

def sq : List R → R
  | [] => 0
  | a :: l => a^2 + sq l

def cube : List R → R
  | [] => 0
  | a :: l => a^3 + cube l

def pairs : List R → R
  | [] => 0
  | a :: l => a * mass l + pairs l

def triples : List R → R
  | [] => 0
  | a :: l => a * pairs l + triples l

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem second (l : List R) : mass l ^ 2 = sq l + 2 * pairs l := by
  induction l with
  | nil => simp only [mass, sq, pairs]; grind
  | cons a l ih => simp only [mass, sq, pairs]; grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem third (l : List R) :
    2 * cube l = 3 * mass l * sq l - mass l ^ 3 + 6 * triples l := by
  induction l with
  | nil => simp only [mass, cube, sq, triples]; grind
  | cons a l ih =>
    have hs := second l
    simp only [mass, cube, sq, triples]
    grind

theorem positive (l : List R) (h : ∀ x ∈ l, 0 ≤ x) :
    0 ≤ mass l ∧ 0 ≤ sq l ∧ 0 ≤ pairs l ∧ 0 ≤ triples l := by
  induction l with
  | nil => simp [mass, sq, pairs, triples]
  | cons a l ih =>
    obtain ⟨hm, hq, hp, ht⟩ := ih (by grind)
    have ha := h a (by simp)
    have h1 := OrderedRing.mul_nonneg ha hm
    have h2 := OrderedRing.mul_nonneg ha hp
    have h3 : 0 ≤ a^2 := OrderedRing.sq_nonneg
    simp only [mass, sq, pairs, triples]
    grind

theorem bounded (l : List R) (m : R) (h : ∀ x ∈ l, 0 ≤ x ∧ x ≤ m) :
    sq l ≤ m * mass l := by
  induction l with
  | nil => simp only [mass, sq]; grind
  | cons a l ih =>
    obtain ⟨ha, hb⟩ := h a (by simp)
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hb ha
    have h2 := ih (by grind)
    simp only [mass, sq]
    grind

-- A barrier at purity 2/3, written without division.
theorem barrier (l : List R) (hn : ∀ x ∈ l, 0 ≤ x)
    (hm : mass l = 1) (hq : 3 * sq l = 2) :
    2 * cube l = 1 + 6 * triples l ∧ 1 ≤ 2 * cube l := by
  have hi := third l
  have ht := (positive l hn).2.2.2
  rw [hm] at hi
  grind

-- If purity is at least 2/3, the remaining mass is small relative to the top.
theorem tail (a : R) (l : List R) (ha : 0 ≤ a)
    (hn : ∀ x ∈ l, 0 ≤ x ∧ x ≤ a)
    (hm : mass (a :: l) = 1) (hq : 2 ≤ 3 * sq (a :: l)) :
    100 * mass l ≤ 27 * a := by
  have hb := bounded (a :: l) a (by grind)
  rw [hm] at hb
  have hs := second l
  have hp := (positive l (by grind)).2.2.1
  simp only [mass, sq] at hm hq hb
  apply Classical.byContradiction
  intro hc
  have h1 : 0 ≤ 100 - 127 * a := by grind
  have h2 : 0 ≤ 127 * a - 27 := by grind
  have h3 := OrderedRing.mul_nonneg h1 h2
  have hh : mass l = 1 - a := by grind
  rw [hh] at hs
  have hprod : (100 - 127 * a) * (127 * a - 27) =
      16129 * (a - a^2) - 2700 := by grind
  rw [hprod] at h3
  have hpoly : (1 - a)^2 = 1 - 2 * a + a^2 := by grind
  rw [hpoly] at hs
  have hb1 : 6 * (a - a^2) ≤ 1 := by grind
  have hb2 : 2700 ≤ 16129 * (a - a^2) := by grind
  grind +verbose

#print axioms second
#print axioms third
#print axioms barrier
#print axioms tail
-- At purity 2/3, m is the probability weight in sectors without simple
-- states. If the second weight b is repeated then 2*b ≤ mass l.
-- Otherwise those sectors miss both leading weights.
theorem sector (a b m : R) (l : List R) (ha : 0 ≤ a)
    (hn : ∀ x ∈ l, 0 ≤ x ∧ x ≤ a)
    (hb : ∀ x ∈ l, x ≤ b) (hm : mass (a :: l) = 1)
    (hq : 3 * sq (a :: l) = 2)
    (hnm : 0 ≤ m) (hs1 : m ≤ mass l)
    (hs2 : 2 * b ≤ mass l ∨ m ≤ mass l - b) :
    m ≤ 27 * triples (a :: l) ∧
    1 + 2 * m ≤ 18 * cube (a :: l) - 8 := by
  have hu := tail a l ha hn hm (by grind)
  have hh := (barrier (a :: l) (by grind) hm hq).1
  have he := second l
  have htop := bounded l b (by grind)
  obtain ⟨hs, hsq, hp, ht⟩ := positive l (by grind)
  simp only [mass] at hm
  simp only [sq] at hq
  have hc : 0 ≤ 9 - 11 * a := by
    apply Classical.byContradiction
    intro hc
    have h1 : 0 ≤ 11 * a - 9 := by grind
    have h2 : 0 ≤ 11 * a + 9 := by grind
    have h3 := OrderedRing.mul_nonneg h1 h2
    grind
  have hprod : 4 ≤ 27 * (a * mass l) := by
    have h1 : 0 ≤ 11 * a - 2 := by grind
    have h2 := OrderedRing.mul_nonneg hc h1
    have h3 : mass l = 1 - a := by grind
    rw [h3]
    grind
  have hgap : 0 ≤ 2 * (mass l - b) - m := by grind
  have hg := OrderedRing.mul_nonneg hs hgap
  have h4 : 0 ≤ 4 * pairs l - mass l * m := by grind
  have h5 := OrderedRing.mul_nonneg ha h4
  have h6 := OrderedRing.mul_le_mul_of_nonneg_right hprod hnm
  simp only [triples] at hh ⊢
  grind

theorem budget : 30 * 27^7 * 100 < (100 : Nat)^7 := by decide
#print axioms sector
#print axioms budget

-- For the projected endpoint variant, in units of 1/400 the visible
-- tail is at most 108. The other mass is at most 254 with entries ≤ 127.
theorem projectedBudget :
    30 * 100 * (108^8 + 2 * 127^8) < (400 : Nat)^8 := by decide

-- A rectangle doubling at time u contributes with weight at least 8
-- on a path from the u cube to the 16u cube.
theorem reverseBudget :
    30 * (16^3 + 16^2 + 16 + 1) * 7^16 < 8 * 70 * (10 : Nat)^16 := by decide

#print axioms projectedBudget
#print axioms reverseBudget
end Crossing
