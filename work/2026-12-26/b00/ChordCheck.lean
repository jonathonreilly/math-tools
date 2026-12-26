import Init
namespace ChordCheck

-- Boundary positions in the paper, with the path order retained.
def a : List Nat := [16,22,5,3,24,14,18,20,7,31,29,9,11,27,0]
def b : List Nat := [4,23,15,17,21,6,2,25,13,19]
def c : List Nat := [30,8,12,26,1,32,28,10]
def interior (l : List Nat) : List Nat := l.tail.dropLast
def between (x y z : Nat) : Bool :=
  (x < z && z < y) || (y < z && z < x)

-- Both open arcs must have an obstruction, even ignoring all terminals.
def blocked (path others : List Nat) : Bool :=
  path.zipIdx.all fun (x,i) => path.zipIdx.all fun (y,j) =>
    !(i + 3 <= j && (j-i)%2 == 1) ||
    (others.any (between x y) && others.any fun z => !between x y z)

theorem noSnip :
    blocked a (interior b ++ interior c) = true ∧
    blocked b (interior c ++ interior a) = true ∧
    blocked c (interior a ++ interior b) = true := by decide +kernel

-- Test the alternative trace against B. Positions are doubled for the half step.
def misses (u v x y : Nat) : Bool :=
  (u == x || u == y || v == x || v == y) ||
  (between u v x == between u v y)

def newTraceOK (path : List Nat) : Bool :=
  (path.zip path.tail).zipIdx.all fun ((x,y),i) =>
    let endpt := if i%2 == 0 then 38 else 60
    misses 15 endpt (2*x) (2*y)

theorem shadow :
    newTraceOK b = true ∧
    (b.filter fun x => [15,38,60].contains (2*x)) = [19] := by decide +kernel

#print axioms noSnip
#print axioms shadow
end ChordCheck
