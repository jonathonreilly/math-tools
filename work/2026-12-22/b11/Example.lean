import Std
namespace Reading.Example
-- K = diag(1,1/4,1/10), P keeps (200,0,1) and (0,1,0).
-- These are exact scalar checks after hand diagonalization.
def b : Rat := (1+1/4+1/10)^2 / (1+(1/4)^2+(1/10)^2)
def t : Rat := (1/4)^7+(1/10)^7
def p : Rat := ((1+40000*(1/10)^7)/40001)/(1+t)
def r : Rat := 11/40
def d : Rat := 1-(1/4)/r

theorem calibration :
    (1/4 : Rat) < (40000+1/10)/40001 ∧
    (1/4 : Rat) < r ∧ r < 1 ∧ d = 1/11 ∧
    3000 * (r^6 * (b-1)) ≤ 1 ∧ 3001*p ≤ d ∧
    1 < 6000 * (r^6 * (b-1)) ∧ d < 6002*p ∧
    3000*t ≤ 1 := by decide +kernel

#print axioms calibration
end Reading.Example
