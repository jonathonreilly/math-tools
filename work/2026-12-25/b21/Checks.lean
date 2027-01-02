import Init

/- Arithmetic and logic checks for batch 21. No Wilson or analytic assumptions
   are supplied by Lean. The spectral variables are abstract scalars. -/
open Std Lean.Grind
namespace Batch21
section
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- k terms at least r, then terms at most r with sum v and square sum t.
theorem orderedTail (k r u v t : R) (hk : 0 ≤ k) (hv : 0 ≤ v)
    (hu : k*r ≤ u) (ht : t ≤ r*v) : 4*k*t ≤ (u+v)^2 := by
  have a := OrderedRing.mul_le_mul_of_nonneg_left ht hk
  have b := OrderedRing.mul_le_mul_of_nonneg_right hu hv
  have c := OrderedRing.sq_nonneg (a := u-v)
  grind

theorem finiteRank (k r u v t L E : R) (hk : 0 ≤ k) (hv : 0 ≤ v)
    (hu : k*r ≤ u) (ht : t ≤ r*v) (ht0 : 0 ≤ t)
    (hE : 0 < E) (hbudget : (u+v)^2 ≤ E*(1+L+t))
    (hrank : 3001*E ≤ 2*k) (hfront : 6000*L ≤ 1) :
    3000*(L+t) ≤ 1 := by
  have a := orderedTail k r u v t hk hv hu ht
  have b := OrderedRing.mul_le_mul_of_nonneg_right hrank ht0
  have c : 6002*t ≤ 1+L+t := by
    apply Classical.byContradiction
    intro hf
    have d := OrderedRing.mul_pos hE (show 0 < 6002*t - (1+L+t) by grind)
    grind
  grind

-- The same certificate for any finite list split at a common threshold.
def first : List R → R
  | [] => 0
  | x :: xs => x + first xs
def second : List R → R
  | [] => 0
  | x :: xs => x*x + second xs
def slots : List R → R
  | [] => 0
  | _ :: xs => 1 + slots xs

theorem prefixBound (xs : List R) (r : R) (h : ∀ x ∈ xs, r ≤ x) :
    0 ≤ slots xs ∧ slots xs * r ≤ first xs := by
  induction xs with
  | nil => simp only [slots, first]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hx' := ih (fun z hz => h z (by simp [hz]))
    simp only [slots, first]
    grind

theorem suffixBound (xs : List R) (r : R) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ r) :
    0 ≤ first xs ∧ 0 ≤ second xs ∧ second xs ≤ r * first xs := by
  induction xs with
  | nil => simp only [first, second]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hx' := ih (fun z hz => h z (by simp [hz]))
    have hx2 := OrderedRing.mul_nonneg hx.1 hx.1
    have hx3 := OrderedRing.mul_le_mul_of_nonneg_right hx.2 hx.1
    simp only [first, second]
    grind

theorem finiteSpectra (front tail : List R) (r E : R)
    (hp : ∀ x ∈ (1 :: front), r ≤ x) (hs : ∀ x ∈ tail, 0 ≤ x ∧ x ≤ r)
    (hE : 0 < E)
    (hbudget : (first (1 :: front) + first tail)^2 ≤ E*(1+second front+second tail))
    (hrank : 3001*E ≤ 2*slots (1 :: front)) (hfront : 6000*second front ≤ 1) :
    3000*(second front+second tail) ≤ 1 := by
  obtain ⟨hk, hu⟩ := prefixBound _ _ hp
  obtain ⟨hv, ht0, ht⟩ := suffixBound _ _ hs
  exact finiteRank _ _ _ _ _ _ _ hk hv hu ht ht0 hE hbudget hrank hfront

-- Logs at (d,D), (D,D), (d,2D), (D,2D) with other lengths fixed.
theorem exchange (x y z w : R) (h : 0 ≤ 2*x-z) :
    2*z - w ≤ 2*(2*x-y) + (2*y-w) := by
  grind

theorem fourAxes (S e a b c d p q r s : R) (he : 3000*e = 1)
    (ha : a ≤ S) (hb : b ≤ 2*a+p) (hc : c ≤ 2*b+q) (hd : d ≤ 2*c+r)
    (hp : a ≤ S → p ≤ 2*e)
    (hq : b ≤ 2*S + 2*e → q ≤ 2*e)
    (hr : c ≤ 4*S + 6*e → r ≤ 2*e)
    (hs : d ≤ 8*S + 14*e → s ≤ 2*e) :
    100*(8*p+4*q+2*r+s) ≤ 1 := by
  have p0 := hp ha
  have q0 := hq (by grind)
  have r0 := hr (by grind)
  have s0 := hs (by grind)
  grind
end

-- 12. Gaps are at most three since their squared sum is at most nine.
def smallGaps := (List.range 4).flatMap fun d =>
  (List.range 4).filterMap fun e =>
    let t := d*d+d*e+e*e
    if t = 1 ∨ t = 3 ∨ t = 9 then some (d,e,t) else none

theorem gapList : smallGaps =
    [(0,1,1),(0,3,9),(1,0,1),(1,1,3),(3,0,9)] := by decide

theorem smallRanks (m d e t n : Nat) (h : (d,e,t) ∈ smallGaps)
    (hn : n = 3*m+2*d+e) (hlo : 2 ≤ n) (hhi : n ≤ 9) (ht : t ≤ n) :
    (n ≤ 6 → m = 1 ∨ m+d = 1 ∨ m+d+e = 1) ∧
    (7 ≤ n → n ≤ 8 → 2 ≤ m) ∧
    (n = 9 → (m = 1 ∧ d = 3 ∧ e = 0) ∨ (m = 2 ∧ d = 0 ∧ e = 3)
       ∨ (m = 2 ∧ d = 1 ∧ e = 1)) := by
  rw [gapList] at h
  simp at h
  omega

-- 17. Total variation in units of 1/2, first two updates independent and fair.
def twiceTV (a b : Nat) := if a = b then 0 else 1
theorem hiddenInteraction :
    twiceTV 0 0 + twiceTV 0 1 = twiceTV 1 0 + twiceTV 1 1 ∧
    twiceTV 1 0 = 1 ∧ twiceTV 0 0 = 0 := by decide

-- 23. Representation only on selected inputs, no uniform internal evaluator.
theorem diagonal {A B : Type} (DA : A → Prop) (DB : B → Prop)
    (F : (A → B) → Prop) (E : A → A → B) (f : B → B)
    (rep : ∀ g, F g → ∃ e, DA e ∧ ∀ x, DA x → E e x = g x)
    (transport : F (fun x => f (E x x)))
    (values : ∀ e, DA e → DB (E e e)) : ∃ b, DB b ∧ f b = b := by
  obtain ⟨e, he, row⟩ := rep _ transport
  exact ⟨E e e, values e he, (row e he).symm⟩

#print axioms orderedTail
#print axioms finiteRank
#print axioms finiteSpectra
#print axioms exchange
#print axioms fourAxes
#print axioms smallRanks
#print axioms hiddenInteraction
#print axioms diagonal
end Batch21
