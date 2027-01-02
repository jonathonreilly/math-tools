import Init

open Lean.Grind Std
variable {Ω R : Type} [CommRing R]
def word (shift : Nat → Ω → Ω) (f : Ω → R) : Nat → Ω → R
  | 0 => f
  | k+1 => fun x => word shift f k x * word shift f k (shift k x)

def squarings (f : Ω → R) : Nat → Ω → R
  | 0 => f
  | k+1 => squarings (fun x => (f x)^2) k

theorem wordSquare (shift : Nat → Ω → Ω) (f : Ω → R) (k : Nat) (x : Ω) :
    (word shift f k x)^2 = word shift (fun y => (f y)^2) k x := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    simp only [word]
    rw [← ih x, ← ih (shift k x)]
    grind

variable [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- f is the multiplier at the root of a cycle.
-- L is integration against the nonnegative absolute trace weights.
-- shift k rotates a cycle by 2^k places.
theorem dyadicCycle (shift : Nat → Ω → Ω) (L : (Ω → R) → R)
    (mono : ∀ f g, (∀ x, f x ≤ g x) → L f ≤ L g)
    (add : ∀ f g, L (fun x => f x + g x) = L f + L g)
    (rot : ∀ k f, L (fun x => f (shift k x)) = L f)
    (k : Nat) (f : Ω → R) :
    L (word shift f k) ≤ L (squarings f k) := by
  induction k generalizing f with
  | zero => exact le_refl _
  | succ k ih =>
    let g := word shift f (k+1)
    let h := word shift (fun x => (f x)^2) k
    have point : ∀ x, g x + g x ≤ h x + h (shift k x) := by
      intro x
      dsimp only [g,h]
      rw [← wordSquare, ← wordSquare]
      simp only [word]
      have sq : 0 ≤ (word shift f k x - word shift f k (shift k x))^2 :=
        OrderedRing.sq_nonneg
      grind
    have u := mono (fun x => g x + g x) (fun x => h x + h (shift k x)) point
    rw [add g g, add h (fun x => h (shift k x)), rot k h] at u
    have v : L g ≤ L h := by grind
    have w : L h ≤ L (squarings f (k+1)) := ih (fun x => (f x)^2)
    exact le_trans v w

#print axioms wordSquare
#print axioms dyadicCycle
