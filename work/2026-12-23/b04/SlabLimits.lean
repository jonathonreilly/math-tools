import Std

/- Common denominator cleared. s and r are the visible second fourth
   power and the residual. c is the sum of squares of later fourth powers.
   t is the leading fourth power. -/
namespace SlabLimits

theorem compare (s r c : Nat) :
    (s+r)^2 + c ≤ 2 * (s^2 + r^2 + c) := by
  cases Nat.le_total s r with
  | inl h =>
    obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le h
    subst r
    have hh : 0 ≤ u*u := Nat.zero_le _
    grind
  | inr h =>
    obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le h
    subst s
    have hh : 0 ≤ u*u := Nat.zero_le _
    grind

theorem sufficient (s r c t : Nat)
    (h : 6000 * (s^2 + r^2 + c) ≤ t^2) :
    3000 * ((s+r)^2 + c) ≤ t^2 := by
  have := compare s r c
  omega

/- Transfer e from the residual to the lower fourth power v of
   an additional resolved mode. s denotes the second one. -/
theorem improve (s v e r : Nat) (hv : v ≤ s) :
    (s+r)^2 + (v+e)^2 ≤ (s+(e+r))^2 + v^2 := by
  have h := Nat.mul_le_mul_right e hv
  have h' : 0 ≤ r*e := Nat.zero_le _
  grind

/- A new mode with fourth power e taken from r+e strictly improves
   the estimate whenever e,s > 0. -/
theorem strictGain (s e r : Nat) (hs : 0 < s) (he : 0 < e) :
    (s+r)^2 + e^2 < (s+(e+r))^2 := by
  have h := Nat.mul_pos hs he
  have h' : 0 ≤ r*e := Nat.zero_le _
  grind

/- If x = a/b lies between 1/2997 and 1, then
   2x/(1+x)^2 is at least 1/1500. -/
theorem rejects (a b : Nat) (hl : b ≤ 2997*a) (hh : a ≤ b) :
    (a+b)^2 ≤ 3000*a*b := by
  have h₁ := Nat.mul_le_mul_right b hl
  have h₂ := Nat.mul_le_mul_right a hh
  grind

/- In the full geometric band test, p=r+t+others and the
   projected mass u is at least p-r. -/
theorem band (r t p u : Nat) (ht : 0 < t)
    (hr : 3000*r^2 ≤ t^2) (htp : r+t ≤ p)
    (hu : p ≤ u+r) : 54*p < 55*u := by
  have hn : 54*r < t := by
    apply Nat.lt_of_not_ge
    intro h
    have he := Nat.pow_le_pow_left h 2
    have hrp : 0 < r := by omega
    have hx := Nat.mul_pos hrp hrp
    grind
  omega

theorem windowFails (u p : Nat) (h : 54*p < 55*u) :
    ¬ (324*u ≤ 300*p) := by omega

/- At K=diag(1,1/16), a trial with squared overlaps 24/25,1/25.
   For a lower leading value a/b, multiply the moment residual by
   16^4 b^4. The same test accepts L/C but rejects C. -/
def enough (a b : Nat) : Prop :=
    3000 * ((16^4+1)*b^4 - 16^4*a^4)^2 ≤ (16^4*a^4)^2

theorem mixedTrial :
    24*16 + 1 = (385 : Nat) ∧ 24*16^2 + 1 = (6145 : Nat) ∧
    385^2 < (25 : Nat)*6145 ∧
    enough 6145 (16*385) ∧ ¬ enough 385 (25*16) := by
  unfold enough
  decide

/- On the diagonal two-state example let w_j = 1 + (3/10)^j.
   For the square root marginal, p4/L^2 = w4^3 / w6^2
   while p4/(L/C)^4 = w4*w5^4 / w6^4.
   Clearing powers of ten gives the integers below. -/
def w (j : Nat) := 10^j + 3^j

theorem marginalTrial :
    (w 6)^2 ≤ (w 4)^3 ∧
    3000 * ((w 4)^3 - (w 6)^2)^2 > (w 6)^4 ∧
    (w 6)^4 ≤ w 4 * (w 5)^4 ∧
    3000 * (w 4 * (w 5)^4 - (w 6)^4)^2 ≤ (w 6)^8 := by decide

#print axioms compare
#print axioms sufficient
#print axioms improve
#print axioms strictGain
#print axioms rejects
#print axioms band
#print axioms windowFails
#print axioms mixedTrial
#print axioms marginalTrial
end SlabLimits
