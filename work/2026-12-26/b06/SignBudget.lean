import Init

/- Finite and algebraic steps of the sign-pattern obstruction.
   The Haar integrals, KL inequalities and continuum scaling are hand arguments.
   No statement here assumes or proves a Yang-Mills gap. -/
namespace SignBudget

-- The period-two link field of gap-seed23-opus, Lemma LF.
-- A bit records which positive links leave a parity class.
structure Site where
  a : Bool
  b : Bool
  c : Bool
  d : Bool

def ea (s : Site) := {s with a := !s.a}
def eb (s : Site) := {s with b := !s.b}
def ec (s : Site) := {s with c := !s.c}
def ed (s : Site) := {s with d := !s.d}
def A (s : Site) := (s.b == s.c && s.c == s.d).toNat
def B (s : Site) := (s.a == s.c && s.c != s.d).toNat
def C (s : Site) := (s.a == s.d && s.d != s.b).toNat
def D (s : Site) := (s.a == s.b && s.b != s.c).toNat

def counts (s : Site) : List Nat :=
  [ A s + B s + C s + D s,
    A s + A (eb s) + B s + B (ea s),
    A s + A (ec s) + C s + C (ea s),
    A s + A (ed s) + D s + D (ea s),
    B s + B (ec s) + C s + C (eb s),
    B s + B (ed s) + D s + D (eb s),
    C s + C (ed s) + D s + D (ec s) ]

theorem onePerSiteAndFace (s : Site) : counts s = [1,1,1,1,1,1,1] := by
  rcases s with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- The constant term after volume cancellation, in bits.
theorem normalization (v : Int) :
    16 * (3 - 3*v) - (3 - 3*(16*v)) = 45 := by omega

open Std Lean.Grind
section
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- On [0,1/2] the Haar density decreases, the exponential increases.
theorem pairedDensity {a b w z : R} (hab : a ≤ b) (hwz : z ≤ w) :
    a*w + b*z ≤ b*w + a*z := by
  have h : 0 ≤ (b-a)*(w-z) :=
    OrderedRing.mul_nonneg (by grind) (by grind)
  grind

-- plus and minus denote the integrated weights of the more and less
-- probable lift. u bounds their ratio, and q is a lower bound on 1/u.
theorem oneLink {plus minus u q : R} (h : plus ≤ u * minus)
    (hn : 0 ≤ minus) (hq : 0 ≤ q) (hu : q*u ≤ 1) :
    (1+q)*plus ≤ plus+minus := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left h hq
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hu hn
  grind

-- Tensorize without postulating a pointwise posterior bound.
def product : List R → R
  | [] => 1
  | x :: xs => x * product xs

theorem productBound (c : R) (hc : 0 ≤ c) (masses : List R)
    (h : ∀ x ∈ masses, 0 ≤ x ∧ c*x ≤ 1) :
    product (masses.map (fun _ => c)) * product masses ≤ 1 := by
  induction masses with
  | nil => simp [product, Semiring.one_mul]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hl := ih (by intro y hy; exact h y (by simp [hy]))
    have hp := OrderedRing.mul_nonneg hc hx.1
    have hm := OrderedRing.mul_le_mul_of_nonneg_left hl hp
    simp only [List.map_cons, product]
    grind

-- f, g are the two negative log partition functions. Trial = g + KL.
-- If the guess cost is at most the conditional entropy plus KL,
-- then it is also at most that entropy plus the proposed budget.
theorem trialBarrier {f g trial kl entropy cost budget : R}
    (identity : trial = g + kl)
    (fold : 0 ≤ g - 16*f)
    (guess : cost ≤ entropy + kl)
    (certificate : trial - 16*f ≤ budget) :
    cost ≤ entropy + budget := by grind

-- Hiding the Ramsey label. b is the between-label variance.
theorem hideLabel {total b within predicted revealed : R}
    (decomp : total = b + within)
    (more : predicted ≤ revealed)
    (contract : 4 * (revealed - b) ≤ within) :
    4 * predicted ≤ total + 3*b := by grind

end

#print axioms onePerSiteAndFace
#print axioms normalization
#print axioms pairedDensity
#print axioms oneLink
#print axioms productBound
#print axioms trialBarrier
#print axioms hideLabel
end SignBudget
