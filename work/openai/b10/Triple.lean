import Std
open Lean.Grind
/- Algebra for the three-loop trial. Haar integration, the spherical
   eigenvalue formulas and Cauchy-Schwarz are separate hand arguments. -/
namespace Triple
variable {A : Type} [Field A] [IsCharP A 0]

omit [IsCharP A 0] in
theorem normalized (s u v m : A) :
    let d := 1+s^2*m^2
    d*(1+s*u*v)^2 - (1+s^2*m*u^2)*(1+s^2*m*v^2)
      = 2*s*d*u*v + s^2*(u^2-m)*(v^2-m) ∧
    d^2 - (1+s^4*m^4) = 2*s^2*m^2 := by
  dsimp
  constructor <;> grind

-- a = squared length of the first imaginary vector,
-- b = squared area of the parallelogram spanned by the first two.
-- v = signed volume made with the third.
omit [IsCharP A 0] in
theorem coordinatePieces (v a b : A) :
    (v^2 - b/4) + (b/4 - a/8) + (a/8 - 3/32) = v^2-3/32 := by
  grind

-- Laplacians in coordinates 3, 2, 1, respectively, of the three pieces.
theorem flux (s u v a b d : A) :
    let m : A := 3/32
    2*s*d*u*v + s^2*(u^2-m)*(v^2-m)
    + 2*s*d*u/9*(-9*v) +
      s^2*(u^2-m)/8*((2*b-8*v^2) + (4*a-8*b)/4 + (6-8*a)/8)
    = 0 := by
  dsimp
  grind => ring

-- s = 1/10, m = 3/32. Upper bound
-- (2/3+s/2)*6*s^2*m^2*(1/(1-s)+s) < 1/2000
theorem cost : (2000*(2*20+3)*6*9*(100+9) : Nat)
      < (3*20)*100*32^2*90 := by decide

-- If a component is missed, e >= 2*s*m/(d*sqrt(2+3s^2+s^4)).
-- At the same parameters, d <= 101/100 and the square root < 2.
theorem witness : (1*10*32*101 : Nat) < 128*3*100 := by decide
theorem rootBound : (2*10000+3*100+1 : Nat) < 4*10000 := by decide

#print axioms normalized
#print axioms coordinatePieces
#print axioms flux
#print axioms cost
#print axioms witness
#print axioms rootBound
end Triple
