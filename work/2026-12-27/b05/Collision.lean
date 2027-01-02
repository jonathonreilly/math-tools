import Std

/- A row records p_i, tr(sigma_i^2), tr(sigma_i rho) and whether the
   outcome is counted. Include the unused outcome to complete the law.
   Hilbert space hypotheses are explicit. All arithmetic here is rational. -/
namespace Collision

structure Row where
  p : Rat
  u : Rat
  v : Rat
  take : Bool

def total (f : Row → Rat) : List Row → Rat
  | [] => 0
  | i::xs => f i + total f xs

def cost (i : Row) := if i.take then i.p*i.p*(1-i.u) else 0
def remn (i : Row) := i.p*(1-i.u)
def varc (b : Rat) (i : Row) := i.p*(i.u-2*i.v+b)

theorem decomposition (b : Rat) (xs : List Row) :
    total remn xs + total (varc b) xs =
    (1+b)*total Row.p xs - 2*total (fun i => i.p*i.v) xs := by
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih =>
    simp only [total, remn, varc] at *
    grind

def valid (m b : Rat) (i : Row) :=
  0 ≤ i.p ∧ i.u ≤ 1 ∧ 0 ≤ i.u-2*i.v+b ∧ (i.take = true → i.p ≤ m)

theorem summation (m b : Rat) (hm : 0 ≤ m) (xs : List Row)
    (h : ∀ i ∈ xs, valid m b i) :
    total cost xs ≤ m * total remn xs ∧ 0 ≤ total (varc b) xs := by
  induction xs with
  | nil => simp [total]
  | cons i xs ih =>
    obtain ⟨hp,hu,hv,ht⟩ := h i (by simp)
    obtain ⟨hc,hd⟩ := ih (fun j hj => h j (by simp [hj]))
    have hr : 0 ≤ remn i := Rat.mul_nonneg hp (by grind)
    have hw : 0 ≤ varc b i := Rat.mul_nonneg hp hv
    have ha : cost i ≤ m * remn i := by
      unfold cost
      split
      · have hl := Rat.mul_le_mul_of_nonneg_right (ht (by assumption)) hr
        unfold remn at *
        grind
      · exact Rat.mul_nonneg hm hr
    simp only [total]
    grind

theorem collision (xs : List Row) (m b : Rat) (hm : 0 ≤ m)
    (h : ∀ i ∈ xs, valid m b i)
    (norm : total Row.p xs = 1) (mean : total (fun i => i.p*i.v) xs = b) :
    total cost xs ≤ m * (1-b) := by
  have he := decomposition b xs
  rw [norm, mean] at he
  obtain ⟨hc,hd⟩ := summation m b hm xs h
  exact Rat.le_trans hc (Rat.mul_le_mul_of_nonneg_left (by grind) hm)

-- Budget on a single vertex in each of the four successive doublings.
theorem star (a b j : Rat) (ha : a ≤ 1/9) (hb : b ≤ 1)
    (low : (1-5/8)*(1-a)*(1-b) ≤ j) (high : j ≤ 1/4503) :
    1500*(1-b) ≤ b := by
  have h := Rat.mul_nonneg (show 0 ≤ 1/9-a by grind) (show 0 ≤ 1-b by grind)
  grind

#print axioms collision
#print axioms star
end Collision
