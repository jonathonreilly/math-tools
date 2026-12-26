import Init

/- An independent finite example of the observation rule in family 192.
   Enumerate the central sum and the omitted sum, with multiplicities.
   The other four leaf sums are fixed by the event. -/
namespace ScoreCheck

def multiplicity : Nat → Int → Nat
  | 0, t => if t = 0 then 1 else 0
  | n+1, t => multiplicity n (t-1) + multiplicity n (t+1)

def scores : List Int := [-5,-3,-1,1,3,5]
def targets : List Int := [-3,-1,1,3,5]
def select (t : Int) := if t = 5 then 3 else t+2
def fixedCount (a : Int) : Nat :=
  ((targets.filter (fun x => x != a)).map (multiplicity 5)).prod

def weight (t z : Int) : Int :=
  if z = select t then 0 else
    Int.ofNat (multiplicity 5 t * fixedCount (select t) * multiplicity 5 z)

def total (f : Int → Int → Int) : Int :=
  (scores.map (fun t => (scores.map (fun z => weight t z * f t z)).sum)).sum

def residual (t z : Int) := t + z - select t + 2

theorem counts :
    scores.map (multiplicity 5) = [1,5,10,10,5,1] ∧
    (scores.map (multiplicity 5)).sum = 2^5 ∧
    scores.map select = [-3,-1,1,3,5,3] ∧
    targets.sum - 2 = 3 := by decide +kernel

theorem deficit :
    total (fun t z => 5 - (residual t z)^2) = 64000 := by decide +kernel

#print axioms counts
#print axioms deficit
end ScoreCheck
