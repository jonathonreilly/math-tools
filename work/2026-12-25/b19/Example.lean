import Init

/- A positive two-state example. k is the number of copies of the
   original transverse volume, q = 4^(-8k), t = 1/3000.
   An upper bound for exp(V) is 2*(5/4)^(16k).
   All statements below have had denominators cleared. -/
namespace Example
def accepts (k : Nat) : Prop :=
  3000 * 3001 * 2 * 5^(16*k) ≤ (3000 + 4^(8*k))^2 * 4^(16*k)
instance (k : Nat) : Decidable (accepts k) := by unfold accepts; infer_instance

theorem largeInitial : 2*(4^16+1) < (5:Nat)^16 := by decide

theorem crudeTraceFails :
    (4:Nat)^24 < 3000*(5^16-4^16) := by decide

theorem fourPass : accepts 1 ∧ accepts 2 ∧ accepts 4 ∧ accepts 8 := by decide

-- Direct check after log(1+x) ≤ x and dropping the final log term.
theorem directBound : 1600 ≤ (4:Nat)^16 := by decide

#print axioms largeInitial
#print axioms crudeTraceFails
#print axioms fourPass
#print axioms directBound
end Example
