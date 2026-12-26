import Init

/- A deterministic strip argument. The horizontal link labels h in a column
   change from 0 to 1. Colour mixed squares by the connected components
   for adjacency at a vertex, starting with 1. Pure squares have colour 0.
   The local hypotheses below avoid any graph library. -/
namespace Crossing

def total (f : Nat → Int) : Nat → Int
| 0 => 0
| n+1 => total f n + f n

theorem congrSum (n : Nat) (f g : Nat → Int)
    (h : ∀ i, i < n → f i = g i) : total f n = total g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, total, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem zeroSum (n : Nat) (f : Nat → Int) (h : ∀ i, i < n → f i = 0) :
    total f n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, ih (fun i hi => h i (by omega)), h n (by omega), Int.add_zero]

theorem addSum (n : Nat) (f g : Nat → Int) :
    total (fun i => f i + g i) n = total f n + total g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, ih, total, total]
    omega

theorem singleSum (n a : Nat) (v : Int) (ha : a < n) :
    total (fun i => if a = i then v else 0) n = v := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [total]
    by_cases e : a = n
    · rw [zeroSum n _ (fun i hi => if_neg (by omega)), if_pos e, Int.zero_add]
    · rw [ih (by omega), if_neg e, Int.add_zero]

theorem telescope (n : Nat) (f g s : Nat → Int)
    (h : ∀ i, i < n → f i - g i = s (i+1) - s i) :
    total f n - total g n = s n - s 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total, total]
    have := ih (fun i hi => h i (by omega))
    have := h n (by omega)
    omega

abbrev Bits := Nat → Nat → Int
abbrev Colours := Nat → Nat → Nat

def mark (c : Colours) (x t : Nat) :=
  if c x t = 0 then c (x+1) t else c x t

def step (h : Bits) (c : Colours) (a x t : Nat) : Int :=
  if c x t = a then h x (t+1) - h x t else 0

def flux (h : Bits) (c : Colours) (a x m : Nat) :=
  total (step h c a x) m

theorem decompose (h : Bits) (c : Colours) (x m N : Nat)
    (range : ∀ t, t < m → c x t < N) :
    total (fun a => flux h c a x m) N = h x m - h x 0 := by
  induction m with
  | zero => simp only [flux, total, Int.sub_self]; exact zeroSum N _ (fun _ _ => rfl)
  | succ m ih =>
    have ind := ih (fun t ht => range t (by omega))
    unfold flux at *
    simp only [total, addSum]
    rw [ind]
    have last : total (fun a => step h c a x m) N = h x (m+1) - h x m :=
      singleSum N (c x m) _ (range m (by omega))
    rw [last]
    omega

/- If horizontally adjacent mixed faces share a side they have the same
   positive colour. At a vertex where adjacent horizontal bits disagree,
   at least one face in each of the two rows is mixed. Their marked colours
   must agree since they touch this vertex. -/
structure Strip (h : Bits) (c : Colours) (w m N : Nat) : Prop where
  bottom : ∀ x, x < w → h x 0 = 0
  top : ∀ x, x < w → h x m = 1
  range : ∀ x, x < w → ∀ t, t < m → c x t < N
  pure : ∀ x, x < w → ∀ t, t < m → c x t = 0 → h x (t+1) = h x t
  side : ∀ x, x+1 < w → ∀ t, t < m →
    c x t ≠ 0 → c (x+1) t ≠ 0 → c x t = c (x+1) t
  vertex : ∀ x, x+1 < w → ∀ t, t+1 < m →
    h x (t+1) ≠ h (x+1) (t+1) → mark c x t = mark c x (t+1)

variable {h : Bits} {c : Colours} {w m N : Nat}

theorem along (S : Strip h c w m N) (a x : Nat) (hx : x+1 < w) :
    flux h c a x m = flux h c a (x+1) m := by
  let s (t : Nat) : Int := if mark c x t = a then h x t - h (x+1) t else 0
  have h0 := S.bottom x (by omega)
  have h1 := S.bottom (x+1) hx
  have hm := S.top x (by omega)
  have hn := S.top (x+1) hx
  have base : s 0 = 0 := by simp [s,h0,h1]
  have tip : s m = 0 := by simp [s,hm,hn]
  have point (t : Nat) (ht : t < m) :
      step h c a x t - step h c a (x+1) t = s (t+1) - s t := by
    have left := S.pure x (by omega) t ht
    have right := S.pure (x+1) hx t ht
    have side := S.side x hx t ht
    have nextRow : s (t+1) =
        if mark c x t = a then h x (t+1) - h (x+1) (t+1) else 0 := by
      by_cases eq : h x (t+1) = h (x+1) (t+1)
      · simp [s,eq]
      · have tm : t+1 < m := by
          by_cases e : t+1 = m
          · rw [e,hm,hn] at eq
            contradiction
          · omega
        simp only [s, S.vertex x hx t tm eq]
    rw [nextRow]
    simp only [s,step,mark]
    grind
  have q := telescope m _ _ s point
  unfold flux
  omega

theorem crossing (S : Strip h c w m N) (hw : 0 < w) :
    ∃ a, a ≠ 0 ∧ a < N ∧ ∀ x, x < w → ∃ t, t < m ∧ c x t = a := by
  have sum := decompose h c 0 m N (S.range 0 hw)
  rw [S.bottom 0 hw, S.top 0 hw] at sum
  have existsFlux : ∃ a, a < N ∧ flux h c a 0 m ≠ 0 := by
    apply Classical.byContradiction
    intro no
    have bad := zeroSum N (fun a => flux h c a 0 m)
      (fun a ha => Classical.byContradiction (fun ne => no ⟨a,ha,ne⟩))
    omega
  obtain ⟨a,ha,nonzero⟩ := existsFlux
  have positive : a ≠ 0 := by
    intro e
    subst a
    apply nonzero
    apply zeroSum
    intro t ht
    have := S.pure 0 hw t ht
    unfold step
    grind
  refine ⟨a,positive,ha,?_⟩
  have persist (x : Nat) (hx : x < w) : flux h c a x m ≠ 0 := by
    induction x with
    | zero => exact nonzero
    | succ x ih =>
      rw [← along S a x hx]
      exact ih (by omega)
  intro x hx
  apply Classical.byContradiction
  intro no
  apply persist x hx
  apply zeroSum
  intro t ht
  exact if_neg (fun eq => no ⟨t,ht,eq⟩)

#print axioms crossing
end Crossing
