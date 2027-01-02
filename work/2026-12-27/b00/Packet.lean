import Init

/- Finite scalar part of the Wilson line calculation. No numerical oracle.
A false sector bit means scalar. A true query bit requires the scalar sector.
A parameter is (norm cost on the other sector, reciprocal dimension). -/
open Std Lean.Grind
namespace Packet

variable {R : Type} [CommRing R]

def weighted : List (R × R) → (List Bool → R) → R
  | [], w => w []
  | (q, _) :: xs, w =>
      weighted xs (fun b => w (false :: b)) +
      q * weighted xs (fun b => w (true :: b))

def moment : List (R × R) → (List Bool → R) → List Bool → R
  | [], w, _ => w []
  | _ :: xs, w, true :: s => moment xs (fun b => w (false :: b)) s
  | _ :: xs, w, false :: s =>
      moment xs (fun b => w (false :: b) + w (true :: b)) s
  | _ :: _, _, [] => 0

def bound : List (R × R) → List Bool → R
  | [], _ => 1
  | (_, a) :: xs, true :: s => a * bound xs s
  | _ :: xs, false :: s => bound xs s
  | _ :: _, [] => 0

def product : List (R × R) → R
  | [] => 1
  | (q, a) :: xs => (q + (1-q)*a) * product xs

theorem weighted_add (xs : List (R × R)) (u v : List Bool → R) :
    weighted xs (fun b => u b + v b) = weighted xs u + weighted xs v := by
  induction xs generalizing u v with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨q, a⟩ := x
    simp only [weighted]
    rw [ih (fun b => u (false :: b)) (fun b => v (false :: b)),
        ih (fun b => u (true :: b)) (fun b => v (true :: b))]
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem sector_bound (xs : List (R × R)) (w : List Bool → R) (scale : R)
    (cost : ∀ x ∈ xs, 0 ≤ x.1 ∧ x.1 ≤ 1)
    (caps : ∀ s : List Bool, s.length = xs.length →
             moment xs w s ≤ scale * bound xs s) :
    weighted xs w ≤ scale * product xs := by
  induction xs generalizing w scale with
  | nil => exact caps [] rfl
  | cons x xs ih =>
    obtain ⟨q, a⟩ := x
    have hc : ∀ x ∈ xs, 0 ≤ x.1 ∧ x.1 ≤ 1 :=
      fun x hx => cost x (List.mem_cons_of_mem _ hx)
    have hq : 0 ≤ q ∧ q ≤ 1 := cost (q,a) List.mem_cons_self
    let u := fun b => w (false :: b)
    let v := fun b => w (true :: b)
    have h₀ := ih u (scale * a) hc (by
      intro s hs
      have h := caps (true :: s) (by simp [hs])
      simp only [moment, bound] at h
      simpa only [u, Semiring.mul_assoc] using h)
    have h₁ := ih (fun b => u b + v b) scale hc (by
      intro s hs
      exact caps (false :: s) (by simp [hs]))
    rw [weighted_add] at h₁
    have h₂ := OrderedRing.mul_le_mul_of_nonneg_left h₀ (show 0 ≤ 1-q by grind)
    have h₃ := OrderedRing.mul_le_mul_of_nonneg_left h₁ hq.1
    change weighted xs u + q * weighted xs v ≤ scale * ((q + (1-q)*a) * product xs)
    grind

-- a = 1/(8m²). A squared norm at most 1-2a is at most (1-a)².
theorem root_step (a x : R) (hx : x^2 ≤ 1-2*a) (ha : a ≤ 1) :
    x ≤ 1-a := by
  have h : 0 ≤ a^2 := OrderedRing.sq_nonneg
  apply Classical.byContradiction
  intro he
  have p : 0 < x - (1-a) := by grind
  have q : 0 < x + (1-a) := by grind
  have := OrderedRing.mul_pos p q
  grind

-- u = 8m². The hypotheses are the root displacement bound and u a = 1.
theorem displacement (a u x : R) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hu : u * a = 1) (hmove : 2 ≤ u*(1-x^2)) :
    x ≤ 1-a := by
  apply root_step a x _ ha'
  have ht := OrderedRing.mul_le_mul_of_nonneg_left hmove ha
  have he : a * (u*(1-x^2)) = 1-x^2 := by
    rw [← Semiring.mul_assoc, CommSemiring.mul_comm a u, hu, Semiring.one_mul]
  rw [he] at ht
  grind

-- Conditioning a joint weight on a rank r register, cleared factors.
theorem budget (r b z : R)
    (h : z^2 ≤ r*b) (gate : 4*r*b ≤ 1) : 2*z ≤ 1 := by
  apply Classical.byContradiction
  intro he
  have a : 0 < 2*z-1 := by grind
  have c : 0 < 2*z+1 := by grind
  have := OrderedRing.mul_pos a c
  grind

#print axioms weighted_add
#print axioms sector_bound
#print axioms root_step
#print axioms displacement
#print axioms budget
end Packet
