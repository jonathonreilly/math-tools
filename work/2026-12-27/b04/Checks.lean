import Std

/- Arithmetic and finite algebra only. No paper's implementation is imported. -/
namespace Scan

-- 616. Upper bound on the squared dual norm, cleared at denominator 730000.
theorem thinMargin :
    (41^2 * 73 + 98 * 21^2 + 100 * 21 * 64 + 100 * 64^2 : Nat) = 709931 ∧
    (709931 : Nat) < 730000 ∧
    (10 * 100^2 : Nat) ≤ 4 * 59 * 21^2 ∧
    (10 * 100^2 : Nat) ≤ 60 * 41^2 ∧
    (24 * 100^2 : Nat) ≤ 60 * 64^2 := by decide +kernel

-- 614. Substitute p/q as a lower bound for the larger golden root.
def compression (L P G : Nat) : Prop :=
  let p : Nat := 809
  let q : Nat := 500
  L * q^P < p^P ∧
  L^2 * (4 * q^(4+G) * p^6 + (p^6+q^6)*p^(4+G)) * q^G <
    4 * p^G * p^(4+G) * p^6

theorem compressionRows :
    (809^2 : Nat) < 809 * 500 + 500^2 ∧
    compression 8 5 6 ∧ compression 20 7 10 ∧ compression 48 9 14 := by
  unfold compression
  decide +kernel

-- 600. Here u = t R(S), w is the integrated insertion, and v = R(S+i).
-- Integer version after clearing common denominators.
theorem insertion (u v w : Nat) (pay : 8*w ≥ 7*15*u) (row : v + 4*u = w) :
    v ≥ 8*u := by omega

-- 611 transfer. If each cumulative count is bounded by B^k, Abel summation
-- charges at most (B-1) B^(k-1) T^(-k) in shell k, for inverse scale T.
-- The following polynomial identity sums that majorant with no division.
def numer (B T : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => T * numer B T k + (B-1)*B^k

theorem shellIdentity (B T k : Nat) :
    T * numer B T k + (B-1)*B^k =
    B * numer B T k + (B-1)*T^k := by
  induction k with
  | zero => simp [numer]
  | succ k ih =>
    simp only [numer, Nat.pow_succ]
    conv =>
      lhs
      rw [ih]
    simp only [Nat.mul_add]
    ac_rfl

-- Count excited states only. A k is their cumulative count through shell k.
def actual (A : Nat → Nat) (T : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => T * actual A T k + (A (k+1) - A k)

theorem cumulative (A : Nat → Nat) (B T k : Nat)
    (hb : 1 ≤ B) (ht : 1 ≤ T) (init : A 0 = 0)
    (inc : ∀ j, A j ≤ A (j+1)) (cap : ∀ j, A j + 1 ≤ B^j) :
    actual A T k + (B^k - (A k + 1)) ≤ numer B T k := by
  induction k with
  | zero => simp [actual, numer, init]
  | succ j ih =>
    have scaled := Nat.mul_le_mul_left T ih
    rw [Nat.mul_add] at scaled
    have keep := Nat.mul_le_mul_right (B^j - (A j + 1)) ht
    rw [Nat.one_mul] at keep
    have growth : B^(j+1) = (B-1)*B^j + B^j := by
      rw [Nat.pow_succ, Nat.mul_comm, Nat.sub_mul, Nat.one_mul]
      have lower := Nat.mul_le_mul_right (B^j) hb
      rw [Nat.one_mul] at lower
      omega
    have h := inc j
    have c := cap j
    have d := cap (j+1)
    simp only [actual, numer]
    omega

theorem shellCost (B T k : Nat) (h : B + 3000*(B-1) ≤ T) :
    3000 * numer B T k ≤ T^k := by
  by_cases e : B = 1
  · subst B
    have hz : numer 1 T k = 0 := by
      induction k with
      | zero => rfl
      | succ n ih => simp [numer, ih]
    simp [hz]
  by_cases z : B = 0
  · subst B
    have hz : numer 0 T k = 0 := by
      induction k with
      | zero => rfl
      | succ n ih => simp [numer, ih]
    simp [hz]
  have s := shellIdentity B T k
  have r := Nat.mul_le_mul_right (numer B T k) h
  rw [Nat.add_mul, Nat.mul_assoc] at r
  have q : (B-1)*(3000*numer B T k) ≤ (B-1)*T^k := by
    rw [← Nat.mul_assoc, Nat.mul_comm (B-1) 3000, Nat.mul_assoc]
    omega
  exact Nat.le_of_mul_le_mul_left q (by omega)

-- Weighted increments for four successive doublings. Each hypothesis
-- represents a scalar log loss already bounded above by twice 1/3000.
theorem boxBudget (a b c d scale : Int)
    (ha : 3000*a ≤ 2*scale) (hb : 3000*b ≤ 2*scale)
    (hc : 3000*c ≤ 2*scale) (hd : 3000*d ≤ 2*scale) :
    100*(8*a+4*b+2*c+d) ≤ scale := by omega

-- 590, b = 1. A(n) = 3^n times the variation of the monomial of odd degree n.
-- With w = s^2 the recurrence below evaluates A(1), A(3), A(5), A(7).
def oddNext (w prev cur : Int) : Int :=
  (2+16*w)*cur - (10*w-1)^2*prev

def variationCheck (w : Int) : Int :=
  let a := 4*w-1
  let b := 44*w^2-16*w-1
  let c := oddNext w a b
  let d := oddNext w b c
  1719*3^6*a - 19305*3^4*b + 56862*3^2*c - 41553*d +
    3^7*(73+2204*(2*w^2-w)^2)

theorem variationNodes :
    ([0,1,2,3,4].map variationCheck) = [0,0,0,0,0] := by decide +kernel

-- 590. Integer weights proportional to the three quadrature masses.
def qa : Nat := 567 * 5115 * 660
def qb : Nat := 2888 * 1364 * 660
def qc : Nat := 13 * 1364 * 5115
def qt : Nat := 1364 * 5115 * 660

theorem quadrature :
    qa + qb + qc = qt ∧
    4 * (qb*31 + qc*76) = qt*76 ∧
    44 * (qb*31^2 + qc*76^2) = 5*qt*76^2 ∧
    1672 * (qb*31^3 + qc*76^3) = 97*qt*76^3 := by
  unfold qa qb qc qt
  decide +kernel

#print axioms thinMargin
#print axioms compressionRows
#print axioms insertion
#print axioms shellIdentity
#print axioms cumulative
#print axioms shellCost
#print axioms boxBudget
#print axioms variationNodes
#print axioms quadrature
end Scan
