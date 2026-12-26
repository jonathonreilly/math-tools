import Std

/- Finite scalar checks. All inequalities here are rational.
   The hypotheses coming from measures and operators are external. -/
namespace Reading

def total (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | k + 1 => total f k + f (k+1)

theorem absorb (n : Nat) (a : Rat) (d e : Nat → Rat)
    (step : ∀ k : Nat, k < n →
      (k : Rat) * (d k - d (k+1)) ≤ a * d (k+1) + e (k+1)) :
    (1-a) * total d n ≤ (n : Rat) * d n + total e n := by
  induction n with
  | zero => simp [total] <;> grind
  | succ n ih =>
    have h := step n (by omega)
    have hi := ih (fun k hk => step k (by omega))
    rw [total, total, Rat.natCast_add, Rat.natCast_ofNat]
    grind

theorem threshold (change seed error a : Rat)
    (h : (1-a) * change ≤ seed + error) (ha : a ≤ 1/2)
    (hc : 0 ≤ change) (hb : seed + error ≤ 1/4000) :
    change ≤ 1/2000 := by
  have x := Rat.mul_nonneg (show (0:Rat) ≤ 1/2 - a by grind) hc
  grind

theorem fourShapes (u v w z : Rat)
    (hu : u ≤ 1/2000 + 1/10000) (hv : v ≤ 1/2000 + 1/10000)
    (hw : w ≤ 1/2000 + 1/10000) (hz : z ≤ 1/2000 + 1/10000) :
    8*u+4*v+2*w+z ≤ 9/1000 ∧ (9:Rat)/1000 < 1/100 := by
  grind

theorem parity : (1+(1:Rat)/2)^2 / (1+(1/2)^2) = 9/5 ∧ (4:Rat)/9 > 1/100 := by grind

def squares : Nat → Nat
  | 0 => 0
  | n+1 => squares n + (n+1)^2

theorem tent (n : Nat) :
    3*(2*squares n + (n+1)^2) = (n+1)*(2*(n+1)^2+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [squares]
    grind

theorem parsevalMargin (p h s : Rat) (hs : 0 ≤ s) (hh : 0 ≤ h)
    (hp : s^2 = p) (hd : p^3 < h^4) :
    s*(p-h) < h^2 := by
  have hsh := Rat.mul_nonneg hs hh
  have h2 : 0 ≤ h^2 := by have := Rat.mul_nonneg hh hh; grind
  have hx : (s*p)^2 = p^3 := by rw [← hp]; grind
  have hsp : s*p < h^2 := by
    apply Classical.byContradiction
    intro hneg
    have hle := Rat.not_lt.mp hneg
    have hv := Rat.mul_nonneg (show 0 ≤ s*p-h^2 by grind) (show 0 ≤ s*p+h^2 by grind)
    have id : (s*p-h^2)*(s*p+h^2) = (s*p)^2-h^4 := by grind
    rw [id, hx] at hv
    exact (show False by grind)
  grind

-- A one-report density majorant, after summing equal-label cells.
theorem mark (x delta : Rat) (hd : 0 ≤ delta) (hu : delta ≤ 1/4)
    (hb : (1-delta)*(1+x) ≤ (1+delta)^2) : x ≤ 5*delta := by
  have h := Rat.mul_nonneg hd (show 0 ≤ 1/4-delta by grind)
  apply Rat.le_of_mul_le_mul_left (c := 1-delta) _ (by grind)
  grind

theorem resolution : (1:Rat)/255^2 ≤ 1/10001 := by grind

theorem residual (eta cost : Rat) (he : eta ≤ 1/10001)
    (hc : (1-eta)*cost ≤ eta) : cost ≤ 1/10000 := by
  apply Rat.le_of_mul_le_mul_left (c := 1-eta) _ (by grind)
  grind

theorem oneShape (n : Nat) (d e : Nat → Rat) (a delta eta cost h : Rat)
    (step : ∀ k : Nat, k < n →
      (k : Rat) * (d k - d (k+1)) ≤ a * d (k+1) + e (k+1))
    (hn : 0 ≤ total d n) (ha : a ≤ 1/2)
    (hd : 0 ≤ delta) (hu : delta ≤ 1/4)
    (hb : (1-delta)*(1+d n) ≤ (1+delta)^2)
    (hs : 5*(n:Rat)*delta ≤ 1/8000) (he : total e n ≤ 1/8000)
    (ht : eta ≤ 1/10001) (hc : (1-eta)*cost ≤ eta)
    (hl : h ≤ total d n + cost) : h ≤ 1/2000 + 1/10000 := by
  have hx := absorb n a d e step
  have hq := Rat.mul_le_mul_of_nonneg_left (mark (d n) delta hd hu hb)
      (show (0 : Rat) ≤ (n:Rat) by grind)
  have hg := threshold _ _ _ _ hx ha hn (by grind)
  have hr := residual eta cost ht hc
  grind

-- In the alternative normalization all data are short-period quantities.
theorem shortShape (n : Nat) (d e : Nat → Rat) (a eta loss h : Rat)
    (step : ∀ k : Nat, k < n →
      (k : Rat) * (d k - d (k+1)) ≤ a * d (k+1) + e (k+1))
    (hn : 0 ≤ total d n) (ha : a ≤ 1/2)
    (hs : (n:Rat) * d n ≤ 1/8000) (he : total e n ≤ 1/8000)
    (ht : eta ≤ 1/10001) (hl : loss = eta + total d n)
    (hc : (1-loss)*h ≤ loss) : h ≤ 3/4997 := by
  have hx := absorb n a d e step
  have hg := threshold _ _ _ _ hx ha hn (by grind)
  have hm : loss ≤ 3/5000 := by grind
  apply Rat.le_of_mul_le_mul_left (c := 1-loss) _ (by grind)
  grind

theorem shortTotal (u v w z : Rat)
    (hu : u ≤ 3/4997) (hv : v ≤ 3/4997)
    (hw : w ≤ 3/4997) (hz : z ≤ 3/4997) :
    8*u+4*v+2*w+z ≤ 45/4997 ∧ (45:Rat)/4997 < 1/100 := by
  grind

#print axioms shortShape
#print axioms shortTotal
#print axioms mark
#print axioms resolution
#print axioms residual
#print axioms oneShape
#print axioms absorb
#print axioms threshold
#print axioms fourShapes
#print axioms parity
#print axioms tent
#print axioms parsevalMargin

end Reading
