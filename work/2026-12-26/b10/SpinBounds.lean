import Std

/- Integer certificates for the estimates in line-holonomy and commutator-tail.
   They do not formalize integration or representation theory. -/
namespace SpinBounds

-- r = u / (u+w), kappa = a / b.  The premise is the cleared
-- (2j+1) r <= kappa (1-r^2). The extra term is the square slack.
theorem adjacent (a b j u w : Nat) (hv : 0 < u+w)
    (h : (2*j+1)*b*u*(u+w) + a*u^2 ≤ a*(u+w)^2) :
    (2*a+(2*j+1)*b)*u ≤ 2*a*(u+w) := by
  apply Nat.le_of_mul_le_mul_right _ hv
  have hx : (2*a+(2*j+1)*b)*u*(u+w) + a*w^2 ≤ 2*a*(u+w)*(u+w) := by
    have h' := Nat.add_le_add_right h (a*u^2 + 2*a*u*w + a*w^2)
    grind
  exact Nat.le_trans (Nat.le_add_right _ _) hx

-- 2 * sum_{s=1}^k (s+1/2).  At k=2j this is 4j(j+1).
def twiceCost : Nat → Nat
  | 0 => 0
  | n+1 => twiceCost n + 2*(n+1)+1

theorem oddCost (j : Nat) : twiceCost (2*j) = 4*j*(j+1) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [Nat.mul_succ, twiceCost, twiceCost, ih]
    grind

-- x=y+gap. After division by x^(k+1)y^k this is the
-- lower bound for y^(-k)-x^(-k) from the last endpoint.
theorem dropBound (y gap k : Nat) :
    (y+gap)*y^k + k*gap*y^k ≤ (y+gap)*(y+gap)^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h₁ := Nat.mul_le_mul_right (y+gap) ih
    rw [Nat.pow_succ, Nat.pow_succ]
    have eq : (y+gap)*y^k*(y+gap) + k*gap*y^k*(y+gap) =
        (y+gap)*(y^k*y)+(k+1)*gap*(y^k*y)+(k+1)*gap^2*y^k := by grind
    rw [Nat.add_mul, eq, Nat.mul_assoc (y+gap) ((y+gap)^k) (y+gap)] at h₁
    exact Nat.le_trans (Nat.le_add_right _ _) h₁

-- A=a/b, n=k+1, X=a+2bj(j+1), Y=a+2bj(j-1).
-- One spin is bounded by the difference of consecutive reciprocal powers.
theorem spinStep (y b j k : Nat) (hj : 1 ≤ j) :
    3*(y+4*j*b)*y^k + 4*k*b*(2*j+1)*y^k ≤
    3*(y+4*j*b)*(y+4*j*b)^k := by
  have base := Nat.mul_le_mul_left 3 (dropBound y (4*j*b) k)
  have hs : 2*j+1 ≤ 3*j := by omega
  have hh := Nat.mul_le_mul_right (y^k) (Nat.mul_le_mul_left (4*k*b) hs)
  have he : 4*k*b*(3*j)*y^k = 3*(k*(4*j*b)*y^k) := by grind
  rw [he] at hh
  rw [Nat.mul_add, ← Nat.mul_assoc 3 (y+4*j*b) (y^k),
    ← Nat.mul_assoc 3 (y+4*j*b) ((y+4*j*b)^k)] at base
  exact Nat.le_trans (Nat.add_le_add_left hh _) base

theorem constantAtScale (a b n m : Nat) (hn : a ≤ b*n) (hm : a ≤ b*m) :
    16*(4*b*n+3*a)*(4*b*m+3*a) ≤ 49*(4*b*n)*(4*b*m) := by
  have h := Nat.mul_le_mul_left 16 (Nat.mul_le_mul
      (show 4*b*n+3*a ≤ 7*(b*n) by rw [Nat.mul_assoc]; omega)
      (show 4*b*m+3*a ≤ 7*(b*m) by rw [Nat.mul_assoc]; omega))
  grind

#print axioms adjacent
#print axioms oddCost
#print axioms dropBound
#print axioms spinStep
#print axioms constantAtScale
end SpinBounds
