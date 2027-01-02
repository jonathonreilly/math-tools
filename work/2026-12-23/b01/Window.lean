import Std
open Std Lean Grind
namespace Window

-- f i is the correlation at 2^i times the base shift, divided by its zero-time value.
-- g i is a comparison sequence, usually exp (-m * s * 2^i).
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem quadratic {x b e g : R} (hg : 0 ≤ g) (hb : b ≤ g)
    (hc : b * g + e ≤ g * g) (hx : x * x ≤ b * x + e) : x ≤ g := by
  apply LinearOrder.le_of_not_lt
  intro h
  have h₁ : 0 < x - g := by grind
  have h₂ : 0 < x + g - b := by grind
  have hp := OrderedRing.mul_pos h₁ h₂
  have identity : (x-g)*(x+g-b) = x*x-b*x-(g*g-b*g) := by grind
  rw [identity] at hp
  grind

theorem descend (f g : Nat → R) (hg : ∀ i, 0 ≤ g i)
    (geom : ∀ i, g (i+1) = g i * g i) (k : Nat)
    (rp : ∀ i, i < k → f i * f i ≤ f (i+1)) (last : f k ≤ g k) :
    ∀ i, i ≤ k → f i ≤ g i := by
  induction k with
  | zero =>
    intro i hi
    have ei : i = 0 := by omega
    exact ei.symm ▸ last
  | succ k ih =>
    have hk : f k ≤ g k := by
      apply quadratic (b := 0) (e := g k * g k) (hg k) (hg k)
      · grind
      · have hs := rp k (by omega)
        rw [geom k] at last
        grind
    intro i hi
    by_cases ei : i = k+1
    · subst i
      exact last
    · exact ih (fun j hj => rp j (by omega)) hk i (by omega)

theorem twoTimes (f g : Nat → R) (hg : ∀ i, 0 ≤ g i)
    (geom : ∀ i, g (i+1) = g i * g i) (k : Nat)
    (rp : ∀ i, i ≤ k → f i * f i ≤ f (i+1))
    (b e : R) (hb : b ≤ g k) (budget : b * g k + e ≤ g k * g k)
    (window : f (k+1) ≤ b * f k + e) : ∀ i, i ≤ k → f i ≤ g i := by
  have hr := rp k (by omega)
  have last := quadratic (hg k) hb budget (x := f k) (by grind)
  exact descend f g hg geom k (fun j hj => rp j (by omega)) last

#print axioms quadratic
#print axioms descend
#print axioms twoTimes
end Window
