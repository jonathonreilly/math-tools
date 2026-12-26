import Std

/- Exact rational and ordered-field checks only. No claim about the existence
   of any Wilson switching process or about continuum reconstruction. -/
namespace Reading

theorem capMargin : (32000 + 250) * 20090 ≤ (81 : Nat) * 32000 * 250 := by decide +kernel

theorem haarSign (a b : Rat) (norm : a + b = 1/2) (mix : 4*a = 2*a + 4*b) :
    -b = -1/6 := by grind

theorem step (p q hit err late : Rat) (cover : p/250 ≤ hit + err)
    (loss : q + hit ≤ p + late) (budget : err + late ≤ 1/3000000) :
    q ≤ (249/250)*p + 1/3000000 := by grind

theorem telescope (p : Nat → Rat) (start : p 0 ≤ 1)
    (h : ∀ i, p (i+1) ≤ (249/250)*p i + 1/3000000) (n : Nat) :
    p n ≤ (249/250 : Rat)^n + 1/12000 := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have hn := h n
    rw [Rat.pow_succ]
    grind

theorem chunk : 2 * 249^250 ≤ (250 : Nat)^250 := by decide +kernel

theorem price : 3020 * (12000 + 2^12) ≤ (12000 : Nat) * 2^12 := by decide +kernel

theorem seedPrice : 2 * (8 + 4 + 2 + 1) * 100 ≤ (3020 : Nat) - 2 := by decide +kernel
theorem numericalEnvelope : 3020 * (12000 * 249^3000 + 250^3000) ≤ (12000 : Nat) * 250^3000 := by
  decide +kernel

#print axioms capMargin
#print axioms haarSign
#print axioms step
#print axioms telescope
#print axioms chunk
#print axioms price
#print axioms seedPrice
#print axioms numericalEnvelope
end Reading
