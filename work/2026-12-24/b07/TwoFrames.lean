import Init

/- The finite step of the two-basis estimate. R is any scalar type
   satisfying the listed order, product and modulus laws. All hypotheses
   are parameters. No group identities, Hilbert space limits or lattice
   assumptions are asserted here. -/
namespace TwoFrames

variable {R : Type} [Zero R] [Add R] [Mul R] [LE R]
structure Laws (m : R → R) : Prop where
  refl : ∀ x : R, x ≤ x
  trans : ∀ {x y z : R}, x ≤ y → y ≤ z → x ≤ z
  addMono : ∀ {x y u v : R}, x ≤ y → u ≤ v → x + u ≤ y + v
  mulMono : ∀ {x y z : R}, 0 ≤ z → x ≤ y → z*x ≤ z*y
  comm : ∀ x y : R, x*y = y*x
  assoc : ∀ x y z : R, (x*y)*z = x*(y*z)
  mulZero : ∀ x : R, x*0 = 0
  distrib : ∀ x y z : R, x*(y+z) = x*y+x*z
  triangle : ∀ x y, m (x+y) ≤ m x + m y
  modulus : ∀ x y, m (x*y) = m x*m y
  nonneg : ∀ x, 0 ≤ m x
  upper : ∀ x, x ≤ m x
  posId : ∀ {x}, 0 ≤ x → m x = x

variable {m : R → R} {I J : Type}

def sum (f : I → R) : List I → R
  | [] => 0
  | i :: l => f i + sum f l

def entry (l : List I) (k f : I → R) := sum (fun i => k i * f i) l

-- Weighted sum dominated by the same sum with the zero row.
theorem envelope (h : Laws m) (l : List I) (k f p : I → R) (r : R)
    (hk : ∀ i, 0 ≤ k i) (hf : ∀ i, m (f i) ≤ r * p i) :
    m (entry l k f) ≤ r * entry l k p := by
  unfold entry
  induction l with
  | nil =>
    simp only [sum, h.posId (h.refl 0), h.mulZero]
    exact h.refl _
  | cons i l ih =>
    simp only [sum]
    rw [h.distrib]
    apply h.trans (h.triangle _ _)
    apply h.addMono _ ih
    rw [h.modulus, h.posId (hk i), ← h.assoc r, h.comm r (k i), h.assoc]
    exact h.mulMono (hk i) (hf i)

-- Equal end frames. Take the index list to consist of pairs of spins.
theorem same (h : Laws m) (l : List I) (k f p g q : I → R) (r s : R)
    (hk : ∀ i, 0 ≤ k i) (hf : ∀ i, m (f i) ≤ r * p i)
    (hg : ∀ i, m (g i) ≤ s * q i) :
    m (entry l k (fun i => f i * g i)) ≤
      (r*s) * entry l k (fun i => p i * q i) := by
  apply envelope h _ _ _ _ _ hk
  intro i
  rw [h.modulus]
  apply h.trans (h.mulMono (h.nonneg (f i)) (hg i))
  rw [h.comm (m (f i))]
  apply h.trans (h.mulMono (h.trans (h.nonneg _) (hg i)) (hf i))
  rw [h.comm (s * q i), h.assoc r, ← h.assoc (p i), h.comm (p i) s,
      h.assoc s, h.assoc r]
  exact h.refl _

-- Mixed frames. The bridge is the equality of two expressions for K(i,0).
theorem mixed (h : Laws m) (l : List I) (t : List J)
    (k f p : I → R) (w g q : J → R) (r s : R) (hr : 0 ≤ r)
    (hk : ∀ i, 0 ≤ k i) (hw : ∀ j, 0 ≤ w j)
    (hf : ∀ i, m (f i) ≤ r * p i) (hg : ∀ j, m (g j) ≤ s * q j)
    (bridge : entry l k p = entry t w g) :
    m (entry l k f) ≤ (r*s) * entry t w q := by
  apply h.trans (envelope h l k f p r hk hf)
  rw [bridge, h.assoc]
  exact h.mulMono hr (h.trans (h.upper _) (envelope h t w g q s hw hg))

-- U = 512^2.  scaled n is U^n times the first n terms of
-- sum (2k+1)/U^k. Retain the exact finite remainder.
def scaled : Nat → Nat
  | 0 => 0
  | n+1 => 262144 * scaled n + 262144 * (2*n+1)

theorem finiteSeries (n : Nat) :
    (262143*262143) * scaled n + 262144 * ((2*n+1)*262143+2) =
    (262145*262144) * 262144^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [scaled, Nat.pow_succ, ← Nat.mul_assoc, ← ih]
    grind

-- B = (U+1)U/(U-1)^2. Include a 25/24 loss at the pivots.
theorem tail :
    let U : Nat := 512^2
    40000 * (U+1)^2 * U^2 < 40001 * (U-1)^4 ∧
    40000 * 25^2 * (U+1)^2 * U^2 <
      (40000 * 25^2 + 24^2) * (U-1)^4 := by decide

theorem budgets :
    55*(200 + 401*3) < 400*200 ∧ 30*100 < 3024 ∧
    55*(1728 + 401*25) < 400*1728 := by decide

#print axioms envelope
#print axioms same
#print axioms mixed
#print axioms finiteSeries
#print axioms tail
#print axioms budgets
end TwoFrames
