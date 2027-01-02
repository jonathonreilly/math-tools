import Std
/- Injectivity of the five rescaled exceptional row systems. Each
   variable denotes a pair type, in the order in the accompanying card. -/
namespace Pivots

theorem xxxx (a : Rat) (h : 2*a = 0) : a = 0 := by grind

theorem xxxy (a b : Rat) (h₁ : a+b = 0) (h₂ : 3*a = 0) :
    a = 0 ∧ b = 0 := by grind

theorem xxyy (a b c : Rat) (h₁ : a+c = 0) (h₂ : 2*b = 0) (h₃ : a+2*b = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by grind

theorem xxyz (a b c d : Rat) (h₁ : a+d = 0) (h₂ : b+c = 0)
    (h₃ : a+2*b = 0) (h₄ : a+2*c = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by grind

theorem xyzw (a b c d e f : Rat) (h₁ : a+f = 0) (h₂ : b+e = 0)
    (h₃ : c+d = 0) (h₄ : a+b+d = 0) (h₅ : a+c+e = 0) (h₆ : b+c+f = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 ∧ f = 0 := by grind

#print axioms xxxx
#print axioms xxxy
#print axioms xxyy
#print axioms xxyz
#print axioms xyzw
end Pivots
