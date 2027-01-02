import Init

/- Finite algebra behind the reading notes. No Wilson or spectral hypotheses
   are proved in this file. All Rat statements are over exact rationals. -/

namespace ReadingChecks

-- Hold the later slice and the independent midpoint fixed.
def moment (f : Rat → Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | (p,x)::xs => p*f x + moment f xs

theorem squareExpansion (m : Rat) (xs : List (Rat × Rat)) :
    moment (fun x => (x-m)^2) xs =
    moment (fun x => x^2) xs - 2*m*moment id xs + m^2*moment (fun _ => 1) xs := by
  induction xs with
  | nil => simp [moment] <;> grind
  | cons z xs ih =>
    cases z
    simp only [moment, id_eq]
    grind

theorem positiveCost (m : Rat) (xs : List (Rat × Rat))
    (hp : ∀ z ∈ xs, 0 ≤ z.1) : 0 ≤ moment (fun x => (x-m)^2) xs := by
  induction xs with
  | nil => simp [moment]
  | cons z xs ih =>
    obtain ⟨p,x⟩ := z
    have h1 : 0 ≤ p := hp (p,x) (by simp)
    have h2 : 0 ≤ (x-m)^2 := by
      by_cases hx : m ≤ x
      · have h : 0 ≤ x-m := by grind
        have := Rat.mul_nonneg h h
        grind
      · have h : 0 ≤ m-x := by grind
        have := Rat.mul_nonneg h h
        grind
    have h3 := Rat.mul_nonneg h1 h2
    have h4 := ih (fun t ht => hp t (List.mem_cons_of_mem _ ht))
    simp only [moment]
    grind

theorem varianceStep (xs : List (Rat × Rat))
    (hp : ∀ z ∈ xs, 0 ≤ z.1) (hn : moment (fun _ => 1) xs = 1) :
    moment (fun x => x^2) xs = (moment id xs)^2 +
       moment (fun x => (x - moment id xs)^2) xs ∧
    (moment id xs)^2 ≤ moment (fun x => x^2) xs := by
  have h1 := squareExpansion (moment id xs) xs
  have h2 := positiveCost (moment id xs) xs hp
  grind

-- The scalar Rayleigh comparison, with a = b^2, u = <m,Cm>,
-- h = tr(C^2), v = the larger probe cost. Denominators cleared.
theorem rayleigh (a u h v : Rat) (ha : 0 < a) (hu : 0 ≤ u)
    (hv : 0 ≤ v) (hh : h ≤ v) :
    a^2 * (a+2*u+h) ≤ (a+u)^2 * (a+v) := by
  have ha' := Rat.le_of_lt ha
  have h1 : 0 ≤ a*a*(v-h) := Rat.mul_nonneg (Rat.mul_nonneg ha' ha') (by grind)
  have h2 : 0 ≤ a*u*u := Rat.mul_nonneg (Rat.mul_nonneg ha' hu) hu
  have h3 : 0 ≤ (2*a+u)*u*v := Rat.mul_nonneg (Rat.mul_nonneg (by grind) hu) hv
  have eq : (a+u)^2 * (a+v) - a^2 * (a+2*u+h) =
      a*a*(v-h) + a*u*u + (2*a+u)*u*v := by grind
  grind

-- The coordinate step in the two-chain allocation proof.
theorem intervalSlack (a b t s : Rat) (hs : 0 ≤ s) :
    0 ≤ s - t - min a b + min t a + min t b ↔
    min a b - s ≤ t ∧ t ≤ max a b + s := by
  grind

-- The overlap that compensates an apparent gap of spending intervals.
theorem crossSlack (a b c d : Rat) (hac : c ≤ a) (hbd : d ≤ b) :
    min a b + min c d - min a d - min c b = max 0 (min a b - max c d) := by
  grind

-- Individual charging for the requested parity, with denominators cleared.
theorem parityCharge (r dA ai ki qi D eta : Nat)
    (h : dA ≤ ai + eta) (h' : r * eta ≤ 2 * qi + r * ki)
    (hq : 2 * qi ≤ D) :
    r * dA ≤ r * (ai + ki) + D := by
  have hmul := Nat.mul_le_mul_left r h
  rw [Nat.mul_add] at hmul ⊢
  omega

-- Weighted sum after doubling each rectangular side in turn.
theorem rectangles (x a b c d : Rat)
    (eq : x = 8*a + 4*b + 2*c + d)
    (ha : 3000*a ≤ 2) (hb : 3000*b ≤ 2) (hc : 3000*c ≤ 2)
    (hd : 3000*d ≤ 2) : 100*x ≤ 1 := by
  grind

#print axioms varianceStep
#print axioms rayleigh
#print axioms intervalSlack
#print axioms crossSlack
#print axioms parityCharge
#print axioms rectangles
end ReadingChecks
