import Init

/- Standalone finite algebra for the reading notes. No assumptions on Wilson theory
   are introduced. All analytic and probability steps remain outside this file. -/
open Std Lean.Grind

namespace Reading

variable {R : Type} [CommRing R]

-- The two residue determinants in the moving-poles card.
theorem poleMoments (a b z : R) :
    b * (b*z^2 + 2*a*z) - (b*z+a)^2 = -a^2 ∧
    b * (b*z^3 + 3*a*z^2) - (b*z+a)*(b*z^2 + 2*a*z) = -2*z*a^2 := by
  constructor <;> grind

-- Direct verification of the opposite signs in the second order log expansion.
-- Given F=1+cX and P=-log F, F P' = -c, hence p1=-c and 2p2+c*p1=0.
theorem pressureCoefficient (c p1 p2 : R) (h : p1 = -c) (g : 2*p2+c*p1=0) :
    2*p2=c^2 := by grind

-- In the circuit calculation a three-through matching reverses the cyclic order.
-- Each summand has residue j-(l-j) modulo 3.
theorem reverseCounts : ∀ l i : Fin 3,
    ((if (2*0+3-l.val)%3 = i.val then 1 else 0) +
     (if (2*1+3-l.val)%3 = i.val then 1 else 0) +
     (if (2*2+3-l.val)%3 = i.val then 1 else 0) : Nat) = 1 := by decide

-- Four successive doublings on log partition functions.
theorem fourAxes (a b c d e : R) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by grind

-- Any ordering of eight individual direction doublings.
theorem eightSteps (a b c d e f g h i : R) :
    128*(2*a-b)+64*(2*b-c)+32*(2*c-d)+16*(2*d-e)+
      8*(2*e-f)+4*(2*f-g)+2*(2*g-h)+(2*h-i) =
    16*(16*a-e)+(16*e-i) := by grind

-- One block of the determinant comparison: the rank-one term cancels.
theorem rankOne (a b u v e f g h : R) :
    (a*u+e)*(b*v+h) - (a*v+f)*(b*u+g) =
    a*(u*h-v*g) + b*(e*v-f*u) + e*h-f*g := by grind

-- The factor 96 in the coupling derivative, before taking any limit.
theorem volumeDifference (d x y : R) :
    6*(2*d)^4*y - 16*(6*d^4*x) = 96*d^4*(y-x) := by grind

-- Antisymmetric trace expressed by unordered pairs, including multiplicity.
def mass : List R → R
  | [] => 0
  | a::xs => a + mass xs

def squares : List R → R
  | [] => 0
  | a::xs => a*a + squares xs

def pairs : List R → R
  | [] => 0
  | a::xs => a * mass xs + pairs xs

theorem wedgeIdentity (xs : List R) :
    (mass xs)^2 - squares xs = 2*pairs xs := by
  induction xs with
  | nil => simp only [mass, squares, pairs]; grind
  | cons a xs ih => simp only [mass, squares, pairs]; grind

-- Spectrum [m,1,...,1], with m extra entries. Overall scaling cancels in purity.
theorem multiplicity (m : Nat) :
    mass ((m : Int)::List.replicate m (1 : Int)) = 2*(m : Int) ∧
    squares ((m : Int)::List.replicate m (1 : Int)) = (m : Int)^2 + (m : Int) := by
  have aux (k : Nat) : mass (List.replicate k (1 : Int)) = (k : Int) ∧
      squares (List.replicate k (1 : Int)) = (k : Int) := by
    induction k with
    | zero => decide
    | succ k ih => simp only [List.replicate_succ, mass, squares, ih.1, ih.2]; omega
  simp only [mass, squares, (aux m).1, (aux m).2]
  constructor <;> grind

section Ordered
variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- All eigenvalues below the chosen top, in units of that top.
theorem tailSquare (xs : List R) (r : R) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ r) :
    squares xs ≤ r * mass xs := by
  induction xs with
  | nil => simp only [squares, mass]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hsq := OrderedRing.mul_le_mul_of_nonneg_right hx.2 hx.1
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [squares, mass]
    grind

theorem tailBudget (xs : List R) (r H : R)
    (hm : 1 + mass xs ≤ H) (hr : 0 ≤ r)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ r) : squares xs ≤ r*(H-1) := by
  have htail := tailSquare xs r h
  have hmass : mass xs ≤ H-1 := by grind
  have hprod := OrderedRing.mul_le_mul_of_nonneg_left hmass hr
  grind

-- If inverse purity at the earlier time is bounded by H, the trace in
-- units of the largest eigenvalue is at most H.
theorem earlierMass (s q H : R) (hp : 0 < s) (hh : 0 ≤ H)
    (hq : q ≤ s) (hb : s^2 ≤ H*q) : s ≤ H := by
  have hprod := OrderedRing.mul_le_mul_of_nonneg_left hq hh
  apply Classical.byContradiction
  intro h
  have ha : H < s := by grind
  have hlt := OrderedRing.mul_lt_mul_of_pos_right ha hp
  grind

theorem earlierToLater (xs : List R) (r H : R)
    (hp : 0 < 1 + mass xs) (hh : 0 ≤ H) (hr : 0 ≤ r) (hu : r ≤ 1)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ r)
    (hb : (1+mass xs)^2 ≤ H*(1+squares xs))
    (cut : 3000*(r*(H-1)) ≤ 1) : 3000*squares xs ≤ 1 := by
  have hq := tailSquare xs 1 (by
    intro x hx
    have hi := h x hx
    grind)
  have hA := earlierMass (1+mass xs) (1+squares xs) H hp hh (by grind) hb
  have hB := tailBudget xs r H hA hr h
  grind

-- d_i ≤ 2 b_i from the analytic log inequality, with b_i ≤ 1/3000.
theorem boxBudget (x y z w : R)
    (hx : 1500*x ≤ 1) (hy : 1500*y ≤ 1) (hz : 1500*z ≤ 1) (hw : 1500*w ≤ 1) :
    100*(8*x+4*y+2*z+w) ≤ 1 := by grind

end Ordered

#print axioms poleMoments
#print axioms pressureCoefficient
#print axioms reverseCounts
#print axioms fourAxes
#print axioms eightSteps
#print axioms rankOne
#print axioms volumeDifference
#print axioms wedgeIdentity
#print axioms multiplicity
#print axioms tailSquare
#print axioms tailBudget
#print axioms earlierMass
#print axioms earlierToLater
#print axioms boxBudget
end Reading
