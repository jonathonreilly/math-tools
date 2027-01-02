import Init

-- The first coordinate is a unit rank-one direction of the comparison.
-- Entries of both arrays may be scaled by the same denominator.
namespace Retention

def mass (f : Int × Int → Int) (l : List (Int × Int)) : Int :=
  match l with
  | [] => 0
  | p :: ps => f p * f p + mass f ps

def err (p : Int × Int) := p.1 - p.2

theorem square (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem one (x y : Int) : x*x ≤ 2*((x-y)*(x-y)+y*y) := by
  have h := square (x-2*y)
  grind

theorem tail (l : List (Int × Int)) :
    mass Prod.fst l ≤ 2*(mass err l + mass Prod.snd l) := by
  induction l with
  | nil => simp [mass]
  | cons p ps ih =>
    have h := one p.1 p.2
    simp only [mass, err] at *
    omega

theorem purity (x y fourth : Int) (l : List (Int × Int))
    (hbudget : 6002 * (mass err ((x,y)::l) + mass Prod.snd l) ≤
      mass Prod.fst ((x,y)::l))
    (hfourth : x*x*(x*x) ≤ fourth) :
    3000^2 * (mass Prod.fst ((x,y)::l))^2 ≤ 3001^2 * fourth := by
  have h := tail l
  have e := square (x-y)
  have nn := square x
  have m : 0 ≤ mass Prod.fst l := by
    clear hbudget h
    induction l with
    | nil => simp [mass]
    | cons p ps ih => exact Int.add_nonneg (square _) ih
  simp only [mass, err] at *
  have hb : 3000*(x*x + mass Prod.fst l) ≤ 3001*(x*x) := by omega
  have ha : 0 ≤ 3000*(x*x + mass Prod.fst l) := by omega
  have hs := Int.mul_self_le_mul_self ha hb
  grind

-- N=L^4 sites, m=L^3 allowed sites. Units are 1/N for the retained
-- top eigenvalue and 1/L^3 for each of the other m-1 eigenvalues.
-- Work in common units 1/L^4, so the retained top is L^3+L-1
-- and each residual eigenvalue is L.
def size : Nat := 16384
def sites := size^4
def keep := size^3
def top := keep+size-1
def total := sites^2 + (sites-1)*size^2
def restricted := top^2 + (keep-1)*size^2

-- s^2 Z l^2 / F^2 >= 6001/6002
theorem cloudPass :
    6001 * size^2 * restricted^2 ≤ 6002 * total * top^2 := by decide

-- Single-site q/p^2 = (1 + (N-1) ε)^2 / Z > 2.
theorem pointFail :
    2 * total < (sites + (sites-1)*size)^2 := by decide

-- The four equal axis budgets once the logarithmic inequality is supplied.
theorem axes (z a b c d : Int)
    (ha : 1500*a ≤ z) (hb : 1500*b ≤ z)
    (hc : 1500*c ≤ z) (hd : 1500*d ≤ z) :
    100*(8*a + 4*b + 2*c + d) ≤ z := by omega

#print axioms purity
#print axioms cloudPass
#print axioms pointFail
#print axioms axes
end Retention
