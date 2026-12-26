import Init

/- Section 5, second initialization. Traces are the printed input centers,
   in millionths, exponents 4 through 12. Errors in either Fourier list
   are bounded here by 120 units of 1/4000000. -/
namespace Filters
def data : List (Int × Int) :=
  [(124885379,65757), (2925,2960742), (12870614,286599),
   (54069,1920414), (4639283,510140), (195455,1514846),
   (2654823,675419), (377629,1314544), (1900547,787405)]
def j := data.map fun t => t.1 + 3*t.2
def n := data.map fun t => t.1 - t.2
def qj : List Int := [7,17,-280,-185,1000]
def qn : List Int := [12,0,-394,0,1000]

-- Coefficients of x^4 times the square, indexed from degree four.
def coeff (q : List Int) (k : Nat) : Int :=
  ((List.range (k+1)).map fun i =>
    q[i]?.getD 0 * q[k-i]?.getD 0).sum

def cost (q moments : List Int) : Int :=
  ((List.range 9).map fun k =>
    let c := coeff q k
    c * moments[k]?.getD 0 + 120 * Int.ofNat c.natAbs).sum

def den : Int := 100000
def scaled (q : List Int) (x : Int) : Int :=
  x^4 * (((List.range 5).map fun k =>
    q[k]?.getD 0 * x^k * den^(4-k)).sum)^2

def beyond (q moments : List Int) (x margin : Int) : Prop :=
  4000000 * scaled q x > (cost q moments + 4000000 * margin) * den^12

theorem masses :
    (j[8]?.getD 0 + 120) * 10^7 = 10657205 * 4000000 ∧
    (n[8]?.getD 0 + 120) * 10^7 = 2783155 * 4000000 := by
  decide +kernel

theorem budgets :
    cost qj j * 10^8 = 31860454848175 * 4000000 ∧
    cost qn n * 10^6 = 48169880699 * 4000000 := by
  decide +kernel

theorem ends :
    beyond qj j 100139 180 ∧ beyond qj j (-100139) 496888 ∧
    beyond qn n 87200 654 ∧ beyond qn n (-87200) 654 := by
  unfold beyond
  decide +kernel

#print axioms masses
#print axioms budgets
#print axioms ends
end Filters
