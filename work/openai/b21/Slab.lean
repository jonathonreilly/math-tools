import Init

/- Relative truncation and optional electric sector tests.
   Positive kernel comparison and finite group character theory are inputs. -/
namespace Slab

def prod : List Rat → Rat
  | [] => 1
  | a :: l => a * prod l

def cost : List Rat → Rat
  | [] => 0
  | a :: l => (1-a) + cost l

theorem product_loss (l : List Rat) (h : ∀ x ∈ l, 0 ≤ x ∧ x ≤ 1) :
    0 ≤ prod l ∧ prod l ≤ 1 ∧ 1-prod l ≤ cost l := by
  induction l with
  | nil => simp only [prod, cost]; grind
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (by intro b hb; exact h b (List.mem_cons_of_mem a hb))
    have lo := Rat.mul_nonneg ha.1 hl.1
    have hi := Rat.mul_le_mul_of_nonneg_right ha.2 hl.1
    have rest := Rat.mul_nonneg (show 0 ≤ 1-a by grind) (show 0 ≤ 1-prod l by grind)
    simp only [prod, cost]
    grind

-- b is squared operator norm for the normalized polynomial kernel.
-- a is squared operator norm for the normalized exact kernel.
theorem kernel_loss (t a b : Rat) (ht : 0 ≤ t) (hb : 0 ≤ b) (hu : b ≤ 1)
    (h : (1-t)*(1-t)*b ≤ a) : 1-a ≤ 2*t + (1-b) := by
  have hm := Rat.mul_nonneg (Rat.mul_nonneg ht ht) hb
  have hn := Rat.mul_le_mul_of_nonneg_left hu ht
  grind

theorem polynomial_allocation (t w r : Rat)
    (ht : 24008*t ≤ 1) (hw : 12004*w ≤ 1) (hr : 12004*r ≤ 1) :
    6002*(2*t) + 9003*(w+r) ≤ 2 := by grind

theorem sector_allocation (d c w r : Rat)
    (hd : 24008*d ≤ 1) (hc : 24008*c ≤ 1) (hw : 12004*w ≤ 1)
    (hr : 12004*r ≤ 1) : 6002*(d+c) + 9003*(w+r) ≤ 2 := by grind

theorem signed_pair (a b : Rat) :
    2*(a*a + b*b) = (a+b)*(a+b) + (a-b)*(a-b) := by grind

#print axioms product_loss
#print axioms kernel_loss
#print axioms polynomial_allocation
#print axioms sector_allocation
#print axioms signed_pair
end Slab
