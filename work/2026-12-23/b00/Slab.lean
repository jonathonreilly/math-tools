import Std

/- Algebra for the two-face estimate. A mean can, for example, be
   averaging with rational probabilities over an arbitrary finite set.
   No differential inequality or identification of a Gibbs law is assumed proved. -/
namespace Slab

structure Mean (I : Type) where
  avg : (I → Rat) → Rat
  linear : ∀ (f g : I → Rat) (a b c : Rat),
    avg (fun i => a*f i + b*g i + c) = a*avg f + b*avg g + c
  squares : ∀ (f : I → Rat), 0 ≤ avg (fun i => f i * f i)

variable {I : Type} (m : Mean I)

theorem squareMean (f : I → Rat) :
    m.avg f * m.avg f ≤ m.avg (fun i => f i * f i) := by
  have eq : (fun i => (f i - m.avg f) * (f i - m.avg f)) =
      (fun i => 1 * (f i * f i) + (-2 * m.avg f) * f i + m.avg f * m.avg f) := by
    funext i
    grind
  have h := m.squares (fun i => f i - m.avg f)
  rw [eq, m.linear (fun i => f i * f i) f] at h
  grind

-- A is the affinity on independent rows. The analytic input is the
-- estimate on its mean deficit. The conclusion is the purity bound.
theorem purity (A : I → Rat) (b : Rat)
    (hu : 1 - m.avg A ≤ b) (hb : b ≤ 1) :
    (1-b)*(1-b) ≤ m.avg (fun i => A i * A i) := by
  have h := squareMean m A
  have h' := Rat.mul_nonneg (show 0 ≤ m.avg A - (1-b) by grind)
    (show 0 ≤ m.avg A + (1-b) by grind)
  grind

-- Here l and r are the two inner products on independent copies
-- of the separator. The left side is twice the mixed squared cost.
theorem twoSides (l r : I → Rat) :
    2*m.avg (fun i => l i * r i) ≤
      m.avg (fun i => l i * l i) + m.avg (fun i => r i * r i) := by
  have h := m.squares (fun i => l i - r i)
  let d := fun i => 1 * (l i * l i) + 1 * (r i * r i) + 0
  have eq : (fun i => (l i - r i)*(l i - r i)) =
      (fun i => 1 * d i + (-2) * (l i * r i) + 0) := by
    funext i
    dsimp [d]
    grind
  rw [eq, m.linear d (fun i => l i * r i)] at h
  dsimp [d] at h
  rw [m.linear (fun i => l i * l i) (fun i => r i * r i)] at h
  grind

-- If b ≤ 1/3001 and the log cost c obeys c(1-b) ≤ 2b,
-- its contribution is at most 1/1500.
theorem oneCost (b c : Rat) (hc : 0 ≤ c)
    (h : c*(1-b) ≤ 2*b) (hb : 3001*b ≤ 1) :
    1500*c ≤ 1 := by
  have w := Rat.mul_le_mul_of_nonneg_right hb hc
  grind

theorem fourCosts (a b c d : Rat) (ha : 1500*a ≤ 1)
    (hb : 1500*b ≤ 1) (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100 * (8*a + 4*b + 2*c + d) ≤ 1 := by
  grind

#print axioms squareMean
#print axioms purity
#print axioms twoSides
#print axioms oneCost
#print axioms fourCosts
end Slab
