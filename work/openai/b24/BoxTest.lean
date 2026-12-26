import Std

/- Finite algebra and natural-number checks for the folded torus in box-test.md.
   The embedding, group integration and analytic bounds are hand arguments. -/
namespace BoxTest

section Cancellation
variable {α : Type} [Add α] [Sub α]

-- A false bit restricts to absence. A true bit takes the difference.
def coeff : List Bool → (List Bool → α) → α
  | [], f => f []
  | false :: bs, f => coeff bs (fun s => f (false :: s))
  | true :: bs, f => coeff bs (fun s => f (true :: s)) -
                     coeff bs (fun s => f (false :: s))

-- Sum the two choices of each of the first n bits.
def sumBits : Nat → (List Bool → α) → α
  | 0, f => f []
  | n + 1, f => sumBits n (fun s => f (false :: s) + f (true :: s))

-- Interior sum with all exterior differences still in place.
theorem regroup (cancel : ∀ x y : α, x + (y - x) = y)
    (n : Nat) (T : List Bool) (f : List Bool → α) :
    sumBits n (fun s => coeff (s ++ T) f) =
      coeff T (fun t => f (List.replicate n true ++ t)) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [sumBits, List.cons_append, coeff, cancel]
    exact ih (fun u => f (true :: u))

omit [Add α] in
theorem exposed [Zero α] (self : ∀ x : α, x - x = 0)
    (f : List Bool → α) (free : ∀ t, f (true :: t) = f (false :: t))
    (T : List Bool) : coeff (true :: T) f = 0 := by
  have h : (fun t => f (true :: t)) = (fun t => f (false :: t)) := funext free
  rw [coeff, h, self]
end Cancellation

def rows (D : Nat) := 2 * (D / 4)
def half (D : Nat) := D / 2
def secondPairs (D : Nat) := 2 * half D * half D
def firstSlots (D : Nat) := rows D * (half D - 1)
def firstLength (D : Nat) := rows D * (D - 1) + D
def slots (D : Nat) := firstSlots D * secondPairs D
def area (D : Nat) := firstLength D * (2 * secondPairs D)

theorem countBounds (D : Nat) (h : 8 ≤ D) :
    2 * D ^ 4 ≤ 81 * slots D ∧
    4 * slots D ≤ area D ∧ area D + 4 * slots D ≤ 12 * slots D := by
  have r : 4 ≤ rows D := by unfold rows; omega
  have m : 4 ≤ half D := by unfold half; omega
  have dr : D ≤ 3 * rows D := by unfold rows; omega
  have dm : D ≤ 3 * (half D - 1) := by unfold half; omega
  have dm' : D ≤ 3 * half D := by omega
  have low : 2 * (half D - 1) ≤ D - 1 := by unfold half; omega
  have high : (D - 1) + (half D - 1) ≤ 4 * (half D - 1) := by omega
  have sm : D ≤ rows D * (half D - 1) :=
    Nat.le_trans dm (Nat.mul_le_mul_right _ (by omega : 3 ≤ rows D))
  have l : 2 * firstSlots D ≤ firstLength D := by
    have aux := Nat.mul_le_mul_left (rows D) low
    unfold firstSlots firstLength
    rw [← Nat.mul_assoc, Nat.mul_comm 2, Nat.mul_assoc]
    exact Nat.le_trans aux (Nat.le_add_right _ _)
  have u : firstLength D ≤ 4 * firstSlots D := by
    have aux := Nat.mul_le_mul_left (rows D) high
    rw [Nat.mul_add, ← Nat.mul_assoc (rows D) 4, Nat.mul_comm (rows D) 4,
        Nat.mul_assoc] at aux
    unfold firstLength firstSlots
    exact Nat.le_trans (Nat.add_le_add_left sm _) aux
  refine ⟨?_, ?_, ?_⟩
  · have aux := Nat.mul_le_mul_left 2
      (Nat.mul_le_mul (Nat.mul_le_mul dr dm) (Nat.mul_le_mul dm' dm'))
    unfold slots firstSlots secondPairs
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    grind
  · have aux := Nat.mul_le_mul_right (2 * secondPairs D) l
    unfold area slots
    grind
  · have aux := Nat.mul_le_mul_right (2 * secondPairs D) u
    unfold area slots
    grind

-- One bit per disk. The six local faces are the base and five cap faces.
def mask {n : Nat} (b : Fin n → Bool) (i : Fin n) (face : Fin 6) : Bool :=
  if face.val = 0 then !(b i) else b i

theorem distinguish {n : Nat} (a b : Fin n → Bool) (h : mask a = mask b) :
    a = b := by
  funext i
  exact congrFun (congrFun h i) (1 : Fin 6)

-- Assemble every bit string by independently prefixing the two choices.
def choices : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (choices n).map (false :: ·) ++ (choices n).map (true :: ·)

theorem multiplicity (n : Nat) : (choices n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [choices, List.length_append, List.length_map, ih, Nat.pow_succ]
    omega

theorem membership (n : Nat) (b : List Bool) :
    b ∈ choices n ↔ b.length = n := by
  induction n generalizing b with
  | zero => simp [choices]
  | succ n ih =>
    cases b with
    | nil => simp [choices]
    | cons x b => cases x <;> simp [choices, ih]

theorem distinct (n : Nat) : (choices n).Nodup := by
  induction n with
  | zero => simp [choices]
  | succ n ih =>
    rw [choices, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · exact List.Pairwise.map _ (by simp) ih
    · exact List.Pairwise.map _ (by simp) ih
    · intro a ha b hb
      obtain ⟨u, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨v, _, rfl⟩ := List.mem_map.mp hb
      simp

-- Clear the denominators in 2^N (31/32)^(12 N) ≥ (4/3)^N.
theorem growth (N : Nat) :
    4 ^ N * 32 ^ (12 * N) ≤ (choices N).length * 31 ^ (12 * N) * 3 ^ N := by
  have b : 4 * 32 ^ 12 ≤ 2 * 31 ^ 12 * 3 := by decide
  have h := Nat.pow_le_pow_left b N
  rw [multiplicity, Nat.pow_mul, Nat.pow_mul]
  simp only [Nat.mul_pow] at h
  exact h

-- The upper bound is ≤ 1/100 as soon as 1601 x ≤ 1.
theorem upper (D : Nat) (h : 8 ≤ D) :
    1601 ≤ 2 ^ ((area D - slots D) / D) := by
  obtain ⟨c, a, _⟩ := countBounds D h
  have d2 : 64 ≤ D * D := Nat.mul_le_mul h h
  have d3 : 512 ≤ D * (D * D) := Nat.mul_le_mul h d2
  have d4 := Nat.mul_le_mul_left D d3
  rw [← Nat.mul_assoc, ← Nat.mul_assoc] at d4
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at c
  have f : 11 * D ≤ area D - slots D := by omega
  have g : 11 ≤ (area D - slots D) / D := (Nat.le_div_iff_mul_le (by omega)).mpr f
  exact Nat.le_trans (by decide : 1601 ≤ 2 ^ 11)
    (Nat.pow_le_pow_right (by decide) g)

#print axioms regroup
#print axioms exposed
#print axioms countBounds
#print axioms distinguish
#print axioms multiplicity
#print axioms membership
#print axioms distinct
#print axioms growth
#print axioms upper
end BoxTest
