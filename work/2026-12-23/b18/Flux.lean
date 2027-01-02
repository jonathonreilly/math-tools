import Std

namespace Flux
variable {V : Type} (openEdge : V → V → Prop) (charge : V → V → Bool)

/- A walk in the erased graph, with its accumulated crossing parity. -/
inductive Walk : V → V → Bool → Prop where
  | nil (x) : Walk x x false
  | step {x y z c} : Walk x y c → openEdge y z → Walk x z (c ^^ charge y z)

variable {openEdge charge}

theorem join {x y z : V} {a b : Bool}
    (p : Walk openEdge charge x y a) (q : Walk openEdge charge y z b) :
    Walk openEdge charge x z (a ^^ b) := by
  induction q with
  | nil => simpa using p
  | step prev he ih => simpa [Bool.xor_assoc] using Walk.step ih he

theorem back (sym : ∀ x y, openEdge x y → openEdge y x)
    (same : ∀ x y, charge x y = charge y x)
    {x y : V} {a : Bool} (p : Walk openEdge charge x y a) :
    Walk openEdge charge y x a := by
  induction p with
  | nil => exact .nil _
  | @step y z c prev he ih =>
    have h := join (Walk.step (Walk.nil z) (sym y z he)) ih
    rw [same z y, Bool.false_xor, Bool.xor_comm] at h
    exact h

noncomputable def point (s : V → Prop) (h : ∃ x, s x) : V := Classical.choose h

/- Failure of the erasure coupling forces a cocycle supported off the erased
   edges. This part holds on arbitrary undirected graphs, finite or infinite. -/
theorem potential (sym : ∀ x y, openEdge x y → openEdge y x)
    (same : ∀ x y, charge x y = charge y x)
    (noOdd : ∀ x, ¬ Walk openEdge charge x x true) :
    ∃ f : V → Bool, ∀ x y, openEdge x y → charge x y = (f x ^^ f y) := by
  let S : V → V → Prop := fun x z => ∃ c, Walk openEdge charge z x c
  have nonempty (x : V) : ∃ z, S x z := ⟨x,false,.nil _⟩
  let root := fun x => point (S x) (nonempty x)
  have travel (x : V) : ∃ b, Walk openEdge charge (root x) x b :=
    Classical.choose_spec (nonempty x)
  let f := fun x => Classical.choose (travel x)
  have path (x : V) : Walk openEdge charge (root x) x (f x) :=
    Classical.choose_spec (travel x)
  refine ⟨f, ?_⟩
  intro x y e
  have eq : S x = S y := by
    funext z
    apply propext
    constructor
    · rintro ⟨b,p⟩
      exact ⟨_, .step p e⟩
    · rintro ⟨b,p⟩
      exact ⟨_, .step p (sym x y e)⟩
  have r : root x = root y := by
    have h (s t : V → Prop) (hs : ∃ z, s z) (ht : ∃ z, t z) (he : s = t) :
        point s hs = point t ht := by cases he; rfl
    exact h _ _ _ _ eq
  have px := Walk.step (path x) e
  rw [r] at px
  have loop := join px (back sym same (path y))
  have even : ((f x ^^ charge x y) ^^ f y) ≠ true := by
    intro h
    rw [h] at loop
    exact noOdd _ loop
  revert even
  cases f x <;> cases f y <;> cases charge x y <;> decide

theorem square (a b c d : Bool) :
    ((a ^^ b) ^^ (b ^^ c) ^^ (c ^^ d) ^^ (d ^^ a)) = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem rowBound (l : Nat) : l ≤ l+3 := by omega
theorem planeCount (d : Nat) (h : 1 ≤ d) :
    3*(d*d*4*3^(d-1)) = 4*d*d*3^d := by
  cases d with
  | zero => omega
  | succ k => rw [Nat.succ_sub_one, Nat.pow_succ]; grind

/- If H has means +1 and -1, the sum of the two second moments times
   the total overlap deficit must be large. Here the common unnormalized
   contribution to each mean is c. -/
theorem secondMoment (p u v c : Rat)
    (hu : (1-c)*(1-c) ≤ p*u) (hv : (-1-c)*(-1-c) ≤ p*v) :
    2 ≤ p*(u+v) := by
  have h : 0 ≤ c*c := by
    by_cases h : 0 ≤ c
    · exact Rat.mul_nonneg h h
    · have ht : 0 ≤ -c := by grind
      have hh := Rat.mul_nonneg ht ht
      grind
  grind

end Flux
#print axioms Flux.potential
#print axioms Flux.square
#print axioms Flux.planeCount
#print axioms Flux.secondMoment
