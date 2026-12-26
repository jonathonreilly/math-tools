import Init
/- Counts, not the geometric independence assertion. Use dimensions d+1
   and a transverse torus of size N. Each wrap tree gives N-1 plaquettes. -/
namespace Scan

theorem stepCount (d D N : Nat) (hd : 1 ≤ d) (hD : 1 ≤ D) (hN : 1 ≤ N) :
    (N-1) + (D-1)*d*N + (d-1)*(N-1) = d*(D*N-1) := by
  cases d with
  | zero => omega
  | succ d =>
    obtain ⟨x,hx⟩ := Nat.exists_eq_add_of_le hD
    obtain ⟨y,hy⟩ := Nat.exists_eq_add_of_le hN
    subst D N
    rw [show (1+x)*(1+y)-1 = x+y+x*y by
      rw [show (1+x)*(1+y) = 1+(x+y+x*y) by grind]
      omega]
    simp only [Nat.add_sub_cancel_left,Nat.succ_sub_one]
    grind

-- A one-dimensional torus contributes no plaquettes.
def chosen (D : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => (D^(d+1)-1) + (D-1)*(d+1)*D^(d+1) + chosen D d

theorem count (D : Nat) (hD : 1 ≤ D) (d : Nat) :
    chosen D d = d*(D^(d+1)-1) := by
  induction d with
  | zero => simp [chosen]
  | succ d ih =>
    have hN : 1 ≤ D^(d+1) := Nat.pow_pos hD
    rw [chosen, ih, Nat.pow_succ D (d+1), Nat.mul_comm (D^(d+1)) D]
    exact stepCount (d+1) D (D^(d+1)) (by omega) hD hN

theorem residualCount (D : Nat) (hD : 1 ≤ D) :
    chosen D 3 + 4 = 3*D^4+1 := by
  have h : 1 ≤ D^4 := Nat.pow_pos hD
  rw [count D hD]
  change 3*(D^4-1)+4 = 3*D^4+1
  omega

#print axioms stepCount
#print axioms count
#print axioms residualCount
end Scan
