import Init

/- The six-score experiment. The report, its indicator decompositions and
   its pointwise squared error are defined before counting grouped outcomes.
   The five leaf coordinates are ordered by increasing target. -/
namespace PredictionCheck

inductive Slot where
  | a | b | c | d | e
  deriving DecidableEq
open Slot

structure Leaves where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  deriving DecidableEq

def goal : Leaves := ⟨-3,-1,1,3,5⟩
def get (z : Leaves) : Slot → Int
  | a => z.a | b => z.b | c => z.c | d => z.d | e => z.e
def fixSlot (z : Leaves) : Slot → Leaves
  | a => {z with a := goal.a} | b => {z with b := goal.b}
  | c => {z with c := goal.c} | d => {z with d := goal.d}
  | e => {z with e := goal.e}
def sum (z : Leaves) : Int := z.a + z.b + z.c + z.d + z.e
def pick (u : Int) : Slot :=
  if u = -5 then a else if u = -3 then b else if u = -1 then c
  else if u = 3 then e else d

inductive Report where
  | ordinary (t : Int) (restored : Leaves)
  | allPass
  | failed
  deriving DecidableEq

def report (u : Int) (z : Leaves) : Report :=
  if z = goal then .allPass
  else if fixSlot z (pick u) = goal then .failed
  else .ordinary u (fixSlot z (pick u))

def predict : Report → Int
  | .ordinary t r => t + sum r - get goal (pick t)
  | .allPass => 5
  | .failed => 3

theorem restore (z : Leaves) (i : Slot) :
    (z = goal ↔ fixSlot z i = goal ∧ get z i = get goal i) ∧
    sum z = sum (fixSlot z i) + get z i - get goal i := by
  cases z
  cases i <;> simp [goal, fixSlot, get, sum] <;> omega

theorem ordinaryCell (u t : Int) (z r : Leaves) :
    report u z = .ordinary t r ↔
      u = t ∧ fixSlot z (pick t) = r ∧ r ≠ goal := by
  have hh := (restore z (pick u)).1
  unfold report
  split <;> simp_all <;> grind

theorem passCell (u : Int) (z : Leaves) :
    report u z = .allPass ↔ z = goal := by
  unfold report
  split <;> simp_all <;> grind

def term (u : Int) (z : Leaves) (i : Slot) : Int :=
  if pick u = i then (if fixSlot z i = goal then 1 else 0) else 0

theorem failedCell (u : Int) (z : Leaves) :
    (if report u z = .failed then (1:Int) else 0) =
    term u z a + term u z b + term u z c + term u z d + term u z e -
      (if z = goal then 1 else 0) := by
  have hh := (restore z (pick u)).1
  unfold report term
  cases h : pick u <;> rw [h] at hh <;> simp <;> grind

def passError (u x : Int) : Int :=
  if x = get goal (pick u) then u else u + x - get goal (pick u) + 2

theorem squaredLoss (u : Int) (z : Leaves) :
    (u + sum z - predict (report u z))^2 =
    if fixSlot z (pick u) = goal then (passError u (get z (pick u)))^2
    else (get z (pick u))^2 := by
  obtain ⟨hh, hs⟩ := restore z (pick u)
  have h5 : sum goal = 5 := by decide +kernel
  unfold report passError
  split <;> simp only [predict] <;> grind

/- Masses are from the independent five-sign count in ScoreCheck.
   Of 32^4 assignments to the four unselected blocks, exactly otherMass
   satisfy their four singleton targets. -/
def scores : List Int := [-5,-3,-1,1,3,5]
def mass (x : Int) : Int :=
  if x = -5 ∨ x = 5 then 1 else if x = -3 ∨ x = 3 then 5
  else if x = -1 ∨ x = 1 then 10 else 0
def otherMass (u : Int) : Int :=
  (([a,b,c,d,e].filter (fun j => j != pick u)).map
    (fun j => mass (get goal j))).prod

def count (f : Int → Int) : Int :=
  (scores.map (fun x => mass x * f x)).sum

def loss : Int := count (fun u => count (fun x =>
   (32^4 - otherMass u)*x^2 + otherMass u*(passError u x)^2))

theorem scoreTable :
    scores.map mass = [1,5,10,10,5,1] ∧
    scores.map (fun u => get goal (pick u)) = [-3,-1,1,3,5,3] ∧
    scores.map otherMass = [500,250,250,500,2500,500] ∧
    count (fun _ => 1) = 32 ∧ count (fun x => x) = 0 ∧
    count (fun x => x^2) = 5*32 := by decide +kernel

theorem totalLoss :
    loss = 5*32^6 - 64000 ∧ 30*32^6 - loss > 25*32^6 := by decide +kernel

#print axioms restore
#print axioms ordinaryCell
#print axioms passCell
#print axioms failedCell
#print axioms squaredLoss
#print axioms scoreTable
#print axioms totalLoss
end PredictionCheck
