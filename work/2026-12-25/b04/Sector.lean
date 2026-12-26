import Std
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Sector

-- c and d in sector.py label vertices. All six lower-case letters here are
-- weights, ordered as DM, MR, MR', C'R, D'R', LR'.
variable {F : Type} [CommRing F] [LE F] [LT F] [IsLinearOrder F]
  [LawfulOrderLT F] [OrderedRing F]

def loadRows (a b c d e f : F) : Prop :=
  b+c=0 ∧ -b-c=0 ∧ 16*a-b+c=0 ∧
  -2*b-2*c-3*d-3*e=0 ∧ 2*b+2*c+d+e=0 ∧ 7*b+7*c+8*d-8*e-14*f=0 ∧
  8*a+7*b+c+24*d-28*f=0 ∧ 8*a-8*b-7*c-8*d+7*f=0 ∧
  -28*a+22*b-13*c-20*d-14*f=0 ∧
  -8*a-27*b-21*c+24*e+28*f=0 ∧ -8*a-c-8*e-7*f=0 ∧
  -28*a+27*b-8*c+20*e-14*f=0

theorem fiveRows (a b c d e f : F) (m0 : b+c=0) (m2 : 16*a-b+c=0)
    (l1 : 2*b+2*c+d+e=0) (l2 : 7*b+7*c+8*d-8*e-14*f=0)
    (r0 : 8*a+7*b+c+24*d-28*f=0) :
    b=8*a ∧ c= -8*a ∧ d=7*a ∧ e= -7*a ∧ f=8*a := by grind

theorem kernelLine (a b c d e f : F) :
    loadRows a b c d e f ↔ b=8*a ∧ c= -8*a ∧ d=7*a ∧ e= -7*a ∧ f=8*a := by
  constructor
  · intro h
    obtain ⟨h₁,_,h₃,_,h₅,h₆,h₇,_⟩ := h
    exact fiveRows _ _ _ _ _ _ h₁ h₃ h₅ h₆ h₇
  · rintro ⟨rfl,rfl,rfl,rfl,rfl⟩
    unfold loadRows
    grind

#print axioms fiveRows
#print axioms kernelLine
end Sector
