import Std
open Std Lean.Grind
namespace TraceBarrier
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/- Finite spectra, with repetitions. No assertion about any particular operator. -/
def mom (n : Nat) (p : List R) : R := (p.map (fun x => x ^ n)).sum

theorem sums (p : List R) (hp : ∀ x ∈ p, 0 ≤ x) :
    0 ≤ p.sum ∧ mom 2 p ≤ p.sum ^ 2 ∧
    3 * p.sum * mom 2 p ≤ p.sum ^ 3 + 2 * mom 3 p := by
  induction p with
  | nil => simp [mom]; grind
  | cons a p ih =>
    have ha := hp a (by simp)
    obtain ⟨hs, h2, h3⟩ := ih (fun x hx => hp x (by simp [hx]))
    have h := OrderedRing.mul_le_mul_of_nonneg_left h2 ha
    have hh := OrderedRing.mul_nonneg ha hs
    simp only [mom, List.map_cons, List.sum_cons] at h h2 h3 ⊢
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem identity (P Q : R) :
    8 * Q - 9 * P^2 = 4 * (1 - 3*P + 2*Q) - (3*P - 2)^2 := by grind

theorem barrier (P Q : R) (hm : 3 * P ≤ 1 + 2 * Q)
    (hc : 8 * Q < 9 * P ^ 2) : 3 * P ≠ 2 := by
  intro he
  have hh := identity P Q
  rw [he] at hh
  grind

theorem top (P a : R) (hP : 2 < 3 * P) (hmax : P ≤ a)
    (h2 : P ≤ a ^ 2 + (1 - a) ^ 2) : 11 * (1 - a) < 3 * a := by
  apply Classical.byContradiction
  intro h
  have ha : 0 ≤ 14*a - 3 := by grind
  have hb : 0 ≤ 11 - 14*a := by grind
  have hc := OrderedRing.mul_nonneg ha hb
  grind

theorem seventh (p : List R) (hp : ∀ x ∈ p, 0 ≤ x) :
    mom 7 p ≤ p.sum ^ 7 := by
  induction p with
  | nil => simp [mom]; grind
  | cons a p ih =>
    have ha := hp a (by simp)
    have ht : ∀ x ∈ p, 0 ≤ x := fun x hx => hp x (by simp [hx])
    have hs := (sums p ht).1
    specialize ih ht
    have h1 := OrderedRing.mul_nonneg ha hs
    have h2 := OrderedRing.mul_nonneg h1 ha
    have h3 := OrderedRing.mul_nonneg h2 ha
    have h4 := OrderedRing.mul_nonneg h3 ha
    have h5 := OrderedRing.mul_nonneg h4 ha
    have t2 := OrderedRing.mul_nonneg hs hs
    have t3 := OrderedRing.mul_nonneg t2 hs
    have t4 := OrderedRing.mul_nonneg t3 hs
    have t5 := OrderedRing.mul_nonneg t4 hs
    have c1 := OrderedRing.mul_nonneg h1 t5
    have c2 := OrderedRing.mul_nonneg h2 t4
    have c3 := OrderedRing.mul_nonneg h3 t3
    have c4 := OrderedRing.mul_nonneg h4 t2
    have c5 := OrderedRing.mul_nonneg h5 hs
    have c6 := OrderedRing.mul_nonneg h5 ha
    simp only [mom, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem budget : (8+4+2+1 : Nat) * 2 * 3^7 * 100 < 11^7 := by decide
#print axioms sums
#print axioms identity
#print axioms barrier
#print axioms top
#print axioms seventh
#print axioms budget
end TraceBarrier
