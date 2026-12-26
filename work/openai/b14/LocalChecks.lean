import Init

/- Finite algebra only. All rational identities have cleared denominators.
   No nonlinear analytic or measure-theoretic claims are axioms here. -/
namespace LocalChecks

theorem clipping (A D J T I : Rat) (hd : D = T - A) (hj : J ≤ I + A) :
    A + J + 2*D ≤ I + 2*T := by grind

-- Cardinalities of A, B and their intersection. In each case the desired
-- nonempty difference follows from its strict size inequality.
theorem oppositeSizes (a b s : Nat) (ha : s < a) (hb : b ≤ s) : b < a := by omega

theorem shortSize (a b ab s : Nat) (ha : a ≤ s) (hb : s ≤ b)
    (hj : ab + 1 ≤ a) : ab < b := by omega

theorem fullSize (a b ab : Nat) (hs : a ≤ b + 1)
    (hij : ab + 2 ≤ a) : ab < b := by omega

def improves (c j d c' j' d' : Rat) : Prop :=
  c' + j' + 2*d' ≤ c + j + 2*d ∧ (j' < j ∨ (j' = j ∧ d' < d))

theorem oppositeEdit (c j d c' e : Rat) (he : 0 < e) (hc : c' ≤ c + 2*e) :
    improves c j d c' (j-2*e) d := by unfold improves; grind

theorem shortEdit (c j d c' e : Rat) (he : 0 < e) (hc : c' ≤ c + 3*e) :
    improves c j d c' (j-e) (d-e) := by unfold improves; grind

theorem marginalEdit (c j d c' e : Rat) (he : 0 < e) (hc : c' ≤ c + 4*e) :
    improves c j d c' j (d-2*e) := by unfold improves; grind

theorem treeBound (R V W : Rat)
    (hW : 22*W ≤ R + 2*V) (h : R ≤ 4*V + W) : 7*R ≤ 30*V := by grind

theorem localProjection (p u q a g b : Rat) :
    2*g*((u*g-p*a)-(q*b-u*g)) + (p-2*u+q)*g^2
      - p*(g-a)^2 - q*(g-b)^2 = 2*u*g^2 - p*a^2 - q*b^2 := by grind

theorem secondDifference (j n : Int) :
    2*(j*(n-j)) - (j-1)*(n-(j-1)) - (j+1)*(n-(j+1)) = 2 := by grind

theorem futureSquare (K a b : Rat) :
    K*a^2 - 2*K*a*b + K*b^2 = K*(a-b)^2 := by grind

theorem residual (b r m a : Int) :
    b^2*(r*b - m*(b-1)*a) =
      (b-1)*(r*b^2+m*r-m*b^2*a) + r*(b*(b-m)+m) := by grind

-- Labels 0=p, 1=d, 2=a, 3=b. List all two-subsets in opposite pairs.
-- A valid slot choice contains at least one singleton, hence first index < 2.
def choices : List (Nat × Nat) := [(1,3),(0,2),(1,2),(0,3),(0,1),(2,3)]
def slots := choices.filter (fun s => decide (s.1 < 2))
def meet (s t : Nat × Nat) : Bool :=
  s.1 == t.1 || s.1 == t.2 || s.2 == t.1 || s.2 == t.2
def adjacency := slots.map (fun s => slots.map (fun t => (s != t) && meet s t))

theorem graphCheck :
    slots = [(1,3),(0,2),(1,2),(0,3),(0,1)] ∧
    adjacency = [[false,false,true,true,true],[false,false,true,true,true],
                 [true,true,false,false,true],[true,true,false,false,true],
                 [true,true,true,true,false]] := by decide +kernel

-- The auxiliary sixth weight ab is outside the transport graph.
-- We compare the five-vertex form with the enlarged six-vertex form.
def cross (a b c d : Rat) : Rat :=
  (a-c)^2 + (a-d)^2 + (b-c)^2 + (b-d)^2

def energy (a b c d e f : Rat) : Rat :=
  cross a b c d + cross a b e f + cross c d e f

def slotEnergy (a b c d e : Rat) : Rat :=
  cross a b c d + (a-e)^2 + (b-e)^2 + (c-e)^2 + (d-e)^2

theorem slotDecomposition (a b c d e : Rat) :
    2*slotEnergy a b c d e =
      3*((a-b)^2 + (c-d)^2) + 2*((a+b)-(c+d))^2 +
      (a+b-2*e)^2 + (c+d-2*e)^2 := by
  unfold slotEnergy cross
  grind

theorem slotWitness (m c : Rat) :
    slotEnergy m (-m) c (-c) 0 = 6*(m^2+c^2) := by
  unfold slotEnergy cross
  grind

theorem slotLoss (m c : Rat) :
    4*(m^2+c^2)^2 - (2*(m+c)+2*c)*c*(6*(m^2+c^2)) =
    4*(m^2+c^2)*(m^2-3*m*c-5*c^2) := by grind

theorem slotExample :
    (2*(6^2+1))^2 > (2*(6+1)+2)*slotEnergy 6 (-6) 1 (-1) 0 := by decide +kernel

theorem oddEnergy (a b c d e f : Rat) :
    energy a b c d e f =
      2*((a-b)^2 + (c-d)^2 + (e-f)^2)
        + ((a+b)-(c+d))^2 + ((a+b)-(e+f))^2 + ((c+d)-(e+f))^2 := by
  unfold energy cross
  grind

theorem witnessEnergy (m c : Rat) :
    energy m (-m) c (-c) 0 0 = 8*(m^2+c^2) := by
  unfold energy cross
  grind

theorem demandSquare (m c x y : Rat) :
    (m^2+c^2)*(x^2+y^2) - (m*x+c*y)^2 = (m*y-c*x)^2 := by grind

theorem splitLoss (m c : Rat) : (m-c)^2 - c^2 = m*(m-2*c) := by grind

theorem transportLoss (c x : Rat) :
    4*((6*c+x)^2+c^2)^2 - (2*((6*c+x)+c)+2*c)*c*(8*((6*c+x)^2+c^2)) =
    4*((6*c+x)^2+c^2)*(x^2+8*c*x+5*c^2) := by grind

-- A closed numerical obstruction with C=1 and M=6.
theorem counterexample : (2*(6^2+1))^2 > (2*(6+1)+2)*energy 6 (-6) 1 (-1) 0 0 := by decide +kernel

-- Each disturbed link can spoil at most two selected plaquettes.
theorem parityClass (area m repairs kept biggest : Nat)
    (hm : area ≤ m) (hr : 4*repairs ≤ area)
    (hk : m ≤ kept + 2*repairs) (hb : kept ≤ 16*biggest) :
    m ≤ 32*biggest := by omega

-- A telescoping identity on log partition functions.
theorem fourAxes (a b c d e : Rat) :
    8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) = 16*a-e := by grind

theorem budget : (8+4+2+1 : Rat) * (1/1500) = 1/100 := by decide +kernel

#print axioms clipping
#print axioms oppositeSizes
#print axioms shortSize
#print axioms fullSize
#print axioms oppositeEdit
#print axioms shortEdit
#print axioms marginalEdit
#print axioms treeBound
#print axioms localProjection
#print axioms secondDifference
#print axioms futureSquare
#print axioms graphCheck
#print axioms slotDecomposition
#print axioms slotWitness
#print axioms slotLoss
#print axioms slotExample
#print axioms oddEnergy
#print axioms witnessEnergy
#print axioms demandSquare
#print axioms splitLoss
#print axioms transportLoss
#print axioms residual
#print axioms counterexample
#print axioms parityClass
#print axioms fourAxes
#print axioms budget
end LocalChecks
