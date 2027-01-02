import Std

/- Algebra in the quotient by terms of relative degree >= 3.
   All multiplication laws used are hypotheses. No analytic inputs. -/
namespace Jet

def repeatMul {X : Type} [Mul X] (a : X) : Nat → X
  | 0 => a
  | n+1 => repeatMul a n * a

-- Products here have n+2 factors. No trace estimates are needed to discard
-- a second-order correction orthogonal to the leading projection.
theorem orthogonal {X : Type} [Mul X] [Add X] [Zero X]
    (assoc : ∀ x y z : X, x * y * z = x * (y * z))
    (addMul : ∀ x y z : X, (x+y)*z = x*z + y*z)
    (mulAdd : ∀ x y z : X, x*(y+z) = x*y + x*z)
    (addZero : ∀ x : X, x+0 = x)
    (mulZero : ∀ x : X, x*0 = 0)
    (a e : X) (ae : a*e = 0) (ea : e*a = 0) (ee : e*e = 0) (n : Nat) :
    repeatMul (a+e) (n+1) = repeatMul a (n+1) := by
  induction n with
  | zero =>
    simp only [repeatMul, addMul, mulAdd, ae, ea, ee, addZero]
  | succ n ih =>
    change repeatMul (a+e) (n+1) * (a+e) = repeatMul a (n+1) * a
    rw [ih, mulAdd, repeatMul,
        assoc _ a e, ae, mulZero, addZero]

-- Trace of the n+1 power of a perturbed identity for a square-zero perturbation.
theorem linearTrace {X : Type} [Mul X] [Add X] [Zero X]
    (assoc : ∀ x y z : X, x * y * z = x * (y * z))
    (addMul : ∀ x y z : X, (x+y)*z = x*z + y*z)
    (mulAdd : ∀ x y z : X, x*(y+z) = x*y + x*z)
    (addZero : ∀ x : X, x+0 = x)
    (i b : X) (ri : ∀ x, x*i = x) (ib : i*b = b) (bb : b*b = 0)
    (tr : X → Rat) (lin : ∀ x y, tr (x+y) = tr x + tr y) (n : Nat) :
    tr (repeatMul (i+b) n) = tr i + ((n : Rat)+1)*tr b := by
  have aux (m : Nat) : repeatMul (i+b) m * b = b := by
    induction m with
    | zero => rw [repeatMul, addMul, ib, bb, addZero]
    | succ m ih => rw [repeatMul, assoc, addMul i b b, ib, bb, addZero, ih]
  induction n with
  | zero => rw [repeatMul, lin]; grind
  | succ n ih =>
    rw [repeatMul, mulAdd, ri, aux, lin, ih]
    grind

-- Haar moments m2,m4 of the real action variable X.
-- (E_z X)/z = m2 + (m4/6 - m2^2/2) z^2 + ...
-- Var_z(X) = m2 + (m4/2 - 3 m2^2/2) z^2 + ...
def step (m2 m4 : Rat) := (m4/6 - m2*m2/2)/m2
def variance (m2 m4 : Rat) := (m4/2 - 3*m2*m2/2)/m2
theorem su2 : 4 * step (1/4) (1/8) + variance (1/4) (1/8) = -7/24 := by decide +kernel
-- For U(1) the mean variance of the cosine and sine probes loses (E_z X)^2.
theorem circle : 4 * step (1/2) (3/8) - (1/2:Rat)^2 = -3/4 := by decide +kernel

theorem opposed (h : Rat) :
    (3/5 - 2*h/35)*(4/7 + h/35) = 12/35 - 19*h/1225 - 2*h^2/1225 := by
  grind

theorem cyclicShift (x : Rat) : (x^2*x-1) = (x-1)*(x^2+x+1) := by grind

-- A pair of independent copies produces the centered covariance.
theorem centered (p q r s : Rat) :
    (p-r)*(q-s) = p*q+r*s-p*s-r*q := by grind

theorem layerSum (n x : Rat) :
    2 * (8*(3*n^3) + 4*(6*n^3) + 2*(12*n^3) + 24*n^3) * x =
    192 * n^3 * x := by grind

#print axioms centered
#print axioms layerSum
#print axioms orthogonal
#print axioms linearTrace
#print axioms su2
#print axioms circle
#print axioms opposed
#print axioms cyclicShift
end Jet
