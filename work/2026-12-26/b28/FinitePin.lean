import Init

open Std Lean Grind
open OrderedRing

namespace FinitePin
variable {R M Z : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def total (xs : List M) (f : M → R) : R :=
  match xs with
  | [] => 0
  | u :: us => f u + total us f

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
private theorem append_total (xs ys : List M) (f : M → R) :
    total (xs ++ ys) f = total xs f + total ys f := by
  induction xs with
  | nil => simp only [List.nil_append, total]; grind
  | cons x xs ih => simp only [List.cons_append, total, ih]; grind

private theorem nonneg (xs : List M) (f : M → R)
    (h : ∀ m ∈ xs, 0 ≤ f m) : 0 ≤ total xs f := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (by intros; apply h; simp_all)
    rw [total]
    grind

private theorem member_le (xs : List M) (f : M → R) (j : M)
    (h : ∀ m ∈ xs, 0 ≤ f m) (hj : j ∈ xs) : f j ≤ total xs f := by
  induction xs with
  | nil => simp at hj
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ m ∈ xs, 0 ≤ f m := by intros; apply h; simp_all
    have hs := nonneg xs f ht
    rw [total]
    rcases List.mem_cons.mp hj with e | e
    · rw [e]; grind
    · have l := ih ht e
      grind

private theorem dominate (xs : List M) (f g : M → R) (a : R)
    (h : ∀ m ∈ xs, f m ≤ a * g m) : total xs f ≤ a * total xs g := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (by intros; apply h; simp_all)
    simp only [total]
    grind

private theorem below_average (xs : List Z) (f g : Z → R) (a : R)
    (h : ∀ z ∈ xs, f z < a * g z) (hne : xs ≠ []) :
    total xs f < a * total xs g := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    have hx := h x (by simp)
    have ht := dominate xs f g a (by
      intro z hz
      have hu := h z (by simp [hz])
      grind)
    simp only [total]
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
private theorem add_total (xs : List Z) (f g : Z → R) :
    total xs (fun z => f z + g z) = total xs f + total xs g := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total, ih]; grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
private theorem scale_total (xs : List Z) (a : R) (f : Z → R) :
    total xs (fun z => a * f z) = a * total xs f := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total, ih]; grind

def diag (ns : List M) (w : M → R) (v : Z → M → R) (z : Z) :=
  total ns (fun m => w m * v z m)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
private theorem diag_total (zs : List Z) (ns : List M) (w : M → R) (v : Z → M → R)
    (unit : ∀ m ∈ ns, total zs (fun z => v z m) = 1) :
    total zs (diag ns w v) = total ns w := by
  induction ns with
  | nil =>
    clear unit
    have hz : total zs (fun _ => (0:R)) = 0 := by
      induction zs with
      | nil => rfl
      | cons z zs h => simp only [total, h]; grind
    exact hz
  | cons m ms ih =>
    have hm := unit m (by simp)
    have ht := ih (by intros; apply unit; simp_all)
    change total zs (fun z => w m * v z m + diag ms w v z) = w m + total ms w
    rw [add_total, scale_total, hm, ht]
    grind

private theorem square_cap (xs : List M) (w : M → R) (a : R)
    (pos : ∀ m ∈ xs, 0 ≤ w m) (cap : ∀ m ∈ xs, w m ≤ a) :
    total xs (fun m => w m ^ 2) ≤ a * total xs w := by
  apply dominate
  intro j hj
  have u := mul_le_mul_of_nonneg_right (cap j hj) (pos j hj)
  grind

private theorem bound_diag (ns : List M) (w : M → R) (v : Z → M → R) (a r : R)
    (pos : ∀ m ∈ ns, 0 ≤ w m) (cap : ∀ m ∈ ns, w m ≤ a)
    (ha : a ^ 2 ≤ r) (z : Z) (hv : ∀ m ∈ ns, 0 ≤ v z m) :
    diag ns (fun m => w m ^ 2) v z ^ 2 ≤ r * (diag ns w v z) ^ 2 := by
  have hb : 0 ≤ diag ns (fun m => w m ^ 2) v z := by
    apply nonneg
    intro m hm
    exact mul_nonneg (sq_nonneg (a := w m)) (hv m hm)
  have h : diag ns (fun m => w m ^ 2) v z ≤ a * diag ns w v z := by
    apply dominate
    intro m hm
    have step := mul_le_mul_of_nonneg_right (cap m hm) (pos m hm)
    have hstep := mul_le_mul_of_nonneg_right step (hv m hm)
    grind
  have hp : 0 ≤ a * diag ns w v z := by grind
  have u := mul_le_mul_of_nonneg_left h hb
  have q := mul_le_mul_of_nonneg_right h hp
  have g := mul_le_mul_of_nonneg_right ha (sq_nonneg (a := diag ns w v z))
  grind

-- ns and os are the retained and omitted mode lists. w is the normalized
-- spectrum. v z m is the squared mode amplitude times the site measure.
-- The retained list must include a maximum and give a positive diagonal
-- on the pins used. No cardinality bounds enter.
theorem pin (ns os : List M) (zs : List Z) (w : M → R) (v : Z → M → R)
    (j : M) (r : R) (hne : zs ≠ []) (hj : j ∈ ns)
    (pos : ∀ m ∈ ns ++ os, 0 ≤ w m)
    (cap : ∀ m ∈ ns ++ os, w m ≤ w j)
    (mass : total (ns ++ os) w = 1)
    (purity : total (ns ++ os) (fun m => w m ^ 2) = r)
    (regime : 1 ≤ 2 * r ∨ os = [])
    (amplitude : ∀ z ∈ zs, ∀ m ∈ ns, 0 ≤ v z m)
    (positiveDiag : ∀ z ∈ zs, 0 < diag ns w v z)
    (unit : ∀ m ∈ ns, total zs (fun z => v z m) = 1) :
    (∀ z ∈ zs, diag ns (fun m => w m ^ 2) v z ^ 2 ≤ r * (diag ns w v z) ^ 2) ∧
    (∃ z ∈ zs, 0 < diag ns w v z ∧
        r * diag ns w v z ≤ diag ns (fun m => w m ^ 2) v z) := by
  have pn : ∀ m ∈ ns, 0 ≤ w m := fun m hm => pos m (by simp [hm])
  have po : ∀ m ∈ os, 0 ≤ w m := fun m hm => pos m (by simp [hm])
  have cn : ∀ m ∈ ns, w m ≤ w j := fun m hm => cap m (by simp [hm])
  constructor
  · have ha := member_le (ns ++ os) (fun m => w m ^ 2) j
        (fun m _ => sq_nonneg (a := w m)) (by simp [hj])
    rw [purity] at ha
    exact fun z hz => bound_diag ns w v (w j) r pn cn ha z (amplitude z hz)
  · have hr := square_cap (ns ++ os) w (w j) pos cap
    rw [purity, mass] at hr
    have hm := member_le ns w j pn hj
    have tail := square_cap os w (total os w) po (fun k hk => member_le os w k po hk)
    have ho := nonneg os w po
    rw [append_total] at mass purity
    have savg : r * total ns w ≤ total ns (fun m => w m ^ 2) := by
      rcases regime with large | empty
      · have u := mul_nonneg ho (show 0 ≤ r - total os w by grind)
        have id : r = r * total ns w + r * total os w := by
          have hh := congrArg (fun t => r * t) mass
          grind
        grind
      · rw [empty] at mass purity
        simp only [total] at mass purity
        have exactMass : total ns w = 1 := by grind
        rw [exactMass]
        grind
    apply Classical.byContradiction
    intro hnone
    have all : ∀ z ∈ zs, diag ns (fun m => w m ^ 2) v z < r * diag ns w v z := by
      intro z hz
      have h : ¬ r * diag ns w v z ≤ diag ns (fun m => w m ^ 2) v z :=
        fun hle => hnone ⟨z, hz, positiveDiag z hz, hle⟩
      grind
    have impossible := below_average zs _ _ r all hne
    rw [diag_total zs ns _ v unit, diag_total zs ns w v unit] at impossible
    grind

#print axioms pin
end FinitePin
