/- Rational arithmetic for the regrouped word. Integrals and convolution
   over SU(2) are not formalized here. -/
namespace Blocks

theorem envelope (s t : Nat) :
    (t ≤ s → 108*s+2*t ≤ 110*s) ∧
    (s ≤ t → 108*s+2*t ≤ 110*t) := by omega

-- The low and high tails are bounded by 8 and 16 units of 2^-12.
theorem initial :
    100*(8+16) < 2^12 ∧ 165 = 55*3 ∧ 4*3 = 12 := by decide

-- Two densities between 99/100 and 101/100.
theorem comparison :
    100^2 - 99^2 ≤ 201 ∧ 101^2 - 100^2 ≤ 201 ∧
    25*(2500 + 201) < 7*10000 ∧
    2*101^4 ≤ 3*100^4 ∧
    8000*2*7^8 < 25^8 := by decide

-- Sum of the products of lengths in disjoint pairs.
def cost (ps : List (Nat × Nat)) := (ps.map fun p => p.1*p.2).sum
def size (ps : List (Nat × Nat)) := (ps.map fun p => p.1+p.2).sum

theorem pairBound (a b : Nat) : 4*(a*b) ≤ (a+b)^2 := by
  by_cases h : a ≤ b
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le h
    have e : (a+(a+c))^2 = 4*(a*(a+c)) + c^2 := by grind
    omega
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_ge h)
    have e : (b+c+b)^2 = 4*((b+c)*b) + c^2 := by grind
    omega

theorem allPairs (ps : List (Nat × Nat)) : 4*cost ps ≤ (size ps)^2 := by
  induction ps with
  | nil => decide
  | cons p ps ih =>
    have h := pairBound p.1 p.2
    have hc : cost (p :: ps) = p.1*p.2 + cost ps := by simp [cost]
    have hs : size (p :: ps) = p.1+p.2 + size ps := by simp [size]
    have e : (p.1+p.2+size ps)^2 =
        (p.1+p.2)^2 + (size ps)^2 + 2*(p.1+p.2)*size ps := by grind
    rw [hc, hs, Nat.mul_add 4, e]
    omega

#print axioms envelope
#print axioms initial
#print axioms comparison
#print axioms pairBound
#print axioms allPairs
end Blocks
