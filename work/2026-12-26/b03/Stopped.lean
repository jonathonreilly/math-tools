import Std

open Std Lean.Grind
namespace Stopped
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Rooted tree with conditional likelihood l, conditional squared
-- Hellinger distance h, and remaining predictable variation s.
-- At a stop, r is the square root of l.  The inequalities on h
-- are the conditional Jensen bound and the trivial flux bound.
inductive Tree : R → R → R → Prop where
  | stop (l h r : R) (nonneg : 0 ≤ r) (mass : l = r^2) (cap : l ≤ 6)
      (jensen : (r-1)^2 ≤ h) (flux : h ≤ 1+l)
      (halt : 8*l ≤ 1 ∨ 3 ≤ l ∨ h = (r-1)^2) :
      Tree l h 0
  | step (l h s a b ha hb sa sb : R) (balance : 2*l = a+b)
      (avg : 2*h = ha+hb)
      (cost : 2*s = sa+sb+(a-l)^2+(b-l)^2)
      (left : Tree a ha sa) (right : Tree b hb sb) : Tree l h s

theorem leaf (l h r : R) (nonneg : 0 ≤ r) (mass : l = r^2) (cap : l ≤ 6)
    (jensen : (r-1)^2 ≤ h) (flux : h ≤ 1+l)
    (halt : 8*l ≤ 1 ∨ 3 ≤ l ∨ h = (r-1)^2) :
    (l-1)^2 ≤ 12*h ∧ 2*h ≤ 3*(l-1)^2 := by
  subst l
  have sq := OrderedRing.sq_nonneg (a := r-1)
  have t := OrderedRing.sq_nonneg (a := r)
  have mid := OrderedRing.sq_nonneg (a := r^2)
  have up : 4*r ≤ 10 := by
    have := OrderedRing.sq_nonneg (a := 2*r-5)
    grind
  have le : (r+1)^2 ≤ 12 := by grind
  have work := OrderedRing.mul_nonneg (a := 12-(r+1)^2) (b := (r-1)^2)
    (by grind) sq
  constructor
  · grind
  · rcases halt with low | high | tight
    · grind
    · have := OrderedRing.mul_nonneg (a := r^2-3) (b := 3*r^2+1) (by grind) (by grind)
      grind
    · rw [tight]
      have hp := OrderedRing.mul_nonneg (a := 3*r^2+6*r+1) (b := (r-1)^2) (by grind) sq
      grind +verbose

theorem bounds {l h s : R} (tree : Tree l h s) :
    s+(l-1)^2 ≤ 12*h ∧ 2*h ≤ 3*(s+(l-1)^2) := by
  induction tree with
  | stop l h r rn mass cap j flux halt =>
    have := leaf l h r rn mass cap j flux halt
    grind
  | step l h s a b ha hb sa sb balance avg cost _ _ il ir =>
    have identity : 2*(s+(l-1)^2) = (sa+(a-1)^2)+(sb+(b-1)^2) := by
      have cross : 2*l*l = (a+b)*l := congrArg (fun x => x*l) balance
      grind
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem splitCost (l f : R) :
    (l*(1+f)-l)^2 + (l*(1-f)-l)^2 = 2*l^2*f^2 := by grind

-- After averaging the root inequalities. A is the affinity, B the purity.
theorem purity (s d a b : R) (small : s ≤ 12*d) (big : 2*d ≤ 3*s)
    (dist : d = 2*(1-a)) (base : 0 ≤ a) (lo : a^4 ≤ b) (hi : b ≤ a) :
    s ≤ 24*(1-b) ∧ 1-b ≤ 3*s := by
  have sq := OrderedRing.sq_nonneg (a := a-1)
  have pos := OrderedRing.sq_nonneg (a := a)
  have := OrderedRing.mul_nonneg (a := (a-1)^2) (b := a^2+2*a+3) sq (by grind)
  grind

theorem threshold (s b : R) (budget : 4503*s ≤ 1) (loss : 1-b ≤ 3*s) :
    1500*(1-b) ≤ b := by grind

#print axioms bounds
#print axioms splitCost
#print axioms purity
#print axioms threshold
end Stopped
