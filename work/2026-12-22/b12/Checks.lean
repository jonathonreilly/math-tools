import Init

namespace Review

/- The recursion tested on eigenvalue a/b for thickness 2 and q = p/r.
   Clearing denominators gives the first inequality. The second one
   contradicts the asserted eigenvalue cutoff. -/
def p : Nat := 6 * 1085 ^ 4
def r : Nat := 2136 ^ 4
theorem slab :
    0 < p ∧ 2*p < r ∧ 6*p^2 < r^2 ∧
    r * (4^4 * 5^4) ≤ p * (5^8 + 4^8) ∧
    2*p*5 < 4*r := by decide +kernel

/- Pairwise covariance contractions leave one common index.
   For a triangle, each vertex contraction supplies delta / n.
   This is the remaining index sum in dimension four. -/
def delta (i j : Nat) : Nat := if i == j then 1 else 0
def tricycle : Nat :=
  ([0,1,2,3] : List Nat).foldl (fun a i =>
    [0,1,2,3].foldl (fun b j =>
      [0,1,2,3].foldl (fun c k =>
        c + delta i j * delta j k * delta k i) b) a) 0
theorem triangle : tricycle * 16 = 4^3 := by decide +kernel

/- Upper bounds on leading terms and tails of the two digit windows. -/
theorem carry :
    47 * 92^2 = 23 * 17296 ∧ 47^3 = 47 + 6 * 17296 ∧
    (441*47+1050)*47 % 17296 = 3055 ∧
    (441*47+1050)*2209 % 17296 = 5217 ∧
    441*47 % 17296 = 3431 ∧
    441*2209 % 17296 = 5593 ∧
    5593+1675 < 17296-92^2 := by decide +kernel

#print axioms slab
#print axioms triangle
#print axioms carry
end Review
