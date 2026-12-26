import Init

/- Exact identities for normalized contrasts with denominators cleared.
   The probability and transfer statements are proved by hand in the notes. -/
namespace Stopping

theorem update (a b p q : Int) :
    (a*p-b*q)*(a+b)-(a-b)*(a*p+b*q) = 2*a*b*(p-q) := by grind

theorem total (a b : Int) :
    (a+b)^2-(a-b)^2 = 4*a*b := by grind

theorem centered (u v : Int) :
    (u-v)^2 = u^2-v^2-2*v*(u-v) := by grind

-- If x = u/z and sqrt(1-x²) = v/z, these are the two remainders.
theorem remainders (u v z : Int) (h : u^2+v^2=z^2) :
    u^2-z*(z-v) = v*(z-v) ∧ 2*z*(z-v)-u^2 = (z-v)^2 := by grind

theorem localCap (u v : Int) :
    32*v^3-27*(v-u)*(v+u)^2 = (3*u-v)^2*(3*u+5*v) := by grind

theorem odds : 17+15 = 16*(17-15) ∧ (15:Nat) < 17 := by decide +kernel
-- W ≤ 1/130 implies W/(225/289 - W) < 1/100.
theorem sufficient : 101*289 < (130*225:Nat) ∧
    15*130 ≤ (2000:Nat) := by decide +kernel
-- The commutator budget 27/8320 pays the conditional upper factor 64/27.
theorem axes : (64*130:Nat) = 8320 := by decide +kernel
-- The control's two-copy odds stay below 16 in both directions.
theorem control : 17^8 < 16*(15:Nat)^8 ∧ 2000*225 > 100*(289:Nat) := by decide +kernel

#print axioms update
#print axioms total
#print axioms centered
#print axioms remainders
#print axioms localCap
#print axioms odds
#print axioms sufficient
#print axioms axes
#print axioms control
end Stopping
