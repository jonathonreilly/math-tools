import Init

/- Finite arithmetic for the rotation test. Only nonconstant harmonic
   factors are listed. Entry n denotes degree n+1. -/
namespace Axis
def coeff (k l : Nat) : Int :=
  (if l % k = 0 then 1 else 0) - (if (l+1) % k = 0 then 1 else 0)
def num (k : Nat) : List Nat → Int
  | [] => 1
  | n :: ns => coeff k (n+1) * num k ns
def den : List Nat → Nat
  | [] => 1
  | n :: ns => (2*(n+1)+1) * den ns

def Band (k : Nat) (a : Int) (b : Nat) : Prop :=
  a = 0 ∨ (a = 1 ∧ 2*k+1 ≤ b) ∨ (a = -1 ∧ 2*k ≤ b+1)

theorem firstHit (k l : Nat) (hl : 0 < l) (h : l % k = 0) : k ≤ l := by
  by_cases h' : l < k
  · rw [Nat.mod_eq_of_lt h'] at h
    omega
  · omega

theorem oneBand (k n : Nat) : Band k (coeff k (n+1)) (2*(n+1)+1) := by
  unfold Band coeff
  by_cases h : (n+1) % k = 0
  · have h1 := firstHit k (n+1) (by omega) h
    rw [ite_eq_left h]
    split <;> omega
  · rw [ite_eq_right h]
    by_cases g : (n+1+1) % k = 0
    · have h1 := firstHit k (n+1+1) (by omega) g
      rw [ite_eq_left g]
      omega
    · rw [ite_eq_right g]
      omega

theorem combine (k : Nat) (hk : 2 ≤ k) (a c : Int) (b d : Nat)
    (p : Band k a b) (q : Band k c d) : Band k (a*c) (b*d) := by
  unfold Band at *
  by_cases h : a = 0
  · simp [h]
  by_cases g : c = 0
  · simp [g]
  have h1 : 2*k ≤ b+1 := by omega
  have h2 : 3 ≤ d := by omega
  have h3 : b*3 ≤ b*d := Nat.mul_le_mul_left b h2
  have h4 : 2*k+1 ≤ b*d := by omega
  have ha : a = 1 ∨ a = -1 := by omega
  have hc : c = 1 ∨ c = -1 := by omega
  rcases ha with ha|ha <;> rcases hc with hc|hc <;>
    rw [ha,hc] <;> simp <;> omega

theorem productBand (k : Nat) (hk : 2 ≤ k) (n : Nat) (ns : List Nat) :
    Band k (num k (n::ns)) (den (n::ns)) := by
  induction ns generalizing n with
  | nil => simpa [num,den] using oneBand k n
  | cons m ms ih =>
    exact combine k hk _ _ _ _ (oneBand k n) (ih m)

-- If a/b is the product eigenvalue, the bounds below state
-- (2k-1)(1-a/b) ≤ 2k ≤ (2k+1)(1-a/b) after expansion.
theorem cost (k : Nat) (hk : 2 ≤ k) (n : Nat) (ns : List Nat) :
    let a := num k (n::ns)
    let b : Int := den (n::ns)
    (-(2*(k:Int)-1))*a ≤ b ∧ (2*(k:Int)+1)*a ≤ b := by
  dsimp only
  have h := productBand k hk n ns
  unfold Band at h
  rcases h with h|⟨h,g⟩|⟨h,g⟩ <;> rw [h] <;> simp <;> omega
#print axioms cost

-- 4V ≤ 5E, B ≤ 1/10000, E ≤ 1/2500. Homogeneous integer ledger.
theorem budget (v e b u : Nat) (hv : 4*v ≤ 5*e) (he : 2500*e ≤ u)
    (hb : 10000*b ≤ u) : 5000*(v+b) ≤ 3*u := by omega
theorem fourSteps : (8+4+2+1)*3*100 < 4997 := by decide +kernel
#print axioms budget
#print axioms fourSteps
end Axis
