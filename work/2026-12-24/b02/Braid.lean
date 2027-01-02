import Init
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000

-- Signed generators numbered from one.
abbrev Word := List Int
def revInv (w : Word) := w.reverse.map Int.neg
def p : Word := [-3,2,1,1,2,4,4,4,3,2]
def q : Word := [-4,3,2,-1,-1,2,1,1,2,2,1,4,4,4,4,4]
def a := revInv p ++ [4] ++ p
def b := revInv q ++ [4,3,2,1,1,2,3,4] ++ q

-- x ↦ sign*x + offset (mod 3), with sign = 1 or 2
abbrev D := Nat × Nat
def conj (g h : D) : D := (h.1, ((4-h.1)*g.2 + g.1*h.2)%3)
def invD (h : D) : D := (h.1, ((3-h.1)*h.2)%3)
def move (pos : Bool) : Nat → List D → List D
| 0, g::h::t => if pos then conj g h :: g :: t else h :: conj (invD h) g :: t
| i+1, x::t => x::move pos i t
| _, l => l
def H (v : List D) (w : Word) : List D :=
  w.foldl (fun l i => move (decide (i>0)) (i.natAbs-1) l) v
def seed : List D := [(1,0),(2,0),(2,0),(2,0),(2,1)]
theorem separation :
  H seed (a++b) = [(1,0),(2,1),(2,0),(2,2),(2,1)] ∧ H seed (b++a) = seed := by
    decide +kernel
#print axioms separation

-- Evaluate the cleared row recurrences at a base exceeding twice the coefficient bound.
def t : Int := 2 * 3^61 + 1
abbrev Row := Int × Int × Int × Int × Int
def update (r : Row) (i : Int) : Row :=
  let (x,y,z,u,v) := r
  let c := if i>0 then (1:Int) else t
  let f := fun l m n => if i>0 then -t*(l+m)-n else -t*l-m-n
  match i.natAbs with
  | 1 => (f 0 x y,c*y,c*z,c*u,c*v)
  | 2 => (c*x,f x y z,c*z,c*u,c*v)
  | 3 => (c*x,c*y,f y z u,c*u,c*v)
  | _ => (c*x,c*y,c*z,f z u v,c*v)
def rows : List Row :=
  [(1,0,0,0,0),(0,1,0,0,0),(0,0,1,0,0),(0,0,0,1,0),(0,0,0,0,1)]
def run (w : Word) := rows.map (fun r => w.foldl update r)
theorem same_rows : run (a++b) = run (b++a) := by decide +kernel
#print axioms same_rows
