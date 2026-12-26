import Std

/- Finite checks for the geometry survey. Lean 4.37.1, core and Std.
   No transfer representation, spectral theorem, logarithm or analytic
   estimate on Wilson weights is assumed to have been formalized here. -/

namespace Survey

-- Missing-lift lemma, local witness and vanishing total excess.
theorem missed (h m t : Nat) (ht : t = 0) (nonneg : m ≤ h + t) : m ≤ h := by omega

theorem zeroExcess (l : List Nat) (h : l.sum = 0) :
    ∀ a ∈ l, a = 0 := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons] at h
    intro a ha
    rcases List.mem_cons.mp ha with e | e
    · omega
    · exact ih (by omega) a e

-- The three-mode Fourier test in the fourfold companion.
def moment (j : Nat) : Rat :=
  ((1/2 : Rat)^(2*j) + 9/16*(3/2 : Rat)^(2*j) + 1/16*(5/2 : Rat)^(2*j))/2

theorem fourfold :
    moment 1 = 61/64 ∧ moment 2 = 685/256 ∧ moment 3 = 11101/1024 ∧
    (35/12 : Rat)^2 * moment 1 - moment 2 > 0 ∧
    432/625 * ((35/12 : Rat)^2 * (moment 2 - moment 1) - moment 3 + moment 2)
      - 625/144 = 209183/1440000 := by decide +kernel

-- Rational truncations only. Comparing the analytic exponential with
-- the series and estimating the infinite tail are separate hand steps.
def tay (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => tay x n + x^(n+1) / (List.range (n+1)).foldl
      (fun a i => a * ((i+1 : Nat) : Rat)) 1

theorem envelope :
    (1359/500 : Rat) < tay 1 6 ∧
    tay (4/3) 8 + (4/3 : Rat)^9 / 362880 / (1-2/15) < 1897/500 ∧
    (3/4 : Rat)*(1897/500) - (1359/500)/3 = 3879/2000 ∧
    (3879/2000 : Rat) < 2 := by decide +kernel

-- Trace arithmetic. Pair the excited even and odd lists, padding
-- with zero weights. None of these lemmas require optimal pairing.
abbrev Pair := Rat × Rat
def excess (x : Pair) : Rat := if x.1 ≤ 2*x.2 then 0 else x.1 - 2*x.2
def bill (x : Pair) : Rat := 3*x.2 + excess x
def mass (x : Pair) : Rat := x.1 + x.2
def sq (x : Pair) : Rat := x.1*x.1 + x.2*x.2

def valid (v : Rat) (x : Pair) : Prop :=
  0 ≤ x.1 ∧ x.1 ≤ v ∧ 0 ≤ x.2 ∧ x.2 ≤ v

theorem pairBudget (v : Rat) (x : Pair) (hx : valid v x) :
    0 ≤ mass x ∧ mass x ≤ bill x ∧ bill x ≤ 3*mass x := by
  unfold valid at hx
  unfold mass bill excess
  split <;> grind

theorem listBudget (v : Rat) (xs : List Pair) (ok : ∀ x ∈ xs, valid v x) :
    0 ≤ (xs.map mass).sum ∧
    (xs.map mass).sum ≤ (xs.map bill).sum ∧
    (xs.map bill).sum ≤ 3*(xs.map mass).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := pairBudget v x (ok x (by simp))
    have t := ih (fun y hy => ok y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem squareSandwich (v : Rat) (xs : List Pair) (ok : ∀ x ∈ xs, valid v x) :
    (xs.map sq).sum ≤ v*(xs.map mass).sum ∧
    (xs.map sq).sum ≤ (xs.map mass).sum * (xs.map mass).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨a, b, c, d⟩ := ok x (by simp)
    have tail : ∀ y ∈ xs, valid v y := fun y hy => ok y (by simp [hy])
    obtain ⟨e, f⟩ := ih tail
    have g := (listBudget v xs tail).1
    have i := Rat.mul_le_mul_of_nonneg_right b a
    have j := Rat.mul_le_mul_of_nonneg_right d c
    have k := Rat.mul_nonneg a c
    have l := Rat.mul_nonneg (show 0 ≤ mass x from (pairBudget v x (ok x (by simp))).1) g
    simp only [List.map_cons, List.sum_cons]
    unfold mass sq at *
    grind

theorem purity (v : Rat) (xs : List Pair) (ok : ∀ x ∈ xs, valid v x)
    (norm : v + (xs.map mass).sum = 1) :
    let P := v*v + (xs.map sq).sum
    P ≤ v ∧ 2*v*(xs.map mass).sum ≤ 1-P := by
  obtain ⟨a,b⟩ := squareSandwich v xs ok
  have e := congrArg (fun z : Rat => z*z) norm
  have f := congrArg (fun z : Rat => v*z) norm
  dsimp at *
  grind

-- Uncrossing an inversion cannot increase the unmatched mass.
theorem uncross (a c b d : Rat) (h : c ≤ a) (k : d ≤ b) :
    excess (a,b) + excess (c,d) ≤ excess (a,d) + excess (c,b) := by
  unfold excess
  dsimp
  split <;> split <;> split <;> split <;> grind

-- A passing global impurity bound forces each v to be near one.
theorem necessaryAxis (v s P : Rat)
    (top : P ≤ v) (cross : 2*v*s ≤ 1-P) (hs : 0 ≤ s)
    (small : 100*(1-P) ≤ 1) : 198*s ≤ 100*(1-P) := by
  have hv : 99 ≤ 100*v := by grind
  have := Rat.mul_le_mul_of_nonneg_right hv hs
  grind

theorem noVacuumPair (v b P : Rat) (top : P ≤ v)
    (small : 100*(1-P) ≤ 1) (odd : v + b ≤ 1) : 2*b < v := by grind

def weighted (a b c d : Rat) : Rat := 8*a+4*b+2*c+d

theorem sufficientBudget (s₀ s₁ s₂ s₃ b₀ b₁ b₂ b₃ : Rat)
    (h₀ : s₀ ≤ b₀) (h₁ : s₁ ≤ b₁) (h₂ : s₂ ≤ b₂) (h₃ : s₃ ≤ b₃)
    (h : 201 * weighted b₀ b₁ b₂ b₃ ≤ 1) :
    200 * weighted s₀ s₁ s₂ s₃ ≤ 1 - weighted s₀ s₁ s₂ s₃ := by
  unfold weighted at *
  grind

theorem necessaryBudget (s₀ s₁ s₂ s₃ p₀ p₁ p₂ p₃ : Rat)
    (h₀ : 198*s₀ ≤ 100*(1-p₀)) (h₁ : 198*s₁ ≤ 100*(1-p₁))
    (h₂ : 198*s₂ ≤ 100*(1-p₂)) (h₃ : 198*s₃ ≤ 100*(1-p₃))
    (h : 100 * weighted (1-p₀) (1-p₁) (1-p₂) (1-p₃) ≤ 1) :
    198 * weighted s₀ s₁ s₂ s₃ ≤ 1 := by
  unfold weighted at *
  grind

-- Integer masses in units of 1/20000. Both spectra have the same odd mass.
def impurityNum (a : Nat) : Nat := 20000^2 - ((19998-a)^2 + a^2 + 1^2 + 1^2)

theorem sameOdd :
    201 * 8 * (3*2 + (2-2 : Nat)) ≤ 20000 ∧
    800 * impurityNum 200 > 20000^2 ∧
    2 * 200 + 4 < 20000 := by decide +kernel

-- A nonzero mean can force arbitrarily large endpoint differences.
theorem drift (f : Nat → Int) (c : Int) (h : ∀ n, f (n+1) = f n + c)
    (n : Nat) : f n = f 0 + (n : Int)*c := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [h, ih, Int.natCast_succ, Int.add_mul, Int.one_mul, Int.add_assoc]

-- For seam errors e' ≤ B*r^n*e^2, take R=r^n.
theorem newtonScale (B R r e e' : Rat) (hB : 0 ≤ B) (hR : 0 ≤ R)
    (h : e' ≤ B*R*(e*e)) :
    B*R*r*r*e' ≤ (B*R*r*e)*(B*R*r*e) := by
  have hh : 0 ≤ r*r := by
    rcases (Rat.le_total : 0 ≤ r ∨ r ≤ 0) with h₀|h₀
    · exact Rat.mul_nonneg h₀ h₀
    · have hn : 0 ≤ -r := by grind
      have := Rat.mul_nonneg hn hn
      grind
  have := Rat.mul_le_mul_of_nonneg_left h (Rat.mul_nonneg (Rat.mul_nonneg hB hR) hh)
  grind

#print axioms missed
#print axioms zeroExcess
#print axioms fourfold
#print axioms envelope
#print axioms pairBudget
#print axioms listBudget
#print axioms uncross
#print axioms squareSandwich
#print axioms purity
#print axioms necessaryAxis
#print axioms noVacuumPair
#print axioms sufficientBudget
#print axioms necessaryBudget
#print axioms sameOdd
#print axioms newtonScale
#print axioms drift

end Survey
