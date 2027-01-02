import Init

/- The local probability numerators are 2,1 over 3. Each coefficient
   has denominator 4, and the squared projection loss has denominator 2.
   The recursions sum both branches at every site, without sampling. -/
namespace Thinning

structure Site where
  good : Bool
  excepted : Bool

def wt (s : Site) (take : Bool) : Nat :=
  if s.excepted then (if take then 0 else 6)
  else if s.good then (if take then 6 else 3) else 4

def loss (s : Site) (take : Bool) : Nat :=
  if s.good && take then 1 else 2

def first (s : Site) : Nat := 2 * wt s false + wt s true

def second (s : Site) : Nat :=
  2 * loss s false * (wt s false)^2 + loss s true * (wt s true)^2

def total (localTerm : Site → Nat) : List Site → Nat
  | [] => 1
  | s :: l => localTerm s * total localTerm l

def count (flag : Site → Bool) : List Site → Nat
  | [] => 0
  | s :: l => (flag s).toNat + count flag l

theorem unbiased (l : List Site) : total first l = 12^l.length := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    have h : first s = 12 := by
      rcases s with ⟨_ | _, _ | _⟩ <;> decide
    rw [total, h, ih, List.length_cons, Nat.pow_succ, Nat.mul_comm]

theorem site (s : Site) :
    second s * 4^s.good.toNat ≤ 96 * 3^s.good.toNat * 2^s.excepted.toNat := by
  rcases s with ⟨_ | _, _ | _⟩ <;> decide

theorem moment (l : List Site) :
    total second l * 4^(count Site.good l) ≤
      96^l.length * 3^(count Site.good l) * 2^(count Site.excepted l) := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons s l ih =>
    simp only [total, count, Nat.pow_add, List.length_cons, Nat.pow_succ]
    apply Nat.le_trans (m := (second s * 4^s.good.toNat) *
        (total second l * 4^count Site.good l))
    · exact Nat.le_of_eq (by ac_rfl)
    apply Nat.le_trans (Nat.mul_le_mul (site s) ih)
    exact Nat.le_of_eq (by ac_rfl)

theorem budget (g e r : Nat) (hg : 3*r ≤ g) (he : e ≤ r) :
    3^g * 2^e * 32^r ≤ 4^g * 27^r := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hg
  have t : 2^e ≤ 2^r := Nat.pow_le_pow_right (by decide) he
  have u : 3^d ≤ 4^d := Nat.pow_le_pow_left (by decide) d
  rw [Nat.pow_add, Nat.pow_add, Nat.pow_mul, Nat.pow_mul]
  apply Nat.le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul
    (Nat.mul_le_mul_left _ u) t))
  apply Nat.le_of_eq
  calc
    _ = ((3^3)^r * (2^r * 32^r)) * 4^d := by ac_rfl
    _ = ((4^3)^r * 4^d) * 27^r := by
      rw [← Nat.mul_pow]
      change (27^r * 64^r) * 4^d = (64^r * 4^d) * 27^r
      ac_rfl

theorem three_per_exception (l : List Site) (r : Nat)
    (hg : 3*r ≤ count Site.good l) (he : count Site.excepted l ≤ r) :
    total second l * 32^r ≤ 96^l.length * 27^r := by
  apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (by decide) :
    0 < 4^count Site.good l)
  calc
    _ = (total second l * 4^count Site.good l) * 32^r := by ac_rfl
    _ ≤ _ := Nat.mul_le_mul_right _ (moment l)
    _ = 96^l.length * (3^count Site.good l * 2^count Site.excepted l * 32^r) := by ac_rfl
    _ ≤ _ := Nat.mul_le_mul_left _ (budget _ _ _ hg he)
    _ = _ := by ac_rfl

#print axioms unbiased
#print axioms three_per_exception
end Thinning
