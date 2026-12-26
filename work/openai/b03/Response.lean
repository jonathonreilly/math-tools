import Init

/- Polynomial and finite-sum parts of the conditional response.
   The densities, differentiation, and comparison estimates are analytic inputs. -/
namespace Opposite
open Lean.Grind Std
variable {R : Type} [CommRing R]

structure Q (R : Type) where
  a : R
  i : R
  j : R
  k : R

def prod (u v : Q R) : Q R :=
  ⟨u.a*v.a - u.i*v.i - u.j*v.j - u.k*v.k,
   u.a*v.i + u.i*v.a + u.j*v.k - u.k*v.j,
   u.a*v.j - u.i*v.k + u.j*v.a + u.k*v.i,
   u.a*v.k + u.i*v.j - u.j*v.i + u.k*v.a⟩

-- The i and j rotations have coordinates (c,s) and (d,t).
def comm (c s d t : R) : Q R :=
  prod (prod (prod ⟨c,s,0,0⟩ ⟨d,0,t,0⟩) ⟨c,-s,0,0⟩) ⟨d,0,-t,0⟩

theorem realPart (c s d t : R) (hu : c^2+s^2 = 1) (hv : d^2+t^2 = 1) :
    (comm c s d t).a = 1 - 2*s^2*t^2 := by
  have h : (c^2+s^2)*(d^2+t^2) = 1 := by rw [hu,hv,Semiring.one_mul]
  unfold comm prod
  dsimp
  grind

theorem bracketPart (c s d t : R) :
    (comm c s d t).k = 2*c*d*s*t := by
  unfold comm prod
  dsimp
  grind

-- The likelihood ratio minus one vanishes on both parameter axes.
-- At bidegree (2,2) the square uses (1,1) twice.
structure Atom (R : Type) where
  mass : R
  score : R
  coeff22 : R

def avg (g : Atom R → R) : List (Atom R) → R
  | [] => 0
  | z :: tail => z.mass * g z + avg g tail

def response (z : Atom R) : R :=
  2 * (2*z.score)^2 - 4*z.coeff22

theorem meanResponse (xs : List (Atom R)) :
    avg response xs = 8 * avg (fun z => z.score^2) xs -
      4 * avg Atom.coeff22 xs := by
  induction xs with
  | nil => simp only [avg]; grind
  | cons z xs ih =>
    simp only [avg, response] at ih ⊢
    grind

theorem normalized (xs : List (Atom R)) (h : avg Atom.coeff22 xs = 0) :
    avg response xs = 8 * avg (fun z => z.score^2) xs := by
  rw [meanResponse, h]
  grind

-- Exact finite resolution telescope. drop j is the affinity loss on refinement.
def used (a drop : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => used a drop n + (a n + a (n+1)) * drop n

theorem resolved (a drop : Nat → R) (init : a 0 = 1)
    (step : ∀ j, a j - a (j+1) = drop j) (n : Nat) :
    used a drop n = 1 - (a n)^2 := by
  induction n with
  | zero => rw [used, init]; grind
  | succ n ih =>
    rw [used, ih, ← step n]
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem nonnegative (xs : List (Atom R)) (hp : ∀ z ∈ xs, 0 ≤ z.mass)
    (h : avg Atom.coeff22 xs = 0) : 0 ≤ avg response xs := by
  have aux (ys : List (Atom R)) (hy : ∀ z ∈ ys, 0 ≤ z.mass) :
      0 ≤ avg (fun z => z.score^2) ys := by
    induction ys with
    | nil => simp [avg]
    | cons u us ih =>
      simp only [List.mem_cons, forall_eq_or_imp] at hy
      have ht := ih hy.2
      have hu := OrderedRing.mul_nonneg hy.1 (OrderedRing.sq_nonneg (a := u.score))
      rw [avg]
      grind
  rw [normalized xs h]
  have hh := aux xs hp
  grind

theorem sufficient (loss variation cost : R) (hv : loss ≤ 2*variation)
    (hP : 32*variation ≤ cost) (budget : 1501*cost ≤ 16) :
    1501*loss ≤ 1 := by
  grind

#print axioms realPart
#print axioms bracketPart
#print axioms normalized
#print axioms resolved
#print axioms nonnegative
#print axioms sufficient
end Opposite
