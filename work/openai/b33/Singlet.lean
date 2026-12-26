import Std

/- Algebraic certificates for the four-spin test. All comparisons are over
   an arbitrary linearly ordered commutative ring. The passage from complex
   operators to real expectations is given separately in the tool card. -/
namespace FourSpin
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- On words of fixed weight 1 (or 2) in three bits the three swaps fix
   one entry apiece and exchange the other two. -/
theorem swaps (a b c : R) :
    let n := a^2 + b^2 + c^2
    let s := (a^2 + 2*b*c) + (b^2 + 2*a*c) + (c^2 + 2*a*b)
    0 ≤ s ∧ s ≤ 3*n := by
  have h := OrderedRing.sq_nonneg (a := a+b+c)
  have h1 := OrderedRing.sq_nonneg (a := a-b)
  have h2 := OrderedRing.sq_nonneg (a := a-c)
  have h3 := OrderedRing.sq_nonneg (a := b-c)
  dsimp
  grind

/- A scaled sum of squares. The hypothesis describes the nine
   equal-axis expectations, possibly with all signs reversed. -/
theorem support (a b c d e f g h i T y : R)
    (budget : a^2+b^2+c^2+d^2+e^2+f^2+g^2+h^2+i^2 ≤ T)
    (hy : 0 ≤ y)
    (sum : 2*(a+b+c+d+e+f+g+h+i) ≤ -y) :
    y^2 ≤ 36*T := by
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left sum hy
  have ha := OrderedRing.sq_nonneg (a := 18*a+y)
  have hb := OrderedRing.sq_nonneg (a := 18*b+y)
  have hc := OrderedRing.sq_nonneg (a := 18*c+y)
  have hd := OrderedRing.sq_nonneg (a := 18*d+y)
  have he := OrderedRing.sq_nonneg (a := 18*e+y)
  have hf := OrderedRing.sq_nonneg (a := 18*f+y)
  have hg := OrderedRing.sq_nonneg (a := 18*g+y)
  have hh := OrderedRing.sq_nonneg (a := 18*h+y)
  have hi := OrderedRing.sq_nonneg (a := 18*i+y)
  grind

/- E is the squared total Pauli charge and B the squared charge on
   the last three spins. The hypotheses include their expansion. -/
theorem envelope (a b c d e f g h i T E B : R)
    (budget : a^2+b^2+c^2+d^2+e^2+f^2+g^2+h^2+i^2 ≤ T)
    (lo : 3 ≤ B) (hi : B ≤ 15)
    (casimir : E = 3 + B + 2*(a+b+c+d+e+f+g+h+i)) :
    (E ≤ 6 → (6-E)^2 ≤ 36*T) ∧
    (18 ≤ E → (E-18)^2 ≤ 36*T) ∧
    (E = 0 → 1 ≤ T) := by
  have lower : E ≤ 6 → (6-E)^2 ≤ 36*T := by
    intro he
    exact support a b c d e f g h i T (6-E) budget (by grind) (by grind)
  refine ⟨lower, ?_, ?_⟩
  · intro he
    exact support (-a) (-b) (-c) (-d) (-e) (-f) (-g) (-h) (-i) T (E-18)
      (by grind) (by grind) (by grind)
  · intro he
    have h0 := lower (by grind)
    rw [he] at h0
    exact (fun (t : R) (ht : (6-0 : R)^2 ≤ 36*t) => show 1 ≤ t by grind) T h0

#print axioms swaps
#print axioms support
#print axioms envelope
end FourSpin
