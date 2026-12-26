import Init

/- Independent finite checks for papers 19 and 25, and the transfer thresholds.
All scheduling entries are thousandths. Errors are millionths.
For each triple (A,B,H), H is the helper. -/
namespace Audit
def sigma2 (p : Nat) := 1+p+p^2
def sigma4 (p : Nat) := 1+p+p^2+p^3+p^4
theorem abundant :
    sigma2 5 * sigma2 7 * sigma2 11 * sigma2 19 * sigma2 31 *
      14 * 38 * 42 * 44 > 2 * ((5*7*11*19*31)^2 * 13*37*41*43) := by decide
theorem forcedFactors :
    sigma2 5 = 31 ∧ sigma2 11 = 7*19 ∧ sigma2 2801 = 37*43*4933 ∧
    sigma2 17351 = 13*1063*21787 ∧ sigma4 21787 % 41 = 0 := by decide

abbrev State := Int × Int × Int
abbrev Job := State × State
def jobs : List Job :=
  [((529,471,0),(1000,1000,1)),
   ((690,0,310),(690,1,1000)), ((304,0,696),(1000,1,1000)),
   ((625,0,375),(625,1,1000)), ((375,0,625),(1000,1,1000)),
   ((500,0,500),(500,1,1000)), ((500,0,500),(1000,1,1000)),
   ((11,0,989),(1000,1,1000)),
   ((0,736,264),(1,736,1000)), ((0,254,746),(1,1000,1000)),
   ((0,695,305),(1,695,1000)), ((0,305,695),(1,1000,1000)),
   ((0,625,375),(1,625,1000)), ((0,375,625),(1,1000,1000)),
   ((0,500,500),(1,500,1000)), ((0,500,500),(1,1000,1000))]
def valid (j : Job) : Bool :=
  let ((a,b,c),(d,e,f)) := j
  a+b+c == 1000 && [a,b,c].all (0 ≤ ·) && [d,e,f].all (fun u => 0 < u && u ≤ 1000)
theorem dataOK : jobs.length = 16 ∧ jobs.all valid = true := by decide
def step (z : State) (j : Job) (i : Fin 3) : State :=
  let ((a,b,c),(d,e,f)) := j
  (z.1 + d*(a - if i == 0 then 1000 else 0),
   z.2.1 + e*(b - if i == 1 then 1000 else 0),
   z.2.2 + f*(c - if i == 2 then 1000 else 0))
def loss (z : State) : Nat := max z.1.natAbs (max z.2.1.natAbs z.2.2.natAbs)
def feasible (z : State) (input : List Job) (choices : List (Fin 3)) (cap : Nat) : Bool :=
  match input, choices with
  | [], [] => true
  | j::js, i::is => let next := step z j i
                    loss next ≤ cap && feasible next js is cap
  | _, _ => false
def search (z : State) (input : List Job) (cap : Nat) : Bool :=
  match input with
  | [] => true
  | j::js => [0,1,2].any fun i : Fin 3 =>
      let next := step z j i
      loss next ≤ cap && search next js cap
theorem complete (cap : Nat) (js : List Job) (z : State) (is : List (Fin 3))
    (h : feasible z js is cap = true) : search z js cap = true := by
  induction js generalizing z is with
  | nil => rfl
  | cons j js ih =>
    cases is with
    | nil => simp [feasible] at h
    | cons i is =>
      simp only [feasible, Bool.and_eq_true] at h
      rw [search, List.any_eq_true]
      exact ⟨i, by simp; omega, by rw [Bool.and_eq_true]; exact ⟨h.1, ih _ _ h.2⟩⟩
set_option maxRecDepth 6000
set_option maxHeartbeats 1000000
theorem noBetter : search (0,0,0) jobs 1004999 = false := by decide
theorem optimalLower (is : List (Fin 3)) :
    feasible (0,0,0) jobs is 1004999 ≠ true := by
  intro h
  have hh := complete _ _ _ _ h
  rw [noBetter] at hh
  contradiction
theorem attained :
    feasible (0,0,0) jobs [0,0,2,0,2,0,2,2,1,1,2,1,2,1,2,2] 1005000 = true := by decide

-- With two relative losses <= 1/6100, a sufficient purity ratio
-- is ((6099/6100)^2 * (6098/6100)). Clear the denominators.
theorem traceBudget :
  100 * (8+4+2+1) * (6100^3 - 6099^2*6098) ≤ 6099^2*6098 := by decide
theorem wedgeBudget : 100 * (8+4+2+1) * 2 = 3002 - 2 := by decide
#print axioms abundant
#print axioms forcedFactors
#print axioms dataOK
#print axioms optimalLower
#print axioms attained
#print axioms traceBudget
#print axioms wedgeBudget
end Audit
