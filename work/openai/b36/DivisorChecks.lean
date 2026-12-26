import Std

/- Finite algebra in the composite-modulus argument. The collision counts,
   character identities and the asymptotic supply of pairs are external. -/
namespace DivisorChecks

def mass (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => mass f n + f n

-- For bad moduli use r = 1/d, w = d^(-theta), c = off-diagonal
-- collision mass, b = y^(theta-1). Count each colliding pair with multiplicity.
theorem reciprocalCost (r w c : Nat → Rat) (n : Nat) (b : Rat) (hb : 0 ≤ b)
    (h : ∀ i, i < n → r i ≤ b * w i ∧ w i ≤ 2 * c i) :
    mass r n ≤ 2 * b * mass c n := by
  induction n with
  | zero => simp [mass] <;> grind
  | succ n ih =>
    have hi := ih (fun i hlt => h i (by omega))
    have hn := h n (by omega)
    have hw := Rat.mul_le_mul_of_nonneg_left hn.2 hb
    rw [mass, mass]
    grind

-- The larger-sieve count uses the probability of a diagonal collision once.
theorem offDiagonal (diagonal c w : Rat)
    (hs : 2 * diagonal ≤ w) (hb : w < c) : w ≤ 2*(c-diagonal) := by
  grind

-- Supremum times quadratic mass, applied on a primitive frequency row.
theorem cubeRow (f : Nat → Rat) (k : Nat) (a : Rat)
    (h : ∀ j, j < k → f j ≤ a) :
    mass (fun j => f j ^ 3) k ≤ a * mass (fun j => f j ^ 2) k := by
  induction k with
  | zero => simp [mass] <;> grind
  | succ k ih =>
    have hi := ih (fun j hj => h j (by omega))
    have hk := h k (by omega)
    have sq : 0 ≤ f k ^ 2 := by
      by_cases pos : 0 ≤ f k
      · have := Rat.mul_nonneg pos pos
        grind
      · have neg : 0 ≤ -f k := by grind
        have := Rat.mul_nonneg neg neg
        grind
    have hh := Rat.mul_le_mul_of_nonneg_right hk sq
    rw [mass, mass]
    grind

-- At modulus d, cap = sqrt(d)*c_d and quadratic mass is at most d*c_d.
-- 'budget' majorizes their product. Only nonconstant frequencies are listed.
theorem divisors (f : Nat → Nat → Rat) (k : Nat → Nat) (cap : Nat → Rat)
    (budget : Rat) (n : Nat)
    (rows : ∀ i, i < n →
      (∀ j, j < k i → f i j ≤ cap i) ∧
      cap i * mass (fun j => f i j ^ 2) (k i) ≤ budget) :
    mass (fun i => mass (fun j => f i j ^ 3) (k i)) n ≤ (n : Rat)*budget := by
  induction n with
  | zero => simp [mass] <;> grind
  | succ n ih =>
    have hi := ih (fun i hj => rows i (by omega))
    have hn := rows n (by omega)
    have hr := cubeRow (f n) (k n) (cap n) hn.1
    rw [mass, Rat.natCast_add, Rat.natCast_ofNat]
    grind

-- If the absolute Fourier error costs less than one, inversion gives
-- positive mass. Shape of inversion and its triangle bound are hypotheses.
theorem positiveMass (err upper prob v : Rat)
    (h : -upper ≤ err) (hb : upper < 1) (hv : 0 < v)
    (hF : v*prob = 1+err) : 0 < prob := by
  apply Classical.byContradiction
  intro hneg
  have hx : prob ≤ 0 := Rat.not_lt.mp hneg
  have hm := Rat.mul_le_mul_of_nonneg_left hx (show 0 ≤ v by grind)
  grind

-- M = m^(A-1), U = m^A. No error from rounding the digit downward.
theorem digit (x d M U : Nat) (hd : 0 < d) (hm : 0 < M)
    (lo : x ≤ d*U) (hi : d*M ≤ x) :
    x / d ≤ U ∧ x % d * M < x ∧ d * (x / d) + x % d = x := by
  have ha := Nat.mul_div_le x d
  have hb := Nat.mod_lt x hd
  have hc := Nat.mul_lt_mul_of_pos_right hb hm
  exact ⟨Nat.le_of_mul_le_mul_left (Nat.le_trans ha lo) hd,
    Nat.lt_of_lt_of_le hc hi, Nat.div_add_mod x d⟩

-- Work in units of 1/log 2. C solves (A-1)(C-1) = 12 lambda A.
theorem coefficient (A eps C : Rat)
    (h : (A-1)*(C-1) = 12*(3/4+2*eps)*A) :
    (A-1)*(C-10) = 9+24*eps*A := by
  grind

#print axioms reciprocalCost
#print axioms offDiagonal
#print axioms cubeRow
#print axioms divisors
#print axioms positiveMass
#print axioms digit
#print axioms coefficient
end DivisorChecks
