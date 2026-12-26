import Init
namespace SeamNumbers
def a : Rat := 4/5
def δ : Rat := 1/24500
def u : Rat := 1/140
def v : Rat := 1/56
theorem margins :
    0 < a ∧ a ≤ 1 ∧ 0 < u ∧ 0 < v ∧ 0 ≤ a*u ∧ u ≤ a*v ∧
    δ ≤ a*(u*u+0*0)-2*u*0 ∧ δ ≤ a*(v*v+u*u)-2*v*u ∧
    3002*v*v ≤ 1 := by decide +kernel
#print axioms margins
end SeamNumbers
