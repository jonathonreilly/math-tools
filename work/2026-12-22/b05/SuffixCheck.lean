import Std

-- Arithmetic after the signed count on four suffix positions.
-- At most two roots for the scalar remaining after dividing by a binomial.
def residual (a b c h : Int) : Int := a + b*h + c*h*(h-1)

theorem twoExceptions (a b c x y z : Int) (ha : a ≠ 0)
    (hx : residual a b c x = 0) (hy : residual a b c y = 0)
    (hz : residual a b c z = 0) (hxy : x ≠ y) (hxz : x ≠ z) : y = z := by
  unfold residual at *
  have h₁ : (x-y)*(b+c*(x+y-1)) = 0 := by grind
  have h₂ : (x-z)*(b+c*(x+z-1)) = 0 := by grind
  have h₃ := (Int.mul_eq_zero.mp h₁).resolve_left (by omega)
  have h₄ := (Int.mul_eq_zero.mp h₂).resolve_left (by omega)
  have h₅ : c*(y-z) = 0 := by grind
  rcases Int.mul_eq_zero.mp h₅ with he | he
  · subst c
    simp at h₃
    simp [h₃] at hx
    exact False.elim (ha hx)
  · omega

-- For three gap counts summing to 4m+1, twice the middle count times
-- the outer difference is a multiple of four.
theorem twoChosen (m a b c : Int) (hs : a+b+c = 4*m+1) :
    ∃ r : Int, 2*b*(a-c) = 4*r := by
  by_cases h : b % 2 = 0
  · have hh : b = 2*(b/2) := by omega
    refine ⟨(b/2)*(a-c), ?_⟩
    grind
  · have hh : a-c = 2*((a-c)/2) := by omega
    refine ⟨b*((a-c)/2), ?_⟩
    grind

theorem multipleFour (m e r s h : Int) (he : e = 1 ∨ e = -1) :
    residual ((4*m+1)*(4*m+2)*(4*m-3)*(4*m-2)*e)
      ((4*m+2)*(4*m-2)*(2*r)) (4*s) h ≠ 0 := by
  have hh : ∃ v : Int, h*(h-1) = 2*v := by
    by_cases h0 : h % 2 = 0
    · have hv : h = 2*(h/2) := by omega
      exact ⟨(h/2)*(h-1), by grind⟩
    · have hv : h-1 = 2*((h-1)/2) := by omega
      exact ⟨h*((h-1)/2), by grind⟩
  obtain ⟨v,hv⟩ := hh
  have eq : residual ((4*m+1)*(4*m+2)*(4*m-3)*(4*m-2)*e)
      ((4*m+2)*(4*m-2)*(2*r)) (4*s) h =
      4*e + 8*((32*m^4-16*m^3-14*m^2+4*m+1)*e +
                   (4*m^2-1)*r*h+s*v) := by unfold residual; grind
  rw [eq]
  omega

-- A window of k prescribed entries leaves k+1 ranks for a final free
-- value. Opposite signs among those ranks prevent cancellation.
theorem consecutive (k pos neg e : Int) (hp : 0 < pos) (hn : 0 < neg)
    (hk : pos + neg = k+1) (he : e = 1 ∨ e = -1) :
    (k+1)*e + pos - neg ≠ 0 := by
  rcases he with h|h <;> rw [h] <;> simp <;> omega

#print axioms twoExceptions
#print axioms twoChosen
#print axioms multipleFour
#print axioms consecutive
