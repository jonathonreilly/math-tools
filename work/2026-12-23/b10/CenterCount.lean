import Init

/- The finite second-moment step, with arbitrary integer weights.
   A row is a Fourier sign vector together with its multiplicity.
   Entrywise control of off-diagonal correlations is a separate input. -/
namespace CenterCount

def acc {α : Type} (xs : List α) (g : α → Int) : Int :=
  xs.foldr (fun x v => g x + v) 0

def excess (xs : List Int) : Int := acc xs id
def pairs : List Int → Int
  | [] => 0
  | a :: xs => 2*a*excess xs + pairs xs

theorem expand (xs : List Int) (hs : ∀ a ∈ xs, a^2 = 1) :
    (excess xs)^2 = (xs.length : Int) + pairs xs := by
  induction xs with
  | nil => simp [excess, acc, pairs]
  | cons x xs ih =>
    have hx := hs x (by simp)
    have ht := ih (fun a ha => hs a (by simp [ha]))
    have hsum : excess (x::xs) = x + excess xs := rfl
    rw [hsum, pairs, List.length_cons, Int.natCast_add, Int.natCast_one]
    grind

structure Row where
  w : Int
  xs : List Int

def tail (t : Int) (r : Row) :=
  if t^2 ≤ (excess r.xs)^2 then r.w else 0

theorem tailEstimate (rows : List Row) (m : Nat) (t : Int)
    (ok : ∀ r ∈ rows, 0 ≤ r.w ∧ r.xs.length = m ∧ ∀ a ∈ r.xs, a^2 = 1) :
    t^2 * acc rows (tail t) ≤
      m * acc rows Row.w + acc rows (fun r => r.w * pairs r.xs) := by
  induction rows with
  | nil => simp [acc]
  | cons r rs ih =>
    obtain ⟨hw, hm, hs⟩ := ok r (by simp)
    have ht := ih (fun s h => ok s (by simp [h]))
    have he := expand r.xs hs
    rw [hm] at he
    have head : t^2 * tail t r ≤ (excess r.xs)^2 * r.w := by
      unfold tail
      split
      · exact Int.mul_le_mul_of_nonneg_right (by assumption) hw
      · rw [Int.mul_zero]
        exact Int.mul_nonneg (Int.sq_nonneg _) hw
    rw [he] at head
    have step (f : Row → Int) : acc (r::rs) f = f r + acc rs f := rfl
    rw [step, step, step]
    grind

#print axioms expand
#print axioms tailEstimate
end CenterCount
