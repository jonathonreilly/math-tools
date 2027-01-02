import Std
/- H = (I+Pi)/2 on 512 equiprobable states.  At d = 10 the trace
   is Z/2^10 and at 2d it is Y/2^20.  The unnormalized weight on
   one half of the states is W/2^20. -/
namespace ManySlices
def Z : Nat := 2^10 + 511
def Y : Nat := 2^20 + 511
def W : Nat := 3^10 + 255*2^10

theorem comparison : 2*W*Z < Y*2^10 ∧ 2*Y < Z^2 ∧ Z^2 < 3*Y := by
  decide +kernel

#print axioms comparison
end ManySlices
