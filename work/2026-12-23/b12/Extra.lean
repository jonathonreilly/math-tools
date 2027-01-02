import Std

namespace Survey

-- AM-GM defect after extracting the common even power and setting
-- x,y to square roots of the two nonnegative eigenvalues.
theorem oddDefect {R : Type} [Lean.Grind.CommRing R] (w x y : R) :
    w*x^2 + w*y^2 - 2*w*(x*y) = w*(x-y)^2 := by
  grind

-- Finite paired sum, with the diagonal and both orders allowed in the list.
-- Each triple represents (common weight, root of first value, root of second).
def pairCost (a : Nat × Nat × Nat) : Nat := a.1*(a.2.1^2 + a.2.2^2)
def midCost (a : Nat × Nat × Nat) : Nat := 2*a.1*(a.2.1*a.2.2)
theorem oddSum (s : List (Nat × Nat × Nat)) :
    (s.map midCost).sum ≤ (s.map pairCost).sum := by
  induction s with
  | nil => exact Nat.le_refl _
  | cons a s ih =>
    rcases a with ⟨w,x,y⟩
    simp only [List.map_cons, List.sum_cons, midCost, pairCost]
    apply Nat.add_le_add _ ih
    have h : (2 : Int)*w*(x*y) ≤ w*(x^2+y^2) := by
      have hn : (0 : Int) ≤ (x - (y:Int))^2 := by
        rw [show (x - (y:Int))^2 = (x - (y:Int))*(x - (y:Int)) by grind]
        by_cases hxy : (y:Int) ≤ x
        · exact Int.mul_nonneg (by omega) (by omega)
        · rw [show (x - (y:Int))*(x - (y:Int)) =
                (y - (x:Int))*(y - (x:Int)) by grind]
          exact Int.mul_nonneg (by omega) (by omega)
      have hz := Int.mul_nonneg (Int.natCast_nonneg w) hn
      have he : (w:Int)*(x^2+y^2 : Int) - 2*w*(x*y) = w*(x - (y:Int))^2 := by
        grind
      exact Int.sub_nonneg.mp (he.symm ▸ hz)
    exact_mod_cast h

-- The two good plaquettes are closer than the mandatory displacement.
-- Work in arbitrary common units for their chord distances.
theorem noGoodSwap (left right displacement threshold : Nat)
    (h₁ : 4*left < threshold) (h₂ : 4*right < threshold)
    (h₃ : threshold ≤ 2*displacement) (h₄ : displacement ≤ left+right) :
    False := by omega

-- The two normalizers for a squared compression, before dividing.
theorem squareCost {R : Type} [Lean.Grind.CommRing R] (g p : R) :
    g*(p+g)+p*g = (p+g)^2 - p^2 := by grind

theorem directPrice : 6*(5^2-1)*32 = 9*2*16^2 := by decide
theorem halfStep : 16^2 = 2*128 ∧ 128*1500 = 192000 ∧ 2^3 = 8 := by decide
theorem firstResidual :
    (7*1000+20)*25 ≤ 9*20*999 ∧ 3000*9^8 ≤ 25^8 := by decide
theorem blockResidual :
    let q := 4^2*16^4
    q = 256*4^6 ∧ q = 16*(4^4*16^2) ∧
    (128*q + 2*5000*(28*256+70*16+28))*30^8 < 11^8*(5000*128*q) ∧
    (11*2000+30)*400 ≤ 147*30*1999 ∧ 3000*147^8 ≤ 400^8 := by decide
-- At D=2 and h=1 the respective masses are 1/3, 1/6.
-- The forward proposal is 1/2 and the reverse proposal is 1/3.
theorem boundaryFlow :
    (1/3 : Rat)*(1/2) = 1/6 ∧ (1/6 : Rat)*(1/3) = 1/18 ∧
    (1/3 : Rat)*(1/2) > (1/6 : Rat)*(1/3) ∧
    (1/3 : Rat)*(1/2)*(1/3) = (1/6 : Rat)*(1/3) := by decide +kernel

#print axioms oddDefect
#print axioms oddSum
#print axioms noGoodSwap
#print axioms squareCost
#print axioms directPrice
#print axioms halfStep
#print axioms firstResidual
#print axioms blockResidual
#print axioms boundaryFlow

end Survey
