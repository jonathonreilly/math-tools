import Init

/- Standalone algebra of the mixed-difference test. No analytic or lattice inputs. -/
open Lean.Grind Std
namespace Corners
variable {R : Type} [CommRing R]

-- Consume only addresses of length n. True denotes the upper endpoint.
def mixed : Nat → (List Bool → R) → R
  | 0, f => f []
  | n+1, f => mixed n (fun q => f (true :: q)) - mixed n (fun q => f (false :: q))

def mass : Nat → (List Bool → R) → R
  | 0, f => f []
  | n+1, f => mass n (fun q => f (true :: q)) + mass n (fun q => f (false :: q))

def orient : List Bool → R → R
  | [], x => x
  | true :: p, x => orient p x
  | false :: p, x => -orient p x

def point (p : List Bool) (x : R) (q : List Bool) := if q = p then x else 0

theorem mixed_zero (n : Nat) : mixed n (fun _ => (0 : R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [mixed, ih] <;> grind

theorem mixed_point (p : List Bool) (x : R) :
    mixed p.length (point p x) = orient p x := by
  induction p with
  | nil => simp [mixed, point, orient]
  | cons h p ih =>
    unfold point at *
    cases h <;> simp [mixed, orient, mixed_zero, ih] <;> grind

theorem upper_point (n : Nat) (x : R) :
    mixed n (point (List.replicate n true) x) = x := by
  have h := mixed_point (List.replicate n true) x
  rw [List.length_replicate] at h
  rw [h]
  clear h
  induction n with
  | zero => rfl
  | succ n ih => rw [List.replicate_succ, orient, ih]

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem perturb (n : Nat) (f g e : List Bool → R)
    (h : ∀ q, q.length = n → -e q ≤ f q - g q ∧ f q - g q ≤ e q) :
    -mass n e ≤ mixed n f - mixed n g ∧ mixed n f - mixed n g ≤ mass n e := by
  induction n generalizing f g e with
  | zero => exact h [] rfl
  | succ n ih =>
    have step (i : Bool) := ih (fun q => f (i :: q)) (fun q => g (i :: q))
      (fun q => e (i :: q)) (fun q hq => h (i :: q) (by simp [hq]))
    have p := step true
    have m := step false
    rw [mass, mixed, mixed]
    grind

theorem one_side (p : List Bool) (x a : R) (f e : List Bool → R)
    (h : ∀ q, q.length = p.length →
       -e q ≤ f q - point p x q ∧ f q - point p x q ≤ e q)
    (test : mixed p.length f ≤ a) :
    orient p x ≤ a + mass p.length e := by
  have h' := perturb p.length f (point p x) e h
  rw [mixed_point] at h'
  grind

theorem flip (p : List Bool) (x a b : R)
    (hi : orient (true :: p) x ≤ a) (lo : orient (false :: p) x ≤ b) :
    -b ≤ orient p x ∧ orient p x ≤ a := by
  simp only [orient] at hi lo
  grind

-- On a normalized slab the nonleading power sums satisfy 0 ≤ b ≤ a.
theorem slab (a b : R) (ha : 0 < a) (hb : b ≤ a) :
    (1 + a) * (1 + b) ≤ (1 + a) * (1 + a) ∧
    1 + b < (1 + a) * (1 + a) := by
  have hz := OrderedRing.zero_lt_one (R := R)
  have ht : 0 < 1 + a := by grind
  have hd : 1 + b ≤ 1 + a := by grind
  have hu := OrderedRing.mul_lt_mul_of_pos_left (show (1:R) < 1 + a by grind) ht
  have hh := OrderedRing.mul_le_mul_of_nonneg_left hd (show 0 ≤ 1 + a by grind)
  grind

theorem budget_floor (n : Nat) (x a : R) (hx : 0 < x)
    (test : mixed n (point (List.replicate n true) x) ≤ a) :
    0 < a ∧ x ≤ a := by
  rw [upper_point] at test
  grind

end Corners
#print axioms Corners.one_side
#print axioms Corners.flip
#print axioms Corners.slab
#print axioms Corners.budget_floor
