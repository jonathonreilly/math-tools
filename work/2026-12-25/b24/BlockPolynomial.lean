import Std
/- Exact evaluator of the mixed-word polynomial without subtracting nearly
   equal large numbers. Inputs are scaled nonnegative integers.
   The division-free identities are homogeneous, so one common denominator
   can be cleared for rational inputs. -/
structure Block where
  ul : Nat
  ur : Nat
  ll : Nat
  lr : Nat

def mpow (b c d : Nat) : Nat → Block
  | 0 => ⟨1, 0, 0, 1⟩
  | n+1 =>
    let p := mpow b c d n
    ⟨p.ul*b+p.ur*c, p.ul*c+p.ur*d, p.ll*b+p.lr*c, p.ll*c+p.lr*d⟩

def coeff (b c d : Nat) : Nat → Block
  | 0 => ⟨0, 0, 0, 0⟩
  | n+1 =>
    let z := coeff b c d n
    ⟨z.ul*b+z.ur, b^n+c^2*z.ul+z.ur*d, z.ll*b+d^n+c^2*z.lr, z.ll+z.lr*d⟩

theorem mixed (b c d n : Nat) :
    let p := mpow b c d n
    let z := coeff b c d n
    p.ul = b^n + c^2*z.ul ∧ p.ur = c*z.ur ∧
    p.ll = c*z.ll ∧ p.lr = d^n + c^2*z.lr := by
  induction n with
  | zero => simp [mpow, coeff]
  | succ n ih =>
    dsimp only at ih ⊢
    obtain ⟨a, f, g, h⟩ := ih
    simp only [mpow, coeff, a, f, g, h, Nat.pow_succ b n, Nat.pow_succ d n]
    constructor
    · grind
    constructor
    · grind
    constructor <;> grind

theorem mixedTrace (b c d n : Nat) :
    (mpow b c d n).ul + (mpow b c d n).lr =
      b^n + d^n + c^2*((coeff b c d n).ul + (coeff b c d n).lr) := by
  obtain ⟨a, _, _, h⟩ := mixed b c d n
  rw [a,h,Nat.mul_add]
  omega

-- A free nonzero transverse mode in a shape with spatial length 2D
-- supplies a weight above 1/81. S and V are scaled first and second
-- moments. Here a is the correspondingly scaled largest weight.
theorem freeRatio (a S V : Nat) (h : 82 * a ≤ 81 * S) (hV : V ≤ a*S) :
    82*V ≤ 81*S^2 := by
  calc
    _ ≤ 82 * (a*S) := Nat.mul_le_mul_left _ hV
    _ = (82*a)*S := (Nat.mul_assoc _ _ _).symm
    _ ≤ (81*S)*S := Nat.mul_le_mul_right _ h
    _ = _ := by rw [Nat.mul_assoc, Nat.pow_two]
theorem modeConstants : 3^4 = 81 ∧ 82 < (100:Nat) := by decide

#print axioms mixedTrace
#print axioms freeRatio
#print axioms modeConstants
