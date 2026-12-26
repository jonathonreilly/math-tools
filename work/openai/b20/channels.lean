import Std

/- Arithmetic of channel superlevels.  The integrals, spectral realization
   and logarithm step in the report are separate mathematical arguments. -/
namespace Channel
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- m is the smaller amplitude, t the difference, z one minus the cosine.
-- The quantities on each side use twice the variance convention.
def cost (m t z : R) := t^2 + 2 * (m + t) * m * z
def test (m t z : R) := t^2 + 2 * m^2 * z

theorem pointwise (m t z : R) (hm : 0 ≤ m) (ht : 0 ≤ t)
    (hz : 0 ≤ z) (hz' : z ≤ 2) :
    test m t z ≤ cost m t z ∧ cost m t z ≤ 2 * test m t z := by
  have extra := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hm ht) hz
  have first := OrderedRing.mul_nonneg (OrderedAdd.sub_nonneg_iff.mpr hz')
    (OrderedRing.sq_nonneg (a := t))
  have second := OrderedRing.mul_nonneg hz (OrderedRing.sq_nonneg (a := t - 2*m))
  have eq : 2 * (2 * test m t z - cost m t z) =
      (2-z) * t^2 + z * (t-2*m)^2 := by
    unfold test cost
    grind
  have lo : cost m t z = test m t z + 2 * (m*t*z) := by
    unfold test cost
    grind
  grind

-- An arbitrary finite collection of weighted pairs and blocks.
theorem aggregate {ι : Type} (w m t z : ι → R)
    (hw : ∀ i, 0 ≤ w i) (hm : ∀ i, 0 ≤ m i) (ht : ∀ i, 0 ≤ t i)
    (hz : ∀ i, 0 ≤ z i) (hz' : ∀ i, z i ≤ 2) (xs : List ι) :
    let L := (xs.map (fun i => w i * test (m i) (t i) (z i))).sum
    let C := (xs.map (fun i => w i * cost (m i) (t i) (z i))).sum
    L ≤ C ∧ C ≤ 2 * L := by
  induction xs with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons i xs ih =>
    have h := pointwise _ _ _ (hm i) (ht i) (hz i) (hz' i)
    have h₁ := OrderedRing.mul_le_mul_of_nonneg_left h.1 (hw i)
    have h₂ := OrderedRing.mul_le_mul_of_nonneg_left h.2 (hw i)
    simp only [List.map_cons, List.sum_cons]
    grind

theorem budget (V L : R) (upper : V ≤ 2 * L) (h : 3002 * L ≤ 1) :
    1501 * V ≤ 1 := by grind

-- A directional cost bounded by eps off two exceptional parts.
theorem masks (B good badX badY eps delta : R) (h : B = good + badX + badY)
    (hg : good ≤ eps) (hx : badX ≤ 2 * delta) (hy : badY ≤ 2 * delta) :
    B ≤ eps + 4 * delta := by grind

-- p is the neutral mass, Q the sum of squares of all other masses.
-- C is the contribution of all other sectors to purity.
theorem sectors (p Q C V L : R) (hc : 0 ≤ C) (hc' : C ≤ Q)
    (hlo : L ≤ V) (hhi : V ≤ 2 * L) :
    let loss := 1 - (p^2 * (1 - V) + C)
    1 - p^2 - Q + p^2 * L ≤ loss ∧ loss ≤ 1 - p^2 + 2 * p^2 * L := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_left hlo (OrderedRing.sq_nonneg (a := p))
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_left hhi (OrderedRing.sq_nonneg (a := p))
  grind

-- The upper cost is attained at amplitudes 3m and m with opposite directions.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem sharp (m : R) : cost m (2*m) 2 = 2 * test m (2*m) 2 := by
  unfold cost test
  grind

-- Ordered increments of squared amplitude. The smaller and larger radius
-- correspond to taking the first k and first l increments respectively.
-- At level j the indicators for both endpoints must be one.
def layers (ds : List R) (k l : Nat) : R :=
  match ds with
  | [] => 0
  | d :: rest =>
    (if 0 < k ∧ 0 < l then d else 0) + layers rest (k-1) (l-1)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem layerCake (ds : List R) (k l : Nat) :
    layers ds k l = (ds.take (min k l)).sum := by
  induction ds generalizing k l with
  | nil => simp [layers]
  | cons d rest ih =>
    cases k <;> cases l <;>
      simp [layers, ih, Nat.succ_min_succ, AddCommMonoid.zero_add]

-- zⱼ stand for log Zⱼ.  Assume a bound on each of four log costs.
theorem pressure (a b c d e : R) (h₀ : 1500 * (2*a - b) ≤ 1)
    (h₁ : 1500 * (2*b - c) ≤ 1) (h₂ : 1500 * (2*c - d) ≤ 1)
    (h₃ : 1500 * (2*d - e) ≤ 1) : 100 * (16*a - e) ≤ 1 := by grind

#print axioms pointwise
#print axioms aggregate
#print axioms budget
#print axioms masks
#print axioms sectors
#print axioms sharp
#print axioms layerCake
#print axioms pressure
end Channel
