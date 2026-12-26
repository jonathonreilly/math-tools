import Std

/- Abstract reconfiguration argument. R denotes reachability. The strong
   slab cut, the Hamiltonian cycles and the open-box premise are graph
   inputs, not asserted by this file. -/
namespace Seams

section descent
variable {X I : Type} (R : X → X → Prop) (eqv : Equivalence R)
    (count : X → I → Nat) (total : X → Nat)
    (left right : X → I)
    (reduce : ∀ p, 1 < count p (left p) + count p (right p) →
        ∃ q, R p q ∧ total q < total p)
include eqv reduce

theorem missing (p : X) : ∃ q i, R p q ∧ count q i = 0 := by
  suffices h : ∀ n, ∀ u, total u = n → ∃ q i, R u q ∧ count q i = 0 from
    h (total p) p rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro u hu
    by_cases h : count u (left u) = 0
    · exact ⟨u, left u, eqv.refl u, h⟩
    by_cases k : count u (right u) = 0
    · exact ⟨u, right u, eqv.refl u, k⟩
    obtain ⟨v, huv, hv⟩ := reduce u (by omega)
    obtain ⟨q, i, hvq, hi⟩ := ih (total v) (by omega) v rfl
    exact ⟨q, i, eqv.trans huv hvq, hi⟩

theorem closing
    (within : ∀ i p q, count p i = 0 → count q i = 0 → R p q)
    (bridge : ∀ i j, ∃ p q, count p i = 0 ∧ count q j = 0 ∧ R p q)
    (p q : X) : R p q := by
  obtain ⟨u,i,hpu,hu⟩ := missing R eqv count total left right reduce p
  obtain ⟨v,j,hqv,hv⟩ := missing R eqv count total left right reduce q
  obtain ⟨a,b,ha,hb,hab⟩ := bridge i j
  exact eqv.trans (eqv.trans hpu (within i u a hu ha))
    (eqv.trans hab (eqv.trans (within j b v hb hv) (eqv.symm hqv)))
end descent

section paths
variable {V : Type} (adj : V → V → Prop)

/-- Unoriented paths represented by lists. The prefix reversal is a
    backbite from the first vertex into the pivot, with one or more
    intermediate vertices. -/
inductive Reach : List V → List V → Prop where
  | same (l) : Reach l l
  | reverse (l) : Reach l l.reverse
  | bite (x y : V) (mid tail : List V) (hne : mid ≠ []) (edge : adj x y) :
      Reach ((x :: mid) ++ y :: tail) ((x :: mid).reverse ++ y :: tail)
  | compose {l m n} : Reach l m → Reach m n → Reach l n

theorem slide (x y : V) (mid : List V) (hne : mid ≠ []) (edge : adj x y) :
    Reach adj ((x :: mid) ++ [y]) (y :: x :: mid) := by
  apply Reach.compose (Reach.bite x y mid [] hne edge)
  simpa using Reach.reverse (adj := adj) ((x :: mid).reverse ++ [y])

theorem manySlides (p : Nat → List V)
    (cyclic : ∀ i, ∃ x y mid, mid ≠ [] ∧ adj x y ∧
       p i = (x :: mid) ++ [y] ∧ p (i+1) = y :: x :: mid)
    (n : Nat) : Reach adj (p 0) (p n) := by
  induction n with
  | zero => exact Reach.same _
  | succ n ih =>
    obtain ⟨x,y,mid,hne,edge,h₁,h₂⟩ := cyclic n
    apply Reach.compose ih
    rw [h₁,h₂]
    exact slide adj x y mid hne edge
end paths

#print axioms missing
#print axioms closing
#print axioms slide
#print axioms manySlides
end Seams
