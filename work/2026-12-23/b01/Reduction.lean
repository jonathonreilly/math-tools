import Std
namespace Reduction

theorem cyclotomic :
    (259^16 + 259^14 + 259^2 + 1) % 4021 =
    (259^10 + 259^8 + 259^6) % 4021 := by decide +kernel
theorem period : 259^60 % 4021 = 1 := by decide +kernel
theorem units : Nat.gcd 4021 360 = 1 ∧
    (List.range 4).all (fun j => (List.range j).all (fun k =>
      decide (360 % (j*j - k*k) = 0))) = true := by decide +kernel

#print axioms cyclotomic
#print axioms period
#print axioms units
end Reduction
