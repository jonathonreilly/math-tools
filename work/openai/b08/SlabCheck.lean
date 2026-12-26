import Std

/- Finite arithmetic behind the four-axis and fourth moment tests.
   Bounds are cross-multiplied, so a common positive denominator suffices.
   There is no formal assumption here about any particular transfer operator. -/
namespace SlabCheck

theorem boundedSquares (d : Nat) (xs : List Nat) (h : ∀ x ∈ xs, x ≤ d) :
    (xs.map (fun x => x*x)).sum ≤ d*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (List.mem_cons_self ..)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right x hx) ht

/- The list contains excited weights with common denominator d.
   Add one leading weight d. These are bounds on the denominator
   of the inverse purity, before taking logarithms. -/
theorem purityBounds (d : Nat) (xs : List Nat) (h : ∀ x ∈ xs, x ≤ d) :
    d*d ≤ d*d + (xs.map (fun x => x*x)).sum ∧
    d*d + (xs.map (fun x => x*x)).sum ≤ d*(d + xs.sum) := by
  rw [Nat.mul_add]
  exact ⟨Nat.le_add_right _ _, Nat.add_le_add_left (boundedSquares d xs h) _⟩

theorem fourAxes (x₀ x₁ x₂ x₃ x₄ : Int) :
    8 * (2*x₀ - x₁) + 4 * (2*x₁ - x₂) + 2 * (2*x₂ - x₃) +
      (2*x₃ - x₄) = 16*x₀ - x₄ := by
  omega

theorem pressureBudget (d b₀ b₁ b₂ b₃ : Nat)
    (h₀ : 3000*b₀ ≤ d) (h₁ : 3000*b₁ ≤ d)
    (h₂ : 3000*b₂ ≤ d) (h₃ : 3000*b₃ ≤ d) :
    100*(2*(8*b₀ + 4*b₁ + 2*b₂ + b₃)) ≤ d := by
  omega

private theorem squareStep (x y : Nat) : 2*(x*(x+y)) ≤ x^2+(x+y)^2 := by
  simp only [Nat.pow_two, Nat.mul_add, Nat.add_mul, Nat.mul_comm y x]
  omega

theorem twoSquares (a b : Nat) : 2*(a*b) ≤ a^2+b^2 := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le h
    exact squareStep a y
  · rw [Nat.mul_comm a b, Nat.add_comm]
    obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le h
    exact squareStep b y

theorem cycleCharge (a b c d : Nat) :
    4*((a*b)*(c*d)) ≤ a^4 + b^4 + c^4 + d^4 := by
  have h := twoSquares (a*b) (c*d)
  rw [Nat.mul_pow, Nat.mul_pow] at h
  have h₁ := twoSquares (a^2) (b^2)
  have h₂ := twoSquares (c^2) (d^2)
  simp only [← Nat.pow_mul] at h₁ h₂
  change 2*(a^2*b^2) ≤ a^4+b^4 at h₁
  change 2*(c^2*d^2) ≤ c^4+d^4 at h₂
  omega

structure Tour where
  weight : Nat
  a : Nat
  b : Nat
  c : Nat
  d : Nat

def productCost (t : Tour) := t.weight * ((t.a*t.b)*(t.c*t.d))
def edgeCost (t : Tour) := t.weight * (t.a^4 + t.b^4 + t.c^4 + t.d^4)

theorem weightedCycles (ts : List Tour) :
    4*(ts.map productCost).sum ≤ (ts.map edgeCost).sum := by
  induction ts with
  | nil => exact Nat.le_refl 0
  | cons t ts ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    apply Nat.add_le_add _ ih
    unfold productCost edgeCost
    rw [Nat.mul_left_comm 4 t.weight]
    exact Nat.mul_le_mul_left t.weight (cycleCharge t.a t.b t.c t.d)

/- For the projection made from a Sylvester matrix, 1/(2m) passes but
   (m-1)^4/(16 m^4) fails the common 1/3000 budget. -/
theorem absoluteLoss (m : Nat) (h : 1500 ≤ m) :
    3000 ≤ 2*m ∧ 16*m^4 < 3000*(m-1)^4 := by
  have he : m ≤ 2*(m-1) := by omega
  have hp := Nat.pow_le_pow_left he 4
  rw [Nat.mul_pow] at hp
  change m^4 ≤ 16*(m-1)^4 at hp
  have hpos : 0 < m^4 := Nat.pow_pos (by omega : 0 < m)
  omega

/- The strictly positive stochastic variant. For m a square, take n = √m.
   The true ratio is (m-2)/(2 m²), while the fourth power of the absolute
   matrix has trace at least ((m-2)/(2(m+n)))^4. -/
theorem positiveLoss (m n : Nat) (h : 1500 ≤ m) (hn : 2*n ≤ m) :
    3000*(m-2) ≤ 2*m^2 ∧ (2*(m+n))^4 < 3000*(m-2)^4 := by
  have hm := Nat.mul_le_mul_right m h
  have he : 2*(m+n) ≤ 4*(m-2) := by omega
  have hp := Nat.pow_le_pow_left he 4
  rw [Nat.mul_pow 4] at hp
  change (2*(m+n))^4 ≤ 256*(m-2)^4 at hp
  have hpos : 0 < (m-2)^4 := Nat.pow_pos (by omega : 0 < m-2)
  rw [Nat.pow_two]
  omega

theorem edgeBudget (d x : Nat) (hx : 3002*x ≤ d) :
    1500*(2*x) ≤ d - 2*x := by
  omega

theorem wedgeRayleigh (m : Nat) (hm : 30 ≤ m) :
    4*(m*m) ≤ 5*((m-2)*(m-4)) := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le hm
  have h₂ : 30+x-2 = 28+x := by omega
  have h₄ : 30+x-4 = 26+x := by omega
  rw [h₂, h₄]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm x 30,
    Nat.mul_comm x 26]
  omega

theorem wedgeSeparation : 5^4 * 3^2 < 1501 * 2 * 2^2 := by decide

#print axioms boundedSquares
#print axioms purityBounds
#print axioms fourAxes
#print axioms pressureBudget
#print axioms twoSquares
#print axioms cycleCharge
#print axioms weightedCycles
#print axioms absoluteLoss
#print axioms positiveLoss
#print axioms edgeBudget
#print axioms wedgeRayleigh
#print axioms wedgeSeparation
end SlabCheck
