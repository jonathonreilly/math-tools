import Init

-- Abstract trapping domain from the proof of Proposition 4.1, arXiv 2612.40358.
-- The topological argument for discreteness is outside this lemma.
namespace Wedge

variable {X : Type}
def domain (s : X → X) (B W O : X → Prop) (x : X) : Prop :=
  (B x ∧ W x) ∨ O (s x)

theorem trap (s : X → X) (B W O K : X → Prop)
    (invol : ∀ x, s (s x) = x)
    (disj : ∀ x, O x → ¬ W x)
    (inside : ∀ x, O x → W (s x))
    (wall : ∀ x, ¬ W x → K (s x))
    (bk : ∀ x, B x → K x)
    (bb : ∀ x, B x → ¬ B (s x))
    (existsO : ∃ x, O x) :
    (∃ x, domain s B W O x) ∧
    (∀ x, domain s B W O x → ¬ domain s B W O (s x)) ∧
    (∀ h : X → X, ((∀ x, W x → O (h x)) ∨
       (∀ x, K x → ¬ K (h x) ∧ B (s (h x)))) →
      ∀ x, domain s B W O x → domain s B W O (s (h x))) := by
  have loc : ∀ x, domain s B W O x → W x ∧ K x := by
    intro x hx
    cases hx with
    | inl p => exact ⟨p.2, bk _ p.1⟩
    | inr q =>
      have u := inside _ q
      have v := wall _ (disj _ q)
      rw [invol] at u v
      exact ⟨u,v⟩
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨x,hx⟩ := existsO
    exact ⟨s x, Or.inr (by rw [invol]; exact hx)⟩
  · intro x hx hy
    have wx := (loc _ hx).1
    have wy := (loc _ hy).1
    cases hx with
    | inr p => exact disj _ p wy
    | inl p =>
      cases hy with
      | inl q => exact bb _ p.1 q.1
      | inr q => rw [invol] at q; exact disj _ q wx
  · intro h cls x hx
    obtain ⟨wx,kx⟩ := loc _ hx
    cases cls with
    | inl p => exact Or.inr (by rw [invol]; exact p _ wx)
    | inr q =>
      obtain ⟨nk,b⟩ := q _ kx
      refine Or.inl ⟨b, Classical.byContradiction fun nw => ?_⟩
      have v := wall _ nw
      rw [invol] at v
      exact nk v

#print axioms trap
end Wedge
