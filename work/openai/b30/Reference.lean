import Init
namespace Reference

-- Pairs (Gram entry, product of column norms) after clearing denominators.
def sq (l : List (Int × Int)) := (l.map fun p => p.1^2).sum
def cross (l : List (Int × Int)) := (l.map fun p => p.1*p.2).sum
def major (l : List (Int × Int)) := (l.map fun p => p.2^2).sum

theorem lower (l : List (Int × Int))
    (h : ∀ p ∈ l, 0 ≤ p.1 ∧ p.1 ≤ p.2) : sq l ≤ cross l := by
  induction l with
  | nil => simp [sq, cross]
  | cons p t ih =>
    have hp := h p (by simp)
    have old := ih (fun q hq => h q (by simp [hq]))
    have a := Int.mul_le_mul_of_nonneg_left hp.2 hp.1
    simp only [sq, cross, List.map_cons, List.sum_cons] at old ⊢
    grind

theorem square (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have t : 0 ≤ -x := by omega
    simpa only [Int.neg_mul_neg] using Int.mul_nonneg t t

theorem quadratic (l : List (Int × Int)) (a b : Int) :
    0 ≤ a*a*sq l - 2*a*b*cross l + b*b*major l := by
  induction l with
  | nil => simp [sq,cross,major]
  | cons p t ih =>
    have h := square (a*p.1 - b*p.2)
    simp only [sq,cross,major,List.map_cons,List.sum_cons] at ih ⊢
    grind

theorem upper (l : List (Int × Int)) (h : 0 < major l) :
    cross l ^ 2 ≤ sq l * major l := by
  have q := quadratic l (major l) (cross l)
  have a : major l * (cross l ^ 2) ≤ major l * (sq l * major l) := by grind
  by_cases fail : sq l * major l < cross l ^ 2
  · have t := Int.mul_lt_mul_of_pos_left fail h
    omega
  · omega

-- u and v are the affinity on an event and on its complement.
theorem event (u v a b : Int) (ha : u^2 ≤ a) (hb : v^2 ≤ b) :
    (u+v)^2 ≤ 2*(a+b) := by
  have h := square (u-v)
  grind

#print axioms lower
#print axioms upper
#print axioms event
end Reference
