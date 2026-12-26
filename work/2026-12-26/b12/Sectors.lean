import Std

/- Finite rational certificate in sector-purity.md.
Each list groups the unordered sector pairs with one given nonzero difference.
The tensor and Fourier identities giving the hypotheses are in the card. -/
namespace Sector

abbrev q := Rat

structure Pair where
  p : q
  t : q
  c : q

def good (u : Pair) : Prop := 0 ≤ u.t ∧ u.c ≤ u.p*u.t

def mass (us : List Pair) : q := (us.map Pair.t).sum
def cross (us : List Pair) : q :=
  (us.map fun u => 2*u.p*u.p).sum
def mix (us : List Pair) : q :=
  (us.map fun u => 2*(u.p*u.p+u.t*u.t-2*u.c)).sum

theorem square (a : q) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -a := by grind
    have h1 := Rat.mul_nonneg h' h'
    grind

theorem group (us : List Pair) (hu : ∀ u ∈ us, good u) :
    0 ≤ mass us ∧ cross us ≤ 2*mix us + (2*mass us)^2 := by
  induction us with
  | nil => simp [mass, cross, mix] <;> grind
  | cons u us ih =>
    simp only [List.forall_mem_cons] at hu
    obtain ⟨h0, hc⟩ := hu.1
    obtain ⟨hm, hd⟩ := ih hu.2
    have hp := Rat.mul_nonneg h0 hm
    have hsq := square (u.p-2*u.t)
    simp only [mass, cross, mix, List.map_cons, List.sum_cons] at *
    grind

def total (rows : List (List Pair)) (f : List Pair → q) := (rows.map f).sum

theorem aggregate (rows : List (List Pair))
    (h : ∀ row ∈ rows, ∀ u ∈ row, good u) :
    total rows cross ≤ 2*total rows mix + total rows (fun row => (2*mass row)^2) := by
  induction rows with
  | nil => simp [total] <;> grind
  | cons row rows ih =>
    simp only [List.forall_mem_cons] at h
    have h1 := (group row h.1).2
    have h2 := ih h.2
    simp only [total, List.map_cons, List.sum_cons] at *
    grind

theorem certificate (rows : List (List Pair))
    (h : ∀ row ∈ rows, ∀ u ∈ row, good u)
    (L D g s : q) (hd : 0 ≤ D)
    (hl : L = D + total rows cross)
    (hg : D + total rows mix ≤ g)
    (hs : s = total rows (fun row => (2*mass row)^2)) :
    L ≤ 2*g+s := by
  have ha := aggregate rows h
  grind

theorem sharpBudget (g s L : q) (h : L ≤ 2*g+s)
    (hb : 1600*(2*g+s) ≤ 1) : 1600*L ≤ 1 := by grind

#print axioms group
#print axioms aggregate
#print axioms certificate
#print axioms sharpBudget
end Sector
