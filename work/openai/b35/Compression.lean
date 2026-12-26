import Init
namespace Scan
open Std Lean.Grind
variable {R : Type} [CommRing R]

-- Each index contributes its diagonal bound and one term for each later index.
def diagPairs (p : List R) : R :=
  match p with
  | [] => 0
  | x :: xs => x*x*(1-x*x) + x*xs.sum + diagPairs xs

def second (p : List R) : R :=
  match p with
  | [] => 0
  | x :: xs => x*x + second xs

def fourth (p : List R) : R :=
  match p with
  | [] => 0
  | x :: xs => x*x*x*x + fourth xs

theorem symmetricCost (p : List R) :
    2*diagPairs p = p.sum*p.sum + second p - 2*fourth p := by
  induction p with
  | nil => simp [diagPairs, second, fourth]; grind
  | cons x xs ih =>
    simp only [diagPairs, second, fourth, List.sum_cons]
    grind

-- H is the label statistic. L is the unnormalized trace of the HS unit kernel.
theorem sliceBudget [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (p : List R) (P H g : R)
    (norm : second p = 1) (purity : fourth p = P)
    (residual : 1-P*H ≤ g*diagPairs p)
    (sufficient : 3000*(H-1) + g*(2+1501*(p.sum*p.sum-1)) ≤ 2)
    (separated : g < H) : 1500 ≤ 1501*P := by
  have h := symmetricCost p
  rw [norm, purity] at h
  have cost : g*(2*diagPairs p) = g*(p.sum*p.sum+1-2*P) := congrArg (g*·) h
  by_cases below : 1500 ≤ 1501*P
  · exact below
  have hh : 0 < H-g := by grind
  have hl : 0 < 1500-1501*P := by grind
  have prod := OrderedRing.mul_pos hh hl
  grind

-- Kills the temptation to replace the factor 1/2 by a smaller universal one.
-- s is the relative eigenvalue in the two-state example.
theorem binaryExample (s : R) :
    2*((1+s*s)*(1+s*s) - (1+s*s*s*s)) = (2*s)*(2*s) ∧
    (1+s)*(1+s) - (1+s*s) = 2*s := by
  constructor <;> grind

#print axioms symmetricCost
#print axioms sliceBudget
#print axioms binaryExample
end Scan
