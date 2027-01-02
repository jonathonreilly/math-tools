import Std

namespace Packing

-- The two branches encode subsets excluding or including the next plaquette.
inductive Coeff : Nat → Type
 | leaf (v : Rat) : Coeff 0
 | branch {n : Nat} (x y : Coeff n) : Coeff (n+1)

def energy : {n : Nat} → Coeff n → Rat
 | _, .leaf v => v * v
 | _, .branch x y => energy x + energy y

def test (d : Rat) : {n : Nat} → Coeff n → Rat
 | _, .leaf v => v
 | _, .branch x y => test d x + d * test d y

theorem nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hnn := Rat.mul_nonneg hn hn
    grind

theorem squares (a b d A B : Rat) (ha : a*a ≤ A) (hb : b*b ≤ B) :
    (a+d*b)*(a+d*b) ≤ (1+d*d)*(A+B) := by
  have h₁ := nonneg (b-d*a)
  have h₂ := nonneg d
  have h₃ := Rat.mul_le_mul_of_nonneg_left ha h₂
  have h₄ := Rat.mul_le_mul_of_nonneg_left hb h₂
  grind

theorem productBound (d : Rat) {n : Nat} (x : Coeff n) :
    test d x * test d x ≤ (1+d*d)^n * energy x := by
  induction x with
  | leaf v => simp [test, energy]
  | @branch n x y hx hy =>
    have h := squares _ _ d _ _ hx hy
    simp only [test, energy]
    rw [Rat.pow_succ]
    grind

theorem chord : (26/25:Rat)^2 * (65/64)^2 ≤ (15/16)*(17/16)^3 := by decide +kernel

theorem floorBound (n : Nat) (h : 5 ≤ n) : 2*n ≤ 5*(n/2) := by omega

theorem pack (m n : Nat) (hm : 5 ≤ m) (hn : 5 ≤ n) :
    m*n ≤ 9*((m/2)*(n/2)-1) := by
  have h := Nat.mul_le_mul (floorBound m hm) (floorBound n hn)
  have g := Nat.mul_le_mul hm hn
  have h' : 4*(m*n) ≤ 25*((m/2)*(n/2)) := by
    calc
      _ = (2*m)*(2*n) := by grind
      _ ≤ (5*(m/2))*(5*(n/2)) := h
      _ = _ := by grind
  omega

#print axioms productBound
#print axioms chord
#print axioms pack
end Packing
