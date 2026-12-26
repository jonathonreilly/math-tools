import Std

/- Scalar implications for the eight-label sector test, over rationals.
The analytic hypotheses and the actual Wilson propagation theorem are
external to this file. No numerical experiment is used. -/
namespace Bridge
abbrev q := Rat

-- A is the coarsened defect, E the four-cycle charge, w=(1+Q)^2.
theorem charge (A E delta : q)
    (ha : 0 ≤ A) (hl : E ≤ 8*(delta-A)) (hu : delta-A ≤ 3*E) :
    delta ≤ A+3*E ∧ A+3*E ≤ 24*delta := by grind

theorem sandwich (A E delta w S L : q)
    (ha : 0 ≤ A) (hl : E ≤ 8*(delta-A)) (hu : delta-A ≤ 3*E)
    (hw : 0 ≤ w) (hg : w*delta ≤ 64*L)
    (hs : S ≤ 14*L) (hr : L ≤ 2*w*delta+S) :
    L ≤ 2*w*(A+3*E)+S ∧ 2*w*(A+3*E)+S ≤ 3086*L := by
  obtain ⟨h1,h2⟩ := charge A E delta ha hl hu
  have l := Rat.mul_le_mul_of_nonneg_left h1 hw
  have r := Rat.mul_le_mul_of_nonneg_left h2 hw
  grind

def step (x : q) := 70*x*x

theorem move (x y z : q) (hx : 0 ≤ x) (h : x ≤ z)
    (hc : y ≤ step x) : y ≤ step z := by
  have h1 := Rat.mul_le_mul_of_nonneg_left h hx
  have h2 := Rat.mul_le_mul_of_nonneg_right h (show 0 ≤ z by grind)
  unfold step at *
  grind

def start : q := 1/100

theorem preserve (x y : q) (hx : 0 ≤ x) (h : x ≤ start)
    (hc : y ≤ step x) : y ≤ start := by
  have ht := move x y start hx h hc
  have h0 : step start ≤ start := by decide +kernel
  grind

theorem five (a b c d e f : q)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e)
    (h : a ≤ start) (h1 : b ≤ step a) (h2 : c ≤ step b)
    (h3 : d ≤ step c) (h4 : e ≤ step d) (h5 : f ≤ step e) :
    1600*3086*f ≤ 1 := by
  have a1 := move a b start ha h h1
  have a2 := move b c _ hb a1 h2
  have a3 := move c d _ hc a2 h3
  have a4 := move d e _ hd a3 h4
  have a5 := move e f _ he a4 h5
  have cut : 1600*3086*step (step (step (step (step start)))) ≤ 1 := by
    decide +kernel
  grind

theorem forward (L test : q) (hl : L ≤ test)
    (ht : 1600*test ≤ 1) : 1600*L ≤ 1 := by grind

theorem reverse (L test phi : q) (hl : test ≤ 3086*L)
    (hp : L ≤ phi) (ht : 1600*3086*phi ≤ 1) : 1600*test ≤ 1 := by grind

#print axioms charge
#print axioms sandwich
#print axioms preserve
#print axioms five
#print axioms forward
#print axioms reverse
end Bridge
