import Init

/- Cleared-denominator form of the retained row inequality.
   Entries (w,x) are reference weights and likelihood amplitudes.
   A common scaling gives the same inequality for rational inputs. -/
namespace Gate
theorem square (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have t : 0 ≤ -x := by omega
    simpa only [Int.neg_mul_neg] using Int.mul_nonneg t t

def mass (d : List (Int × Int)) : Int :=
  (d.map fun p => p.1).sum
def moment (d : List (Int × Int)) : Int :=
  (d.map fun p => p.1 * p.2).sum
def energy (d : List (Int × Int)) : Int :=
  (d.map fun p => p.1 * p.2 * p.2).sum

theorem secant (a b : Int) (d : List (Int × Int))
    (ok : ∀ p ∈ d, 0 ≤ p.1 ∧ a ≤ p.2 ∧ p.2 ≤ b) :
    energy d + a*b*mass d ≤ (a+b)*moment d := by
  induction d with
  | nil => simp [mass, moment, energy]
  | cons p d ih =>
    obtain ⟨w,x⟩ := p
    have h := ok (w,x) (by simp)
    have prev := ih (fun p hp => ok p (by simp [hp]))
    change 0 ≤ w ∧ a ≤ x ∧ x ≤ b at h
    have v := Int.mul_nonneg h.1 (Int.mul_nonneg
      (Int.sub_nonneg.mpr h.2.1) (Int.sub_nonneg.mpr h.2.2))
    simp only [mass, energy, moment, List.map_cons, List.sum_cons] at prev ⊢
    grind

theorem row (a b : Int) (d : List (Int × Int)) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ok : ∀ p ∈ d, 0 ≤ p.1 ∧ a ≤ p.2 ∧ p.2 ≤ b) :
    4*a*b*mass d*energy d ≤ (a+b)^2 * (moment d)^2 := by
  have h := secant a b d ok
  have pos : 0 ≤ energy d ∧ 0 ≤ mass d := by
    clear h
    induction d with
    | nil => simp [mass, energy]
    | cons p d ih =>
      have hw := (ok p (by simp)).1
      have prev := ih (fun p hp => ok p (by simp [hp]))
      have e := Int.mul_nonneg hw (square p.2)
      simp only [mass, energy, List.map_cons, List.sum_cons] at prev ⊢
      grind
  have l := Int.add_nonneg pos.1 (Int.mul_nonneg (Int.mul_nonneg ha hb) pos.2)
  have hq := Int.mul_le_mul h h l (Int.le_trans l h)
  have sq := square (energy d - a*b*mass d)
  grind

theorem budget : (8+4+2+1)*2*100 ≤ 3001-1 := by decide

#print axioms row
#print axioms budget
end Gate
