import Init

/- Recover a monoid map from a product encoded on two independent copies.
   The target need not satisfy any cancellation axiom. -/
namespace Recovery
structure Laws {S : Type} (mul : S → S → S) (e : S) : Prop where
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  left : ∀ a, mul e a = a
  right : ∀ a, mul a e = a

theorem recover {R S : Type} (m : R → R → R) (e : R) (n : S → S → S) (i : S)
    (l : Laws m e) (r : Laws n i)
    (g h F : R → S) (gs : ∀ a, ∃ b, g b = a) (hs : ∀ a, ∃ b, h b = a)
    (fi : ∀ x y, F x = F y → x = y)
    (prod : ∀ x y, F (m x y) = n (g x) (h y)) :
    ∃ w, n (g e) w = i ∧ n w (g e) = i ∧
      (∀ x y, n (g (m x y)) w = n (n (g x) w) (n (g y) w)) ∧
      (∀ a, ∃ b, n (g b) w = a) ∧
      (∀ x y, n (g x) w = n (g y) w → x = y) := by
  have L (x) : F x = n (g e) (h x) := by simpa only [l.left] using prod e x
  have Rr (x) : F x = n (g x) (h e) := by simpa only [l.right] using prod x e
  have cancelL (a b) (hab : n (g e) a = n (g e) b) : a = b := by
    obtain ⟨x, rfl⟩ := hs a
    obtain ⟨y, rfl⟩ := hs b
    rw [← L, ← L] at hab
    rw [fi _ _ hab]
  have cancelR (a b) (hab : n a (h e) = n b (h e)) : a = b := by
    obtain ⟨x, rfl⟩ := gs a
    obtain ⟨y, rfl⟩ := gs b
    rw [← Rr, ← Rr] at hab
    rw [fi _ _ hab]
  obtain ⟨x0, hx⟩ := gs i
  obtain ⟨y0, hy⟩ := hs i
  let w := h (m x0 y0)
  have hw : n (g e) w = i := by
    unfold w
    rw [← L, prod, hx, hy, r.left]
  have wh : n w (g e) = i := by
    apply cancelL
    rw [← r.assoc, hw, r.left, r.right]
  have split (x) : h x = n w (n (g x) (h e)) := by
    rw [← Rr, L, ← r.assoc, wh, r.left]
  have mult (x y) : g (m x y) = n (n (g x) w) (g y) := by
    apply cancelR
    rw [← Rr, prod, split y, r.assoc, r.assoc]
  refine ⟨w, hw, wh, ?_, ?_, ?_⟩
  · intro x y
    rw [mult, r.assoc (n (g x) w) (g y) w]
  · intro a
    obtain ⟨b, hb⟩ := gs (n a (g e))
    exact ⟨b, by rw [hb, r.assoc, hw, r.right]⟩
  · intro x y eq
    have hxy := congrArg (fun z => n z (g e)) eq
    simp only [r.assoc, wh, r.right] at hxy
    apply fi
    rw [Rr, Rr, hxy]
#print axioms recover
end Recovery
