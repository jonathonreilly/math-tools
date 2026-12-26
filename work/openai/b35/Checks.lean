import Init

/- Small certificates for the transfer tests. No analytic axioms are introduced.
   The first lemma uses left cancellation instead of requiring inverses. -/
namespace Scan

theorem orderedSquare {G : Type} (mul : G → G → G)
    (assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z))
    (cancelL : ∀ x y z, mul x y = mul x z → y = z)
    (cancelR : ∀ x y z, mul y x = mul z x → y = z)
    (a b c d a' b' c' d' z h : G)
    (ha : a' = mul a z) (hb : b = mul h c)
    (ab : mul a b = mul a' b') (ac : mul a c = mul a' c')
    (cd : mul c d = mul c' d') :
    (mul b d = mul b' d') ↔ mul z h = mul h z := by
  rw [ha, assoc] at ab ac
  have eb := cancelL _ _ _ ab
  have ec := cancelL _ _ _ ac
  have bd : mul b d = mul (mul h c') d' := by
    rw [hb, assoc, cd, assoc]
  rw [bd]
  constructor
  · intro heq
    have ep := cancelR _ _ _ heq
    apply cancelR c'
    rw [assoc, assoc, ep, ← ec, ← eb, hb]
  · intro comm
    have ep : mul h c' = b' := by
      apply cancelL z
      rw [← assoc, comm, assoc, ← ec, ← eb, hb]
    rw [ep]

-- A gate accepts only mass dominated by each of two probability weights.
-- The functions u,v are nonnegative losses at the two ends of the move.
-- At non-small rotations one of these losses reaches the threshold.
theorem pointwiseOverlap (p q w u v t : Rat)
    (hp : 0 ≤ p) (hq : 0 ≤ q) (hw : 0 ≤ w) (hwp : w ≤ p) (hwq : w ≤ q)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (big : t ≤ u ∨ t ≤ v) :
    t * w ≤ p * u + q * v := by
  rcases big with left | right
  · calc
      t * w ≤ u * w := Rat.mul_le_mul_of_nonneg_right left hw
      _ ≤ p * u := by rw [Rat.mul_comm u w]; exact Rat.mul_le_mul_of_nonneg_right hwp hu
      _ ≤ p * u + q * v := by
        have le := Rat.add_le_add_left (c := p * u) |>.mpr (Rat.mul_nonneg hq hv)
        rwa [Rat.add_zero] at le
  · calc
      t * w ≤ v * w := Rat.mul_le_mul_of_nonneg_right right hw
      _ ≤ q * v := by rw [Rat.mul_comm v w]; exact Rat.mul_le_mul_of_nonneg_right hwq hv
      _ ≤ p * u + q * v := by
        have le := Rat.add_le_add_right (c := q * v) |>.mpr (Rat.mul_nonneg hp hu)
        rwa [Rat.zero_add] at le

-- After integration: t = r²/2, small rotations have probability at most r.
theorem overlapCost (r a e : Rat) (hr : 0 < r)
    (h : r*r*a ≤ r*r*r + 4*e) (tiny : 4*e ≤ r*r*r) :
    a ≤ 2*r := by
  have hp : 0 < r*r := Rat.mul_pos hr hr
  have hi : r*r*a ≤ r*r*(2*r) := by grind
  exact Rat.le_of_mul_le_mul_left hi hp

-- Sum of the four directed-doubling defects, in the original normalization.
theorem telescope (l0 l1 l2 l3 l4 : Rat) :
    16*l0-l4 = 8*(2*l0-l1)+4*(2*l1-l2)+2*(2*l2-l3)+(2*l3-l4) := by
  grind

theorem logBudget (h0 h1 h2 h3 : Rat)
    (a : 1500*h0 ≤ 1) (b : 1500*h1 ≤ 1) (c : 1500*h2 ≤ 1)
    (d : 1500*h3 ≤ 1) : 100*(8*h0+4*h1+2*h2+h3) ≤ 1 := by
  grind

-- Polynomial form of a two-vacuum defect: the second relative trace
-- weight lies in [1/2,1]. Total purity is at most 5/9.
theorem hiddenMode (s : Rat) (lo : 1 ≤ 2*s) (hi : s ≤ 1) :
    9*(1+s*s) ≤ 5*((1+s)*(1+s)) := by
  have h : 0 ≤ (2*s-1)*(2-s) := Rat.mul_nonneg
    ((Rat.le_iff_sub_nonneg _ _).mp lo)
    ((Rat.le_iff_sub_nonneg _ _).mp (Rat.le_trans hi (by decide)))
  grind

#print axioms orderedSquare
#print axioms pointwiseOverlap
#print axioms overlapCost
#print axioms telescope
#print axioms logBudget
#print axioms hiddenMode
end Scan
