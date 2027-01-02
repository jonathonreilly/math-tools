import Init

/- Finite spectral certificates written for common-denominator nonnegative
   integer numerators. No claim that Wilson eigenvalues are rational. -/
namespace Tail

def sqsum (l : List Nat) : Nat := (l.map (fun x => x*x)).sum

theorem boundedSum (l : List Nat) (m : Nat) (h : ∀ x ∈ l, x ≤ m) :
    sqsum l ≤ m * l.sum := by
  induction l with
  | nil => simp [sqsum]
  | cons x l ih =>
    have hx := h x (List.mem_cons_self ..)
    have hl := ih (fun t ht => h t (List.mem_cons_of_mem _ ht))
    rw [List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right x hx) hl

theorem lowerSum (l : List Nat) (m : Nat) (h : ∀ x ∈ l, m ≤ x) :
    l.length*m ≤ l.sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hx := h x (List.mem_cons_self ..)
    have hl := ih (fun t ht => h t (List.mem_cons_of_mem _ ht))
    rw [List.length_cons, Nat.succ_mul, List.sum_cons, Nat.add_comm]
    exact Nat.add_le_add hx hl

theorem productBound (a b : Nat) : 4*(a*b) ≤ (a+b)*(a+b) := by
  have aux (x y : Nat) (hle : x ≤ y) : 4*(x*y) ≤ (x+y)*(x+y) := by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hle
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm d x]
    omega
  rcases Nat.le_total a b with h | h
  · exact aux _ _ h
  · rw [Nat.mul_comm a b, Nat.add_comm a b]
    exact aux _ _ h

theorem omitted (front rest : List Nat) (m : Nat)
    (hf : ∀ x ∈ front, m ≤ x) (hr : ∀ x ∈ rest, x ≤ m) :
    4*front.length*sqsum rest ≤ (front.sum+rest.sum)*(front.sum+rest.sum) := by
  calc
    _ ≤ _ := Nat.mul_le_mul_left _ (boundedSum rest m hr)
    _ = 4*((front.length*m)*rest.sum) := by ac_rfl
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (lowerSum front m hf))
    _ ≤ _ := productBound _ _

theorem purity (a e w : Nat) (h : 3002*e ≤ a+e) (hw : a*a ≤ w) :
    1500*((a+e)*(a+e)) ≤ 1501*w := by
  have ht := Nat.mul_le_mul_right (a+e) h
  rw [Nat.mul_assoc] at ht
  have expand : (a+e)*(a+e) ≤ a*a+2*(e*(a+e)) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm a e]
    omega
  omega

theorem certificate (a w m : Nat) (front rest : List Nat)
    (hf : ∀ x ∈ front, m ≤ x) (hr : ∀ x ∈ rest, x ≤ m)
    (hk : 0 < front.length) (hw : a*a ≤ w)
    (budget : 3002*(4*front.length*sqsum front +
      (front.sum+rest.sum)*(front.sum+rest.sum)) ≤
      4*front.length*(a+(sqsum front+sqsum rest))) :
    1500*((a+(sqsum front+sqsum rest))*(a+(sqsum front+sqsum rest))) ≤ 1501*w := by
  apply purity _ _ _ _ hw
  apply Nat.le_of_mul_le_mul_left _ (Nat.mul_pos (by decide : 0 < 4) hk)
  rw [Nat.mul_left_comm, Nat.mul_add]
  exact Nat.le_trans (Nat.mul_le_mul_left _ (Nat.add_le_add_left
    (omitted front rest m hf hr) _)) budget

#print axioms omitted
#print axioms certificate
end Tail
