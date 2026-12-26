import Std
open Std Lean.Grind Lean.Grind.OrderedRing
namespace IndependentBoundary

variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

-- With w = (a²-b²)/(a²+b²), the mean of w² under the mixture
-- controls its Hellinger deficit. This is the cleared pointwise inequality.
theorem posteriorLoss (a b : R) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (a-b)^2*(a^2+b^2) ≤ (a^2-b^2)^2 := by
  have h := mul_nonneg (mul_nonneg ha hb) (sq_nonneg (a := a-b))
  grind

-- The ratios to the two sides of the inserted row multiply.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem compositionIdentity (a b c d : R) :
    (a-b)*(c+d) + (a+b)*(c-d) = 2*(a*c-b*d) ∧
    (a+b)*(c+d) + (a-b)*(c-d) = 2*(a*c+b*d) := by grind

theorem splitPosterior (u v w : R) (hw : w^2 ≤ 1)
    (h : w*(1+u*v) = u+v) : w^2 ≤ 2*(u^2+v^2) := by
  have e : 2*(u^2+v^2)-w^2 = (u-v)^2 + 2*(w^2*(u*v)) + (w*u*v)^2 := by
    have eq : (u+v)^2 = (w*(1+u*v))^2 := by rw [h]
    calc
      _ = (u-v)^2 + (u+v)^2 - w^2 := by grind
      _ = _ := by rw [eq]; grind
  have hs := sq_nonneg (a := w*u*v)
  by_cases hp : 0 ≤ u*v
  · have h1 := mul_nonneg (sq_nonneg (a := w)) hp
    have h2 := sq_nonneg (a := u-v)
    grind
  · have h1 := mul_nonneg (show 0 ≤ 1-w^2 by grind) (show 0 ≤ -(u*v) by grind)
    have e2 : 2*(u^2+v^2)-w^2 = u^2 + v^2 + 2*((1-w^2)*(-(u*v))) + (w*u*v)^2 := by
      rw [e]; grind
    have hu := sq_nonneg (a := u)
    have hv := sq_nonneg (a := v)
    grind

-- Abstract bounded integration. No completeness or division is used.
structure Mean (I : Type) (R : Type) [CommRing R] [LE R] where
  ev : (I → R) → R
  sum : ∀ f g, ev (fun i => f i + g i) = ev f + ev g
  scale : ∀ (a : R) f, ev (fun i => a * f i) = a * ev f
  order : ∀ f g, (∀ i, f i ≤ g i) → ev f ≤ ev g

variable {I J : Type}

-- Under the two-pair law with an independent inserted row the two
-- reduced posteriors have the same squared expectation A.
theorem anchor (p : Mean I R) (u v w : I → R) (loss A : R)
    (hp : loss ≤ p.ev (fun i => (w i)^2))
    (hw : ∀ i, (w i)^2 ≤ 1)
    (hc : ∀ i, w i * (1 + u i * v i) = u i + v i)
    (hu : p.ev (fun i => (u i)^2) = A)
    (hv : p.ev (fun i => (v i)^2) = A) : loss ≤ 4*A := by
  have h := p.order (fun i => (w i)^2) (fun i => 2*((u i)^2+(v i)^2))
    (fun i => splitPosterior _ _ _ (hw i) (hc i))
  rw [p.scale,p.sum,hu,hv] at h
  grind

-- k = M(x,y)/sqrt(r(x)r(y)), d(x)=M(x,x)/r(x).
-- Positivity gives k² ≤ d(x)d(y). Both marginal means under k²
-- are L = trace M.
theorem halfMoment (q : Mean J R) (k d e : J → R) (L : R)
    (hk : ∀ i, 0 ≤ k i) (hd : ∀ i, 0 ≤ d i) (he : ∀ i, 0 ≤ e i)
    (hg : ∀ i, (k i)^2 ≤ d i * e i)
    (hx : q.ev (fun i => (k i)^2*d i) = L)
    (hy : q.ev (fun i => (k i)^2*e i) = L) :
    q.ev (fun i => (k i)^3) ≤ L := by
  have h := q.order (fun i => 2*(k i)^3)
    (fun i => (k i)^2*d i + (k i)^2*e i) (by
      intro i
      have hp : 2*k i ≤ d i + e i := by
        have h1 := sq_nonneg (a := d i - e i)
        have h2 := hg i
        have h3 := hk i
        have h4 := hd i
        have h5 := he i
        apply Classical.byContradiction
        intro bad
        have h6 := mul_pos (show 0 < 2*k i-d i-e i by grind)
          (show 0 < 2*k i+d i+e i by grind)
        grind
      have h7 := mul_nonneg (sq_nonneg (a := k i)) (show 0 ≤ d i+e i-2*k i by grind)
      grind)
  rw [q.scale,q.sum,hx,hy] at h
  grind

-- Tangent form of Holder, with the loss supported only where X is nonzero.
theorem weightedMoment (q : Mean J R) (k X : J → R) (L a : R)
    (hk : ∀ i, 0 ≤ k i) (hx : ∀ i, 0 ≤ X i) (hb : ∀ i, X i ≤ 1)
    (hL : q.ev (fun i => (k i)^3) ≤ L) (ha : 0 ≤ a) :
    3*a*q.ev (fun i => (k i)^2*X i) ≤ 2*L + a^3*q.ev X := by
  have h := q.order (fun i => (3*a)*((k i)^2*X i))
    (fun i => 2*(k i)^3 + a^3*X i) (by
      intro i
      have h1 := mul_nonneg (mul_nonneg (sq_nonneg (a := a-k i))
        (show 0 ≤ a+2*k i by have := hk i; grind)) (hx i)
      have h2 := mul_nonneg (mul_nonneg (sq_nonneg (a := k i)) (hk i))
        (show 0 ≤ 1-X i by have := hb i; grind)
      grind)
  rw [q.scale,q.sum,q.scale,q.scale] at h
  grind

theorem mixedMoment (q : Mean J R) (k d e X : J → R)
    (hx : ∀ i, 0 ≤ X i) (hg : ∀ i, (k i)^2 ≤ d i * e i) :
    q.ev (fun i => (k i)^2*X i) ≤ q.ev (fun i => (d i*e i)*X i) := by
  apply q.order
  intro i
  have h := mul_nonneg (show 0 ≤ d i*e i-(k i)^2 by have := hg i; grind) (hx i)
  grind

theorem samePeriodTest (q : Mean J R) (k X : J → R) (L loss : R)
    (hk : ∀ i, 0 ≤ k i) (hx : ∀ i, 0 ≤ X i) (hb : ∀ i, X i ≤ 1)
    (hl : 0 < L) (hL : q.ev (fun i => (k i)^3) ≤ L)
    (ha : loss ≤ 4*q.ev (fun i => (k i)^2*X i))
    (budget : 6004^3*L^2*q.ev X ≤ 1) :
    1500*loss ≤ 1-loss := by
  have h := weightedMoment q k X L (6004*L) hk hx hb hL (by grind)
  have h1 := mul_nonneg (show 0 ≤ L by grind)
    (show 0 ≤ 1-6004^3*L^2*q.ev X by grind)
  apply Classical.byContradiction
  intro bad
  have h2 := mul_pos hl (show 0 < 6004*q.ev (fun i => (k i)^2*X i)-1 by grind)
  grind

theorem mixedPeriodTest (loss A B : R) (ha : loss ≤ 4*A)
    (hb : A ≤ B) (hc : 6004*B ≤ 1) : 1500*loss ≤ 1-loss := by grind

theorem shapeAccounting (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

#print axioms posteriorLoss
#print axioms compositionIdentity
#print axioms splitPosterior
#print axioms anchor
#print axioms halfMoment
#print axioms weightedMoment
#print axioms mixedMoment
#print axioms samePeriodTest
#print axioms mixedPeriodTest
#print axioms shapeAccounting
-- Reverse direction. Taking a to be the square root of the likelihood
-- of two actual pairs relative to four independent endpoints.
theorem reversePoint (a z : R) (hz : 0 ≤ z) (h1 : z ≤ 1) :
    z ≤ 2*(a^2*z)+2*(1-a)^2 := by
  have h := mul_nonneg (sq_nonneg (a := 2*a-1)) hz
  have h' := mul_nonneg (sq_nonneg (a := 1-a)) (show 0 ≤ 1-z by grind)
  grind

theorem converse (q : Mean J R) (a X : J → R) (B F : R)
    (hx : ∀ i, 0 ≤ X i) (h1 : ∀ i, X i ≤ 1)
    (hp : q.ev (fun i => (a i)^2*X i) ≤ 2*(1-B))
    (ha : q.ev (fun i => (1-a i)^2) = 2*(1-F^2))
    (hf : B ≤ F) : q.ev X ≤ 12*(1-B) := by
  have h := q.order X (fun i => 2*((a i)^2*X i)+2*(1-a i)^2)
    (fun i => reversePoint _ _ (hx i) (h1 i))
  rw [q.sum,q.scale,q.scale,ha] at h
  have := sq_nonneg (a := 1-F)
  grind

-- If k = 1/n, then Z = 1+3k+3k² in the bounded-trace example.
theorem spikeBounds (k : R) (hk : 0 ≤ k) (hk1 : k ≤ 1) :
    let Z := 1+3*k+3*k^2
    (2+k)^2 ≤ 4*Z ∧ 2*k^2+3*k^3 ≤ 2*k^2*Z ∧ Z ≤ 7 := by
  have h0 := sq_nonneg (a := k)
  have h1 := mul_nonneg hk h0
  have h2 := sq_nonneg (a := k^2)
  have h3 := mul_nonneg hk (show 0 ≤ 1-k by grind)
  grind

-- Eliminate the excursion probability and the short trace for the sign example.
theorem signTest (x u L2 : R) (hx : 0 ≤ x) (hsmall : 256*x ≤ 1)
    (hu : u ≤ 4*x^2) (hu0 : 0 ≤ u) (hL : L2 ≤ 2) :
    6004*L2*u ≤ 1 := by
  have h := mul_nonneg (show 0 ≤ 1-256*x by grind) (show 0 ≤ 1+256*x by grind)
  have h' := mul_nonneg (show 0 ≤ 2-L2 by grind) hu0
  grind

#print axioms reversePoint
#print axioms converse
#print axioms spikeBounds
#print axioms signTest
end IndependentBoundary
