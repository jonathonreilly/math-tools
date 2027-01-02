import Init

def fact : Nat → Nat
| 0 => 1
| n+1 => (n+1)*fact n

def expSum (x : Rat) : Nat → Rat
| 0 => 1
| n+1 => expSum x n + x^(n+1)/((fact (n+1)):Rat)

theorem freeMode :
  let x : Rat := 22/7
  x < 12 ∧ expSum x 10 + x^11/((fact 11):Rat)/(1-x/12) < 24 ∧
  (62/1000:Rat) < 2/(24+1) := by decide +kernel
#print axioms freeMode
