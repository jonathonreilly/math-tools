import Init

namespace BlockCost

-- Integer chord lengths after common scaling. The sign of an entry is irrelevant.
def total : List Int → Int
  | [] => 0
  | x :: xs => x + total xs

def cost : List Int → Int
  | [] => 0
  | x :: xs => x*x + cost xs

theorem step (k s q x : Int) (hk : 0 < k) (h : s*s ≤ k*q) :
    (x+s)*(x+s) ≤ (k+1)*(x*x+q) := by
  have a := Int.mul_nonneg (show 0 ≤ k+1 by omega) (show 0 ≤ k*q-s*s by omega)
  have sq (t : Int) : 0 ≤ t*t := by
    by_cases ht : 0 ≤ t
    · exact Int.mul_nonneg ht ht
    · have a' := Int.mul_nonneg (show 0 ≤ -t by omega) (show 0 ≤ -t by omega)
      grind
  have b := sq (s-k*x)
  have c := Int.add_nonneg a b
  have f : k*((x+s)*(x+s)) ≤ k*((k+1)*(x*x+q)) := by grind
  exact Int.le_of_mul_le_mul_left f hk

theorem squareCost (xs : List Int) :
    total xs * total xs ≤ (xs.length : Int) * cost xs := by
  induction xs with
  | nil => simp [total, cost]
  | cons x xs ih =>
    cases xs with
    | nil => simp [total, cost]
    | cons y ys =>
      rw [total, cost, List.length_cons, Int.natCast_add, Int.natCast_one]
      exact step _ _ _ x (by simp) ih

-- Four equal chord caps r give a bound of 8r² on half the squared chord.
theorem face (r : Int) : (4*r)*(4*r) = 2*(8*r*r) := by grind

#print axioms squareCost
#print axioms face
end BlockCost
