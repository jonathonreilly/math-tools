import Init

namespace Obstruction

def turn (i x : Fin 5) : Fin 5 := i+i-x

theorem reachable : ∀ i j k : Fin 5, i ≠ j →
    k = i ∨ k = turn j i ∨ k = turn i (turn j i) ∨
    k = turn j (turn i (turn j i)) ∨
    k = turn i (turn j (turn i (turn j i))) := by decide

-- A nonzero label in a column can meet at most one pairing rule.
theorem unique {α : Type} (z : α) (f : Fin 5 → α) (i j k : Fin 5)
    (hi : f i = z) (hfi : ∀ x, f (turn i x) = f x)
    (hfj : ∀ x, f (turn j x) = f x) (hk : f k ≠ z) : i = j := by
  by_cases hij : i = j
  · exact hij
  · exfalso
    apply hk
    rcases reachable i j k hij with h|h|h|h|h <;> simp only [h, hfi, hfj, hi]

open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def term (p q : R) := (1-p)^2*(1-q)^2

theorem loss (p q : R) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    1-2*p-2*q ≤ term p q := by
  have hs : 0 ≤ (p+q-p*q)^2 := OrderedRing.sq_nonneg
  have h := OrderedRing.mul_nonneg hp hq
  unfold term
  grind

-- Good sectors have at least one endpoint label zero, bad sectors
-- pay a singlet penalty. Clear denominators in the total weight.
theorem sector (u v good m p : R) (hu : 4*u ≤ m) (hv : 4*v ≤ m)
    (hg : good ≤ u+v) (hs : 4*p ≤ 4*good + (m-good)) :
    8*p ≤ 5*m := by grind

theorem five (a b c d e f g h i j : R)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e)
    (hf : 0 ≤ f) (hg : 0 ≤ g) (hh : 0 ≤ h) (hi : 0 ≤ i) (hj : 0 ≤ j)
    (top : 8*(a+b+c+d+e) ≤ 5) (other : 8*(f+g+h+i+j) ≤ 5) :
    5 ≤ 2*(term a f + term b g + term c h + term d i + term e j) := by
  have u := loss a f ha hf
  have v := loss b g hb hg
  have w := loss c h hc hh
  have x := loss d i hd hi
  have y := loss e j he hj
  grind

theorem weaker (raw B S : R) (hr : 0 ≤ raw)
    (comparison : 5*raw ≤ 2*B) (pass : 187625*B ≤ 128*S) :
    3002*raw ≤ S := by grind

#print axioms reachable
#print axioms unique
#print axioms loss
#print axioms sector
#print axioms five
#print axioms weaker
end Obstruction
