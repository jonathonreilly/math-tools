import Init

namespace Separation
-- x and y are the squared spectral weights. There are 128 small modes.
def x : Rat := 1 / 320
def y : Rat := 1 / 1280
def D : Rat := 128*x*y + 8128*y^2
def S : Rat := (1 + x^2 + 128*y^2)^2
def raw : Rat := x*(x + 128*y + D)
def split : Rat :=
  2*(x/4)*(x/4 + 128*y + D) +
  3*x*(x + 128*y*(4/9) + D)

theorem sizes : 0 < y ∧ 4*y = x ∧ x < 1 ∧ 2*8128 = 128*127 := by decide +kernel
theorem rawFails : 3002*raw > S := by decide +kernel
theorem splitPasses : 187625*split < 128*S := by decide +kernel

#print axioms sizes
#print axioms rawFails
#print axioms splitPasses
end Separation
