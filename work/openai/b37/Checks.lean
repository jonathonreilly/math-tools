import Std

/- Local identities only. Integer polynomial identities are denominator-cleared
checks. No formalization of geometric, analytic or probabilistic hypotheses. -/
namespace Harvest

-- CM varieties, §5.4. The order of Y and Z need never be interchanged.
theorem neighborCancellation (X Y Z : Int → Int) (q t : Int)
    (hY : ∀ s, X (Y s) = Y (X s)) (hZ : ∀ s, X (Z s) = Z (X s)) :
    X (X (X t)) - (X (X (X t)) + q * Y (X (X t))) +
    q * (X (Y (X t)) + q^2 * Z (X t)) - q^3 * X (Z t) = 0 := by
  rw [hY (X t), hZ t]
  grind

-- Quadratic locus, §4. Opposite sign lists contribute equal squares.
-- Replacing d by -d exchanges the two parity classes.
theorem evenHalfSums (a b c d : Int) :
    2 * ((a+b+c+d)^2 + (a+b-c-d)^2 + (a-b+c-d)^2 + (a-b-c+d)^2)
    = 8 * (a^2+b^2+c^2+d^2) := by
  grind

-- Quadratic locus, §6. Two components of intersection 1 sum to a fiber.
theorem cylinderDifference (p q : Int) (h : p + 1 = 0) (k : 1 + q = 0) :
    p - 2 * 1 + q = -4 := by omega

-- Weil classes, §4.2.1. Incidence bound in the split pencil case.
theorem markCapacity (a b c m n : Nat)
    (ha : a ≤ m) (hb : b ≤ m) (hc : c ≤ m) (hh : 2*n ≤ a+b+c) :
    n ≤ (3*m)/2 := by omega

-- Weil classes, §5.3. A rank bound through the full invariant space.
theorem invariantRank (o composite tr : Nat)
    (h : composite = 1*6 + 6*6 + 6*1) (ho : composite ≤ o)
    (ht : composite ≤ tr) (h1 : o ≤ 48) (h2 : tr ≤ 48) :
    o = 48 ∧ tr = 48 := by omega

-- Abelian covers, §4.5. The minus lift adds 2 minus the high-angle count.
theorem fourAngles (s a : Int) (hs : 1 ≤ s) (ht : s ≤ 3)
    (ha : 0 ≤ a) (hb : a ≤ 4) (lo : s = 1 → a ≤ 1)
    (hi : s = 3 → 3 ≤ a) (mixed : s = 2 ↔ s+2-a = 2) :
    (s+2-a)-2 = -(s-2) := by omega

-- Conditional reduction, §6. Isolate a signed summand, entry by entry.
theorem recoverSlot {R : Type} [Lean.Grind.CommRing R]
    (u v x other : R) (hinv : u*v = 1) :
    u * ((other + v*x) - (other - v*x)) = 2*x := by
  have h := congrArg (fun z : R => z*x) hinv
  grind

-- Additional Wilson calculation. X/D is the mean in the radial recurrence.
theorem radialRatio (j X D k K : Int) (hj : 1 ≤ j)
    (hx : 0 ≤ X) (hD : X ≤ D) (hk : k+4 ≤ K)
    (hm : (2*j+1)*X ≤ 2*k*(D-X)) :
    2*K*X ≤ (2*K-3)*D := by
  have h₁ := Int.mul_nonneg (show 0 ≤ 2*j-2 by omega) hx
  have h₂ := Int.mul_nonneg (show 0 ≤ 2*K-3-2*k by omega)
    (show 0 ≤ D-X by omega)
  grind

-- The numerator of the tail beginning at dimension d, with t=X/D.
def tailNum (d D X : Int) := d^2 * (D-X)^2 + 2*d*X*(D-X) + X*(D+X)

theorem spinTelescope (d D X : Int) :
    D * tailNum d D X - X * tailNum (d+1) D X = d^2 * (D-X)^3 := by
  unfold tailNum
  grind

theorem expThreeLower :
    40320 + 3*40320 + 3^2*20160 + 3^3*6720 + 3^4*1680 + 3^5*336 +
      3^6*56 + 3^7*8 + 3^8 > 20*40320 := by decide

-- D ≥ 20 X implies 4(1+t) ≤ 5(1-t)^3 for t=X/D when D>0.
theorem blockDensity (D X : Int) (hx : 0 ≤ X) (hd : 20*X ≤ D) :
    4 * D^2 * (D+X) ≤ 5*(D-X)^3 := by
  let y := D-20*X
  have hy : 0 ≤ y := by omega
  have h : 5*(D-X)^3 - 4*D^2*(D+X) =
      y*y*y + 41*X*y*y + 455*X*X*y + 695*X*X*X := by
    unfold y
    grind
  have h₁ := Int.mul_nonneg (Int.mul_nonneg hy hy) hy
  have h₂ := Int.mul_nonneg (Int.mul_nonneg hx hy) hy
  have h₃ := Int.mul_nonneg (Int.mul_nonneg hx hx) hy
  have h₄ := Int.mul_nonneg (Int.mul_nonneg hx hx) hx
  grind

theorem spinIntegralCost (b : Int) (hb : 4 ≤ b) :
    4*(b-3) + 8 ≤ 12*(b-3) := by omega

#print axioms neighborCancellation
#print axioms evenHalfSums
#print axioms cylinderDifference
#print axioms markCapacity
#print axioms invariantRank
#print axioms fourAngles
#print axioms recoverSlot
#print axioms radialRatio
#print axioms spinTelescope
#print axioms expThreeLower
#print axioms blockDensity
#print axioms spinIntegralCost

end Harvest
