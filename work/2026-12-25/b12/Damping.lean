import Init

/- Discrete layer proof for the matrix damping bound. The first entry of
each pair is a squared weight. The second is an unweighted squared mass.
All sums here are over natural numbers, after clearing denominators. -/
namespace Damping
abbrev Row := Nat × Nat

def total (s : List Row) (f : Row → Nat) : Nat := (s.map f).sum

def layers (n : Nat) (f : Nat → Nat) : Nat := ((List.range n).map f).sum

theorem layers_succ (n : Nat) (f : Nat → Nat) :
    layers (n+1) f = layers n f + f n := by
  simp [layers, List.range_succ]

theorem layers_mono (n : Nat) (f g : Nat → Nat) (h : ∀ t, f t ≤ g t) :
    layers n f ≤ layers n g := by
  induction n with
  | zero => simp [layers]
  | succ n ih => rw [layers_succ, layers_succ]; exact Nat.add_le_add ih (h n)

theorem layers_add (n : Nat) (f g : Nat → Nat) :
    layers n (fun t => f t + g t) = layers n f + layers n g := by
  induction n with
  | zero => simp [layers]
  | succ n ih => rw [layers_succ, layers_succ n f, layers_succ n g, ih]; omega

@[simp] theorem layers_zero (n : Nat) : layers n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [layers_succ, ih]

theorem layers_total (s : List Row) (n : Nat) (f : Nat → Row → Nat) :
    layers n (fun t => total s (f t)) = total s (fun z => layers n (fun t => f t z)) := by
  induction s with
  | nil => simp [total]
  | cons z s ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [layers_add n (fun t => f t z) (fun t => ((s.map (f t)).sum)), ih]

theorem staircase (a x n : Nat) :
    layers n (fun t => if t < a then x else 0) = min n a * x := by
  induction n with
  | zero => simp [layers]
  | succ n ih =>
    rw [layers_succ, ih]
    by_cases h : n < a
    · rw [if_pos h, Nat.min_eq_left (by omega), Nat.min_eq_left h, Nat.succ_mul]
    · rw [if_neg h, Nat.min_eq_right (by omega), Nat.min_eq_right (by omega), Nat.add_zero]

def output (t : Nat) (z : Row) := if t < z.1 then z.2 else 0
def input (u t : Nat) (z : Row) := if (t+1)*z.1 ≤ u then z.1*z.2 else 0

theorem column (u n : Nat) (z : Row) :
    layers n (fun t => input u t z) ≤ u * z.2 := by
  rcases z with ⟨b,y⟩
  cases b with
  | zero => simp [input]
  | succ b =>
    have h : (fun t => input u t (b+1,y)) =
        (fun t => if t < u/(b+1) then (b+1)*y else 0) := by
      funext t
      change (if (t+1)*(b+1) ≤ u then (b+1)*y else 0) =
        (if t+1 ≤ u/(b+1) then (b+1)*y else 0)
      simp only [Nat.le_div_iff_mul_le (Nat.succ_pos b)]
    rw [h, staircase, ← Nat.mul_assoc]
    exact Nat.mul_le_mul_right y (Nat.le_trans
      (Nat.mul_le_mul_right (b+1) (Nat.min_le_right _ _)) (Nat.div_mul_le_self u (b+1)))

theorem rowSum (s : List Row) (n : Nat) (hn : ∀ z ∈ s, z.1 ≤ n) :
    total s (fun z => layers n (fun t => output t z)) = total s (fun z => z.1*z.2) := by
  unfold total
  congr 1
  apply List.map_congr_left
  intro z hz
  simp only [output, staircase, Nat.min_eq_right (hn z hz)]

theorem columnSum (s : List Row) (u n : Nat) :
    total s (fun z => layers n (fun t => input u t z)) ≤ u * total s Prod.snd := by
  induction s with
  | nil => simp [total]
  | cons z s ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [Nat.mul_add]
    exact Nat.add_le_add (column u n z) ih

/-- For each threshold the unweighted output on large rows is bounded
by the weighted input on allowed columns. Sum without a dimension loss. -/
theorem supportBound (rows cols : List Row) (u n : Nat)
    (hn : ∀ z ∈ rows, z.1 ≤ n)
    (h : ∀ t, total rows (output t) ≤ total cols (input u t)) :
    total rows (fun z => z.1*z.2) ≤ u * total cols Prod.snd := by
  have h' := layers_mono n _ _ h
  rw [layers_total rows n output, layers_total cols n (input u), rowSum rows n hn] at h'
  exact Nat.le_trans h' (columnSum cols u n)

/-- A spin selection threshold and two segment lengths give an additive
lower bound on the damping exponent. -/
theorem segmentExponent (j k h m n : Nat) (fusion : h ≤ j+k) :
    min m n * h ≤ m*j + n*k := by
  have e := Nat.mul_le_mul_left (min m n) fusion
  rw [Nat.mul_add] at e
  exact Nat.le_trans e (Nat.add_le_add (Nat.mul_le_mul_right j (Nat.min_le_left _ _))
    (Nat.mul_le_mul_right k (Nat.min_le_right _ _)))

#print axioms supportBound
#print axioms segmentExponent
end Damping
