import Std

/- Finite algebra in the hand proof. No assumptions about real logs, groups or
   analysis are hidden in this file. A table stores two masses and one score.
   The first mass will be the baseline. The second is the new law. -/
namespace Seam

theorem haarFactor (l n : Int) :
    (l+n+1)*(l+n+2) - (l-n)*(l-n-1) = (n+1)*(4*l+2) := by
  grind

theorem casimirStep (l n : Nat) (hn : n ≤ l) :
    (l-n)*(l+n+2) + n*(n+2) = l*(l+2) := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hn
  rw [hk, Nat.add_sub_cancel_left]
  grind

theorem multiplierOrder (l n u v : Nat) (hn : n ≤ l) (hl : 0 < l)
    (h : u*(l*(l+2)) = v*((l-n)*(l+n+2))) : u ≤ v := by
  have h1 : u*(l*(l+2)) ≤ v*(l*(l+2)) := by
    rw [h]
    exact Nat.mul_le_mul_left _ (by rw [← casimirStep l n hn]; exact Nat.le_add_right _ _)
  exact Nat.le_of_mul_le_mul_right h1 (Nat.mul_pos hl (by omega))

structure Row where
  b : Rat
  p : Rat
  s : Rat

def base (rs : List Row) : Rat := (rs.map Row.b).sum
def alt (rs : List Row) : Rat := (rs.map Row.p).sum
def bscore (rs : List Row) : Rat := (rs.map (fun r => r.b*r.s)).sum
def pscore (rs : List Row) : Rat := (rs.map (fun r => r.p*r.s)).sum

def term (x y : Row) : Rat := (x.b*y.p-x.p*y.b)*(x.s-y.s)
def pairSum : List Row → Rat
  | [] => 0
  | x::xs => (xs.map (term x)).sum + pairSum xs

theorem rowFormula (x : Row) (rs : List Row) :
    (rs.map (term x)).sum =
      x.b*x.s*alt rs - x.p*x.s*base rs - x.b*pscore rs + x.p*bscore rs := by
  induction rs with
  | nil => simp [base, alt, pscore, bscore] <;> grind
  | cons y ys ih =>
    rw [List.map_cons, List.sum_cons, ih]
    simp only [base, alt, pscore, bscore, term, List.map_cons, List.sum_cons]
    grind

theorem pairFormula (rs : List Row) :
    pairSum rs = bscore rs * alt rs - pscore rs * base rs := by
  induction rs with
  | nil => simp [pairSum, base, alt, pscore, bscore] <;> grind
  | cons y ys ih =>
    rw [pairSum, rowFormula, ih]
    simp only [base, alt, pscore, bscore, List.map_cons, List.sum_cons]
    grind

theorem pairBound (rs : List Row)
    (h : rs.Pairwise (fun x y => x.p*y.b ≤ x.b*y.p ∧ y.s ≤ x.s)) :
    0 ≤ pairSum rs := by
  induction rs with
  | nil => exact Rat.le_refl
  | cons x xs ih =>
    rw [List.pairwise_cons] at h
    rw [pairSum]
    apply Rat.add_nonneg _ (ih h.2)
    have hx := h.1
    clear h ih
    induction xs with
    | nil => simp
    | cons y ys hys =>
      rw [List.map_cons, List.sum_cons]
      have hp := hx y (by simp)
      have hx1 : 0 ≤ x.b*y.p-x.p*y.b := by grind
      have hx2 : 0 ≤ x.s-y.s := by grind
      exact Rat.add_nonneg (Rat.mul_nonneg hx1 hx2)
        (hys (fun z hz => hx z (by simp [hz])))

theorem scoreOrder (rs : List Row)
    (hb : base rs = 1) (hp : alt rs = 1)
    (h : rs.Pairwise (fun x y => x.p*y.b ≤ x.b*y.p ∧ y.s ≤ x.s)) :
    pscore rs ≤ bscore rs := by
  have hh := pairBound rs h
  rw [pairFormula,hb,hp] at hh
  grind

theorem poissonSquare (beta x : Rat) :
    (beta*(1+x)-2*beta)^2 = (beta*(1-x))^2 := by grind

theorem budget (beta k a b : Rat) (ha : 16*beta*(a*a) ≤ 15*k)
    (hb : 16*beta*(b*b) ≤ 15*k) (hp : 0 ≤ beta) :
    4*beta*((a+b)*(a+b)) ≤ 15*k := by
  have hs : 0 ≤ (a-b)*(a-b) := by
    by_cases h : 0 ≤ a-b
    · exact Rat.mul_nonneg h h
    · have hp' : 0 ≤ b-a := by grind
      have ht := Rat.mul_nonneg hp' hp'
      grind
  have hh := Rat.mul_nonneg hp hs
  grind

end Seam
#print axioms Seam.haarFactor
#print axioms Seam.casimirStep
#print axioms Seam.multiplierOrder
#print axioms Seam.scoreOrder
#print axioms Seam.poissonSquare
#print axioms Seam.budget
