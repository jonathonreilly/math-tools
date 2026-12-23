import Std

-- Costs, scaled by any common unit, along the four successive doublings.
theorem axisBudget (b h₀ h₁ h₂ h₃ : Nat)
    (u₀ : 1500*h₀ ≤ b) (u₁ : 1500*h₁ ≤ b)
    (u₂ : 1500*h₂ ≤ b) (u₃ : 1500*h₃ ≤ b) :
    100*(8*h₀ + 4*h₁ + 2*h₂ + h₃) ≤ b := by omega

-- If (den - num)/den ≤ 1/1501 then (den - num)/num ≤ 1/1500.
theorem purityToCost (den num : Nat) (good : 1501*(den-num) ≤ den) :
    1500*(den-num) ≤ num := by omega

-- With one extra state of relative weight at least 1/(200*w-3)
-- the two-state impurity at threshold exceeds the cost allowance.
theorem sectorThreshold (w : Nat) (hw : 1 ≤ w) :
    (200*w-3+1)^2 < 100*w*(2*(200*w-3)) := by
  have h : 200*w = (200*w-3)+3 := by omega
  have e : 100*w*(2*(200*w-3)) =
      (200*w-3+1)^2 + (200*w-3) - 1 := by
    generalize he : 200*w-3 = t at *
    have h' : 100*w*(2*t) + 1 = (t+1)^2 + t := by grind
    omega
  omega

-- Matched tensor models. Write a^2 = 1/(16*n).
theorem matchedFloor (n : Nat) (hn : 1 ≤ n) :
    32*(16*n+1)^2 ≤ 289*(2*n*(16*n)) := by
  have h := Nat.mul_le_mul_left (32*32*n) hn
  have e : 289*(2*n*(16*n)) + (32*32*n + 32) =
      32*(16*n+1)^2 + 32*33*n*n := by grind
  have hh := Nat.mul_le_mul_left (32*n) hn
  have hsum : 32*33*n*n = 32*32*n*n+32*n*n := by grind
  omega

-- Discrete shell bound via a storage term. Prefix s = sum of earlier
-- entries discounted by 1/2 per step. The next prefix is (s+x)/2.
-- Integer form of x^2+2sx+2((s+x)/2)^2 ≤ 3x^2+2s^2.
theorem shellStep (s x : Int) :
    2*(x^2 + 2*s*x)+(s+x)^2 ≤ 6*x^2 + 4*s^2 := by
  have hh : 0 ≤ (s-x)*(s-x) := by
    rcases Int.le_total s x with h|h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  have eq : 2*(x^2 + 2*s*x)+(s+x)^2 + 3*((s-x)*(s-x)) =
      6*x^2 + 4*s^2 := by grind
  omega

#print axioms axisBudget
#print axioms purityToCost
#print axioms sectorThreshold
#print axioms matchedFloor
#print axioms shellStep
