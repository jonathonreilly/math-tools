import Init

/- Finite scalar part of the trace comparison, with no spectral assumptions
   hidden in the ordered-ring lemmas. Natural logarithm estimates are inputs. -/
open Std Lean.Grind
namespace TraceBudget

variable {R : Type} [CommRing R]
variable {ι : Type}

def total (s : List ι) (f : ι → R) : R :=
  s.foldr (fun i acc => f i + acc) 0

theorem addTotal (s : List ι) (f g : ι → R) :
    total s (fun i => f i + g i) = total s f + total s g := by
  induction s with
  | nil => simp only [total, List.foldr_nil]; grind
  | cons i s ih =>
    change (f i + g i) + total s (fun j => f j + g j) =
      (f i + total s f) + (g i + total s g)
    rw [ih]
    grind

theorem swapTotal (s t : List ι) (f : ι → ι → R) :
    total s (fun i => total t (f i)) =
    total t (fun j => total s (fun i => f i j)) := by
  induction s with
  | nil =>
    change (0 : R) = total t (fun _ => 0)
    induction t with
    | nil => rfl
    | cons i t ih =>
      change (0 : R) = 0 + total t (fun _ => 0)
      rw [← ih]
      grind
  | cons i s ih =>
    change total t (f i) + total s (fun k => total t (f k)) =
      total t (fun j => f i j + total s (fun k => f k j))
    rw [ih, addTotal]

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem sumCompare (t : List ι) (a b c : ι → R)
    (h : ∀ i ∈ t, a i ≤ b i + c i) :
    total t a ≤ total t b + total t c := by
  induction t with
  | nil => simp only [total, List.foldr_nil]; grind
  | cons i t ih =>
    have hi := h i (by simp)
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    change a i + total t a ≤ (b i + total t b) + (c i + total t c)
    grind

theorem sumScale (t : List ι) (a b : ι → R)
    (h : ∀ i ∈ t, 3001 * a i ≤ b i) :
    3001 * total t a ≤ total t b := by
  induction t with
  | nil => simp only [total, List.foldr_nil]; grind
  | cons i t ih =>
    have hi := h i (by simp)
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    change 3001 * (a i + total t a) ≤ b i + total t b
    grind

-- w is the unnormalized positive transfer spectrum. F i j is the
-- mass sent from i to j. The list enumerates states with multiplicity.
theorem massBound (s : List ι) (w u : ι → R) (F : ι → ι → R) (m : R)
    (miss : total s u ≤ m)
    (outbound : ∀ i ∈ s, w i ≤ u i + total s (F i))
    (inbound : ∀ j ∈ s, 3001 * total s (fun i => F i j) ≤ w j) :
    3000 * (total s w - m) ≤ m := by
  have ho := sumCompare s w u (fun i => total s (F i)) outbound
  have hi := sumScale s (fun j => total s (fun i => F i j)) w inbound
  rw [swapTotal s s F] at ho
  grind

-- A single rectangular defect. x is the trace divided by its largest
-- weight. l = log x and z = log(sum of squared normalized weights).
theorem axis (x l z : R) (mass : 3000 * (x-1) ≤ 1)
    (logBound : l ≤ x-1) (square : 0 ≤ z) :
    1500 * (2*l-z) ≤ 1 := by
  grind

theorem fourAxes (f₀ f₁ f₂ f₃ f₄ : R)
    (h₀ : 1500 * (2*f₀-f₁) ≤ 1)
    (h₁ : 1500 * (2*f₁-f₂) ≤ 1)
    (h₂ : 1500 * (2*f₂-f₃) ≤ 1)
    (h₃ : 1500 * (2*f₃-f₄) ≤ 1) :
    100 * (16*f₀-f₄) ≤ 1 := by
  grind

-- Normalized leading weight one. The two analytic log bounds and
-- transfer trace identity are supplied, not proved by this declaration.
theorem axisFromFlow (s : List ι) (w u : ι → R) (F : ι → ι → R)
    (f g l z : R)
    (miss : total s u ≤ 1)
    (outbound : ∀ i ∈ s, w i ≤ u i + total s (F i))
    (inbound : ∀ j ∈ s, 3001 * total s (fun i => F i j) ≤ w j)
    (logBound : l ≤ total s w - 1)
    (square : 0 ≤ z) (traceId : 2*f-g = 2*l-z) :
    1500 * (2*f-g) ≤ 1 := by
  rw [traceId]
  exact axis (total s w) l z (massBound s w u F 1 miss outbound inbound) logBound square

-- If a single extra mode contributes at least 1/700, the log
-- lower bound 1/701 on the first axis is already fatal.
theorem firstAxisVeto (f₀ f₁ f₂ f₃ f₄ : R)
    (h₀ : 1 ≤ 701 * (2*f₀-f₁))
    (h₁ : 0 ≤ 2*f₁-f₂)
    (h₂ : 0 ≤ 2*f₂-f₃)
    (h₃ : 0 ≤ 2*f₃-f₄) :
    1 < 100 * (16*f₀-f₄) := by
  grind

-- The analytic estimate splits the overlap amplitude s into its flat
-- and exceptional parts. r is Schmidt rank and p is the Haar event mass.
theorem rankTest (s x y r p : R)
    (nonneg : 0 ≤ s) (split : s ≤ x + y)
    (flat : x^2 ≤ r * p) (tail : 4 * y^2 ≤ 1)
    (capture : 99 ≤ 100 * s^2) :
    1 < 5 * (r * p) := by
  have h₁ := OrderedRing.mul_nonneg (a := x+y-s) (b := x+y+s)
    (by grind) (by grind)
  have h₂ := OrderedRing.sq_nonneg (a := x-y)
  grind

-- Bare unnormalized weights: if total mass is T and the missed vector
-- has mass u, summing the proposed reverse inequality forces its overlap.
theorem captureTest (T u gain : R) (unitMass : 0 ≤ T)
    (covered : T ≤ u + gain) (thermal : 3001 * gain ≤ T) :
    99 * T ≤ 100 * u := by
  grind

-- The Fock comparison allowance counts p + j + k = s, 0 ≤ j < k.
def triples : Nat → Nat
  | 0 => 0
  | s+1 => triples s + (s+2)/2

def charge : Nat → Nat
  | 0 => 0
  | s+1 => charge s + triples (s+1)

theorem retainedCount : charge 23 = 1222 := by decide

-- Clear denominators in 1 - eta - 61/4096 - (charge 23)*3/10^6.
theorem residual :
    4096 * 10^14 = 4096 * 93527408868499 + 61 * 10^14 +
      4096 * charge 23 * 3 * 10^8 + 4096 * 4616733319001 ∧
    25 * 4616733319001 > 10^14 := by decide

end TraceBudget

#print axioms TraceBudget.massBound
#print axioms TraceBudget.axis
#print axioms TraceBudget.fourAxes
#print axioms TraceBudget.axisFromFlow
#print axioms TraceBudget.firstAxisVeto
#print axioms TraceBudget.retainedCount
#print axioms TraceBudget.residual
#print axioms TraceBudget.rankTest
#print axioms TraceBudget.captureTest
