import Std
open Std Lean.Grind

/- Ordered ring part of the common-weight test. In a column the function
   f, g are row amplitudes. a / b is the target affinity, t is a witness.
   Products and sums are unnormalized. -/
namespace CommonWeight
variable {R : Type} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def score (a b t f g : R) : R :=
  2*b*t*f*g - a*(t^2*f^2+g^2)

def edge [DecidableLE R] (d l u : R) := if 0 ≤ d then l else u

theorem endpoint [DecidableLE R] (d w l u : R) (hl : l ≤ w) (hu : w ≤ u) :
    edge d l u * d ≤ w*d := by
  unfold edge
  split
  · exact OrderedRing.mul_le_mul_of_nonneg_right hl (by assumption)
  · have := OrderedRing.mul_le_mul_of_nonneg_right hu (show 0 ≤ -d by grind)
    grind

-- A list of columns (score, lower, actual, upper).
def total (xs : List (R × R × R × R)) (pick : R → R → R → R → R) : R :=
  xs.foldr (fun z r => pick z.1 z.2.1 z.2.2.1 z.2.2.2 * z.1 + r) 0

theorem allColumns [DecidableLE R] (xs : List (R × R × R × R))
    (h : ∀ z ∈ xs, z.2.1 ≤ z.2.2.1 ∧ z.2.2.1 ≤ z.2.2.2) :
    total xs (fun d l _ u => edge d l u) ≤ total xs (fun _ _ w _ => w) := by
  induction xs with
  | nil => simp [total]
  | cons z xs ih =>
    obtain ⟨hl, hu⟩ := h z (by simp)
    have h0 := endpoint z.1 z.2.2.1 z.2.1 z.2.2.2 hl hu
    have h1 := ih (fun v hv => h v (by simp [hv]))
    unfold total at *
    simp only [List.foldr_cons]
    grind

-- P, Q, S are the integrated f², g², fg at one allowed weight.
theorem witness (a b t P Q S : R) (ha : 0 ≤ a) (ht : 0 < t)
    (hp : 0 ≤ P) (hq : 0 ≤ Q)
    (h : a*(t^2*P+Q) ≤ 2*b*t*S) :
    a^2*P*Q ≤ b^2*S^2 := by
  have ht2 := OrderedRing.sq_nonneg (a:=t)
  have htp := OrderedRing.mul_nonneg ht2 hp
  have hleft := OrderedRing.mul_nonneg ha (show 0 ≤ t^2*P+Q by grind)
  have hdiff := OrderedRing.mul_nonneg (show 0 ≤ 2*b*t*S-a*(t^2*P+Q) by grind)
    (show 0 ≤ 2*b*t*S+a*(t^2*P+Q) by grind)
  have hs := OrderedRing.sq_nonneg (a:=a*(t^2*P-Q))
  have id : (2*b*t*S-a*(t^2*P+Q))*(2*b*t*S+a*(t^2*P+Q))
      + (a*(t^2*P-Q))^2 = 4*t*t*(b^2*S^2-a^2*P*Q) := by grind
  apply Classical.byContradiction
  intro hneg
  have hpos := OrderedRing.mul_pos (OrderedRing.mul_pos (show (0:R) < 4 by grind) ht) ht
  have hm := OrderedRing.mul_pos hpos (show 0 < a^2*P*Q-b^2*S^2 by grind)
  grind

-- The first coefficient of a nonnegative quadratic on the positive cone.
theorem firstOrder (A B : R) (hB : 0 ≤ B)
    (h : ∀ l t : R, 0 < l → 0 < t → 0 ≤ t*(l*A+t*B)) : 0 ≤ A := by
  apply Classical.byContradiction
  intro hn
  have ht : 0 < -A := by grind
  have hh := h (B+1) (-A) (by grind) ht
  have id : (B+1)*A+(-A)*B = A := by grind
  rw [id] at hh
  have := OrderedRing.mul_pos ht ht
  grind

-- At a minimizing moment triple p,q,s, every nonnegative mixture with
-- P,Q,S has affinity at least the minimum. Clear all denominators.
theorem support (p q s P Q S : R) (hs : 0 < s)
    (optimal : ∀ l t : R, 0 ≤ l → 0 < t →
      s^2*(l*p+t*P)*(l*q+t*Q) ≤ (l*s+t*S)^2*p*q) :
    s*(q*P+p*Q) ≤ 2*p*q*S := by
  let A := s*(2*p*q*S-s*(q*P+p*Q))
  let B := S^2*p*q-s^2*P*Q
  have hB : 0 ≤ B := by
    have h := optimal 0 1 (by grind) (by grind)
    unfold B
    grind
  have hA : 0 ≤ A := by
    apply firstOrder A B hB
    intro l t hl ht
    have ho := optimal l t (by grind) ht
    have ident : t*(l*A+t*B) =
        (l*s+t*S)^2*p*q - s^2*(l*p+t*P)*(l*q+t*Q) := by
      unfold A B
      grind
    rw [ident]
    grind
  unfold A at hA
  apply Classical.byContradiction
  intro hn
  have := OrderedRing.mul_pos hs (show 0 < s*(q*P+p*Q)-2*p*q*S by grind)
  grind

-- The tangent at the minimum yields one linear witness for every weight.
theorem fromSupport (p q s P Q S t h : R) (hp : 0 < p) (ht : 0 < t)
    (hP : 0 ≤ P) (hQ : 0 ≤ Q) (hscale : q = t^2*p)
    (hmin : h*t*p ≤ s) (hsupport : s*(q*P+p*Q) ≤ 2*p*q*S) :
    h*(t^2*P+Q) ≤ 2*t*S := by
  subst q
  have hp0 : 0 ≤ p := by grind
  have htp := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a:=t)) hp0
  have h1 := OrderedRing.mul_nonneg htp hP
  have h2 := OrderedRing.mul_nonneg hp0 hQ
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hmin
    (show 0 ≤ t^2*p*P+p*Q by grind)
  apply Classical.byContradiction
  intro hn
  have h4 := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos hp hp) ht)
    (show 0 < h*(t^2*P+Q)-2*t*S by grind)
  grind

-- Two columns with f=(1,1), g=(1,2), w1 at least 2048 w2.
theorem rareColumn (r z : R) (h : 2048*z ≤ r) :
    1100*z ≤ r * score 3000 3001 1 1 1 + z * score 3000 3001 1 1 2 := by
  unfold score
  grind

-- The four log costs obey E ≤ 2/3000 if affinity ≥ 3000/3001,
-- by log(1+x) ≤ x. The logarithm step and transfer are by hand.
theorem cost (e0 e1 e2 e3 : R)
    (h0 : 3000*e0 ≤ 2) (h1 : 3000*e1 ≤ 2) (h2 : 3000*e2 ≤ 2) (h3 : 3000*e3 ≤ 2) :
    100*(8*e0+4*e1+2*e2+e3) ≤ 1 := by grind

#print axioms endpoint
#print axioms allColumns
#print axioms witness
#print axioms firstOrder
#print axioms support
#print axioms fromSupport
#print axioms rareColumn
#print axioms cost
end CommonWeight
