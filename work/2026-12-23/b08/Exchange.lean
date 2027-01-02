import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace Exchange
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]
variable {I : Type}

-- Positive linear normalized expectation. No countable additivity is needed here.
structure Mean (I R : Type) [CommRing R] [LE R] where
  ev : (I → R) → R
  add : ∀ f g, ev (fun i => f i + g i) = ev f + ev g
  scale : ∀ (a : R) f, ev (fun i => a * f i) = a * ev f
  const : ∀ a, ev (fun _ => a) = a
  mono : ∀ f g, (∀ i, f i ≤ g i) → ev f ≤ ev g

-- Normalization cost H is allowed to be less than 1.
theorem tangent (z s d : R) (hz : 0 ≤ z) (hs : 0 ≤ s) (hd : 0 ≤ d)
    (h : d ≤ s^2) : 0 ≤ z^5 + (4*s - 5*z)*d^2 := by
  by_cases le : 0 ≤ 4*s - 5*z
  · have a := mul_nonneg (sq_nonneg (a := z^2)) hz
    have b := mul_nonneg le (sq_nonneg (a := d))
    grind
  · have a := mul_nonneg (show 0 ≤ s^2-d by grind)
      (show 0 ≤ s^2+d by grind)
    have b := mul_nonneg (show 0 ≤ 5*z-4*s by grind)
      (show 0 ≤ s^4-d^2 by grind)
    have c := mul_nonneg (sq_nonneg (a := z)) hz
    have e := mul_nonneg (sq_nonneg (a := z)) hs
    have f := mul_nonneg (sq_nonneg (a := s)) hz
    have g := mul_nonneg (sq_nonneg (a := s)) hs
    have l := mul_nonneg (sq_nonneg (a := z-s))
      (show 0 ≤ z^3 + 2*z^2*s + 3*z*s^2 + 4*s^3 by grind)
    grind

theorem young (c u v : R) (hc : 0 ≤ c) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    5*c*(u*v)^2 ≤ c^5 + 2*(u+v)*(u*v)^2 := by
  have hp := mul_nonneg hu hv
  have hs := sq_nonneg (a := u-v)
  have h := tangent (2*c) (u+v) (4*u*v) (by grind) (by grind) (by grind) (by grind)
  grind

theorem weighted (F H w a u v r : R) (hF : 0 < F) (hH : 0 ≤ H)
    (hw : 0 ≤ w) (hu : 0 ≤ u) (hv : 0 ≤ v) (hr : r*(u*v) = a) :
    (5*F*H^4)*(a^2*w) ≤ F^5*(w^5*r^2) + (2*H^5)*(a^2*u+a^2*v) := by
  subst a
  have b := young (F*w) (H*u) (H*v) (mul_nonneg (by grind) hw)
    (mul_nonneg hH hu) (mul_nonneg hH hv)
  have l := mul_nonneg (sq_nonneg (a := r))
    (show 0 ≤ (F*w)^5 + 2*(H*u+H*v)*(H*u*(H*v))^2 -
      5*(F*w)*(H*u*(H*v))^2 by grind)
  grind

theorem jensen (q : Mean I R) (f : I → R) : (q.ev f)^2 ≤ q.ev (fun i => (f i)^2) := by
  have h := q.mono (fun i => (2*q.ev f)*f i)
    (fun i => (f i)^2 + (q.ev f)^2) (by
      intro i
      have := sq_nonneg (a := f i - q.ev f)
      grind)
  rw [q.scale, q.add, q.const] at h
  grind

theorem compare (Q : Mean I R) (a u v w r : I → R) (F H B : R)
    (hF : 0 < F) (hH : 0 ≤ H) (hw : ∀ i, 0 ≤ w i)
    (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i)
    (hr : ∀ i, r i * (u i * v i) = a i)
    (mass : H ≤ Q.ev (fun i => (a i)^2*w i))
    (left : Q.ev (fun i => (a i)^2*u i) = F)
    (right : Q.ev (fun i => (a i)^2*v i) = F)
    (purity : F^4 ≤ B) :
    H^5 ≤ B * Q.ev (fun i => (w i)^5*(r i)^2) := by
  have h := Q.mono (fun i => (5*F*H^4)*((a i)^2*w i))
    (fun i => F^5*((w i)^5*(r i)^2) + (2*H^5)*((a i)^2*u i+(a i)^2*v i))
    (fun i => weighted _ _ _ _ _ _ _ hF hH (hw i) (hu i) (hv i) (hr i))
  rw [Q.scale, Q.add, Q.scale, Q.scale, Q.add, left, right] at h
  have hp := mul_nonneg (sq_nonneg (a := H^2)) (show 0 ≤ Q.ev (fun i => (a i)^2*w i) - H by grind)
  have ht := mul_nonneg (show 0 ≤ F by grind) hp
  let C := Q.ev (fun i => (w i)^5*(r i)^2)
  have hc : 0 ≤ C := by
    have he := Q.mono (fun _ => 0) (fun i => (w i)^5*(r i)^2) (by
      intro i
      have hm := mul_nonneg (mul_nonneg (sq_nonneg (a := (w i)^2)) (hw i))
        (sq_nonneg (a := r i))
      grind)
    rw [Q.const] at he
    exact he
  have hm := mul_nonneg (show 0 ≤ B - F^4 by grind) hc
  have he : H^5 ≤ F^4*C := by
    apply Classical.byContradiction
    intro bad
    have hd := mul_pos hF (show 0 < H^5-F^4*C by grind)
    unfold C at hd
    grind
  change H^5 ≤ B*C
  grind

-- Construct the independent product and prove that a crossed pair
-- has the product law after reweighting by the two direct pairs.
variable (q : Mean I R)

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
def Mean.pair (p : Mean I R) : Mean (I × I) R where
  ev f := p.ev (fun x => p.ev (fun y => f (x,y)))
  add f g := by simp only [p.add]
  scale a f := by simp only [p.scale]
  const c := by simp only [p.const]
  mono f g h := p.mono _ _ (fun x => p.mono _ _ (fun y => h (x,y)))

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem Mean.rscale (p : Mean I R) (a : R) (f : I → R) :
    p.ev (fun x => f x * a) = p.ev f * a := by
  calc
    _ = p.ev (fun x => a * f x) := by
      apply congrArg p.ev
      funext x
      grind
    _ = _ := by rw [p.scale]; grind

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
def Mean.Flip (p : Mean I R) : Prop :=
  ∀ f : I → I → R, p.ev (fun x => p.ev (f x)) =
    p.ev (fun y => p.ev (fun x => f x y))

variable (k : I → I → R)
abbrev Quad (I : Type) := (I × I) × (I × I)
def direct (k : I → I → R) (i : Quad I) := k i.1.1 i.2.2 * k i.2.1 i.1.2
def edge (k : I → I → R) (i : I × I) := k i.1 i.2

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem crossed (row : ∀ x, q.ev (fun y => k x y ^ 2) = 1)
    (col : ∀ y, q.ev (fun x => k x y ^ 2) = 1) (g : I × I → R) :
    q.pair.pair.ev (fun i => (direct k i)^2 * g i.1) = q.pair.ev g := by
  change q.pair.ev (fun p => q.pair.ev (fun t => (direct k (p,t))^2*g p)) = _
  apply congrArg q.pair.ev
  funext p
  change q.ev (fun z => q.ev (fun y => (k p.1 y * k z p.2)^2 * g p)) = g p
  calc
    _ = q.ev (fun z => q.ev (fun y => ((k z p.2)^2 * g p) * (k p.1 y)^2)) := by
      apply congrArg q.ev
      funext z
      apply congrArg q.ev
      funext y
      grind
    _ = _ := by simp only [q.scale, row, Semiring.mul_one, q.rscale, col, Semiring.one_mul]

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem crossed' (flip2 : q.pair.Flip) (row : ∀ x, q.ev (fun y => k x y ^ 2) = 1)
    (col : ∀ y, q.ev (fun x => k x y ^ 2) = 1) (g : I × I → R) :
    q.pair.pair.ev (fun i => (direct k i)^2 * g i.2) = q.pair.ev g := by
  rw [← crossed q k row col g]
  change q.pair.ev (fun p => q.pair.ev (fun t => (direct k (p,t))^2*g t)) =
    q.pair.ev (fun p => q.pair.ev (fun t => (direct k (p,t))^2*g p))
  rw [flip2 (fun p t => (direct k (p,t))^2*g t)]
  apply congrArg q.pair.ev
  funext t
  apply congrArg q.pair.ev
  funext p
  simp only [direct]
  grind

-- The squared Hilbert-Schmidt norm of the row Gram kernel.
def gram (q : Mean I R) (k : I → I → R) (p : I × I) :=
  q.ev (fun y => k p.1 y * k p.2 y)
def purity (q : Mean I R) (k : I → I → R) :=
  q.pair.ev (fun p => (gram q k p)^2)

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem gramMean (flip : q.Flip) : q.pair.ev (gram q k) =
    q.ev (fun y => (q.ev (fun z => k z y))^2) := by
  let m := fun y => q.ev (fun z => k z y)
  have h : q.pair.ev (gram q k) = q.ev (fun y => (m y)^2) := by
    change q.ev (fun x => q.ev (fun z => q.ev (fun y => k x y * k z y))) = _
    calc
      _ = q.ev (fun x => q.ev (fun y => k x y * m y)) := by
        apply congrArg q.ev
        funext x
        rw [flip (fun z y => k x y * k z y)]
        simp only [q.scale, m]
      _ = _ := by
        rw [flip (fun x y => k x y * m y)]
        apply congrArg q.ev
        funext y
        rw [q.rscale]
        unfold m
        grind
  exact h

theorem gramLower (flip : q.Flip) : (q.pair.ev (edge k))^4 ≤ purity q k := by
  let m := fun y => q.ev (fun z => k z y)
  have h := gramMean q k flip
  have h2 : q.pair.ev (edge k) = q.ev m := flip k
  have h3 := jensen q.pair (gram q k)
  have h4 := jensen q m
  rw [h2]
  unfold m at h4
  rw [← h] at h4
  have hp := sq_nonneg (a := q.ev m)
  have hl := mul_nonneg (show 0 ≤ q.pair.ev (gram q k) - (q.ev m)^2 by grind)
    (show 0 ≤ q.pair.ev (gram q k) + (q.ev m)^2 by grind)
  unfold purity
  grind

theorem certificate (flip : q.Flip) (flip2 : q.pair.Flip)
    (hk : ∀ x y, 0 ≤ k x y) (pos : 0 < q.pair.ev (edge k))
    (row : ∀ x, q.ev (fun y => k x y ^ 2) = 1)
    (col : ∀ y, q.ev (fun x => k x y ^ 2) = 1)
    (w r : Quad I → R) (H : R) (hH : 0 ≤ H) (hw : ∀ i, 0 ≤ w i)
    (hr : ∀ i, r i * (edge k i.1 * edge k i.2) = direct k i)
    (mass : H ≤ q.pair.pair.ev (fun i => (direct k i)^2*w i)) :
    H^5 ≤ purity q k * q.pair.pair.ev (fun i => (w i)^5*(r i)^2) :=
  compare q.pair.pair (direct k) (fun i => edge k i.1) (fun i => edge k i.2)
    w r _ _ _ pos hH hw (fun _ => hk _ _) (fun _ => hk _ _) hr mass
    (crossed q k row col (edge k)) (crossed' q k flip2 row col (edge k)) (gramLower q k flip)

theorem dualMass (flip2 : q.pair.Flip) (row : ∀ x, q.ev (fun y => k x y ^ 2) = 1)
    (col : ∀ y, q.ev (fun x => k x y ^ 2) = 1)
    (w : Quad I → R) (g h : I × I → R) (H : R)
    (lower : H ≤ q.pair.ev g + q.pair.ev h)
    (major : ∀ i, g i.1 + h i.2 ≤ w i) :
    H ≤ q.pair.pair.ev (fun i => (direct k i)^2*w i) := by
  have e := q.pair.pair.mono
    (fun i => (direct k i)^2 * g i.1 + (direct k i)^2 * h i.2)
    (fun i => (direct k i)^2 * w i) (by
      intro i
      have hp := mul_nonneg (sq_nonneg (a := direct k i))
        (show 0 ≤ w i - (g i.1+h i.2) by have := major i; grind)
      grind)
  rw [q.pair.pair.add, crossed q k row col g, crossed' q k flip2 row col h] at e
  grind

theorem threshold (B C H : R) (h : H^5 ≤ B*C) (hb : 0 ≤ B)
    (hh : 0 < H) (hc : 1500*C ≤ 1501*H^5) : 1500 ≤ 1501*B := by
  have hp := mul_nonneg hb (show 0 ≤ 1501*H^5-1500*C by grind)
  have h2 := mul_pos hh hh
  have h5 := mul_pos (mul_pos h2 h2) hh
  apply Classical.byContradiction
  intro bad
  have he := mul_pos h5 (show 0 < 1500-1501*B by grind)
  grind

theorem telescope (l0 l1 l2 l3 l4 : R)
    (b0 : 1500*(2*l0-l1) ≤ 1) (b1 : 1500*(2*l1-l2) ≤ 1)
    (b2 : 1500*(2*l2-l3) ≤ 1) (b3 : 1500*(2*l3-l4) ≤ 1) :
    100*(16*l0-l4) ≤ 1 := by grind

-- Unnormalized K has rows (256^3,1), (1,256^2).
-- h0 and h1 are the squared norms of its rows, Z their sum.
def h0 : Nat := (256^3)^2+1
def h1 : Nat := (256^2)^2+1
def Z : Nat := h0+h1
theorem twoState :
    4*h0*h1 < Z^2 ∧
    1500*(Z^2)^5 ≤ 1501*(Z^2-4*h0*h1)^5 ∧
    10^14*Z^4 < h0^2*h1^2*(256^3*256^2)^2 ∧
    1500*Z^2 ≤ 1501*(h0^2+h1^2+2*(256^3+256^2)^2) := by decide


-- Converse. All constants here are independent of the size of the index set.
theorem gramUpper (flip : q.Flip) (hk : ∀ x y, 0 ≤ k x y)
    (row : ∀ x, q.ev (fun y => k x y ^ 2) = 1)
    (col : ∀ y, q.ev (fun x => k x y ^ 2) = 1) : purity q k ≤ q.pair.ev (edge k) := by
  have a : purity q k ≤ q.pair.ev (gram q k) := by
    apply q.pair.mono
    intro p
    have h0 : 0 ≤ gram q k p := by
      have l := q.mono (fun _ => 0) (fun y => k p.1 y * k p.2 y)
        (fun y => mul_nonneg (hk _ _) (hk _ _))
      rw [q.const] at l
      exact l
    have b := q.mono (fun y => 2*(k p.1 y*k p.2 y))
      (fun y => (k p.1 y)^2 + (k p.2 y)^2)
      (by intro y; have := sq_nonneg (a := k p.1 y-k p.2 y); grind)
    rw [q.scale,q.add,row,row] at b
    have d := mul_nonneg h0 (show 0 ≤ 1-gram q k p by unfold gram; grind)
    grind
  rw [gramMean q k flip] at a
  have b := q.mono (fun y => (q.ev (fun z => k z y))^2)
    (fun y => q.ev (fun z => k z y)) (by
      intro y
      have h0 := q.mono (fun _ => 0) (fun z => k z y) (fun z => hk z y)
      rw [q.const] at h0
      have h1 := jensen q (fun z => k z y)
      rw [col] at h1
      have h2 := mul_nonneg h0 h0
      have h3 : q.ev (fun z => k z y) ≤ 1 := by
        apply Classical.byContradiction
        intro bad
        have e := mul_pos (show 0 < q.ev (fun z => k z y)-1 by grind)
          (show 0 < q.ev (fun z => k z y)+1 by grind)
        grind
      have h4 := mul_nonneg h0 (show 0 ≤ 1-q.ev (fun z => k z y) by grind)
      grind)
  have e : q.pair.ev (edge k) = q.ev (fun y => q.ev (fun z => k z y)) := flip k
  grind

-- A quadratic minorant for (u*v)^(2/5) via the harmonic mean.
def psi (t : R) := 20*t + (-8)*t^2 + (-7)
noncomputable def cut (t : R) : R := by
  classical
  exact if t ≤ 0 then 0 else t

theorem cutSpec (t : R) : 0 ≤ cut t ∧ t ≤ cut t ∧ (cut t = 0 ∨ cut t = t) := by
  unfold cut
  split <;> grind

theorem harmonic (s p : R) (hs : 0 < s) (hp : 0 ≤ p) (hd : 0 ≤ s^2-4*p) :
    (-7 + 10*s - 4*s^2 + 8*p)*(p + 2*s) ≤ 25*p := by
  have a := mul_nonneg (mul_nonneg (show 0 ≤ s by grind) hd)
    (show 0 ≤ (4*s-5)^2+3 by have := sq_nonneg (a := 4*s-5); grind)
  have b := mul_nonneg (mul_nonneg hp (show 0 ≤ s by grind))
    (mul_nonneg (sq_nonneg (a := s-2)) (show 0 ≤ s+7 by grind))
  have c := mul_nonneg (sq_nonneg (a := s)) (mul_nonneg hp hd)
  apply Classical.byContradiction
  intro bad
  have d := mul_pos (mul_pos hs hs)
    (show 0 < (-7 + 10*s - 4*s^2 + 8*p)*(p + 2*s) - 25*p by grind)
  grind

theorem fifth (w u v : R) (hw : 0 ≤ w) (hu : 0 < u) (hv : 0 < v)
    (hle : w*(u*v+2*(u+v)) ≤ 50*(u*v)) : w^5 ≤ 10^5*(u*v)^2 := by
  have hp := mul_pos hu hv
  have a := young (10*(u*v)) (w*u) (w*v) (by grind)
    (mul_nonneg hw (by grind)) (mul_nonneg hw (by grind))
  have b := mul_nonneg (sq_nonneg (a := w^2*(u*v)))
    (show 0 ≤ 50*(u*v)-w*(u*v+2*(u+v)) by grind)
  apply Classical.byContradiction
  intro bad
  have c := mul_pos (mul_pos hp (mul_pos hp hp))
    (show 0 < w^5 - 10^5*(u*v)^2 by grind)
  grind

theorem taper (u v : R) (hu : 0 < u) (hv : 0 < v) :
    (cut (psi u + psi v))^5 ≤ 10^5*(u*v)^2 := by
  obtain ⟨a, _, b⟩ := cutSpec (psi u + psi v)
  apply fifth _ _ _ a hu hv
  have he := harmonic (u+v) (u*v) (by grind) (by have := mul_pos hu hv; grind)
    (by have := sq_nonneg (a := u-v); grind)
  have hp := mul_pos hu hv
  rcases b with b | b
  · rw [b]
    grind
  · rw [b]
    unfold psi
    grind

noncomputable def trial (k : I → I → R) (i : Quad I) :=
  cut (psi (edge k i.1) + psi (edge k i.2))

theorem trialCost (hk : ∀ x y, 0 < k x y) (r : Quad I → R)
    (hr : ∀ i, r i * (edge k i.1 * edge k i.2) = direct k i)
    (row : ∀ x, q.ev (fun y => k x y ^ 2) = 1)
    (col : ∀ y, q.ev (fun x => k x y ^ 2) = 1) :
    q.pair.pair.ev (fun i => (trial k i)^5*(r i)^2) ≤ 10^5 := by
  have a := q.pair.pair.mono (fun i => (trial k i)^5*(r i)^2)
    (fun i => 10^5*((direct k i)^2*1)) (by
      intro i
      have h := taper (edge k i.1) (edge k i.2) (hk _ _) (hk _ _)
      have e := mul_nonneg (sq_nonneg (a := r i))
        (show 0 ≤ 10^5*(edge k i.1*edge k i.2)^2 - (trial k i)^5 by unfold trial; grind)
      rw [← hr i]
      grind)
  rw [q.pair.pair.scale, crossed q k row col (fun _ => 1), q.pair.const] at a
  grind

theorem trialMass (flip : q.Flip) (flip2 : q.pair.Flip)
    (hk : ∀ x y, 0 ≤ k x y)
    (row : ∀ x, q.ev (fun y => k x y ^ 2) = 1)
    (col : ∀ y, q.ev (fun x => k x y ^ 2) = 1) :
    10*(4*purity q k-3) ≤ q.pair.pair.ev (fun i => (direct k i)^2*trial k i) := by
  have h : q.pair.ev (fun p => (edge k p)^2) = 1 := by
    change q.ev (fun x => q.ev (fun y => (k x y)^2)) = 1
    simp only [row,q.const]
  have hs : q.pair.ev (fun p => psi (edge k p)) = 20*q.pair.ev (edge k)-15 := by
    unfold psi
    rw [q.pair.add, q.pair.add, q.pair.scale, q.pair.scale, h, q.pair.const]
    grind
  apply dualMass q k flip2 row col _ (fun p => psi (edge k p)) (fun p => psi (edge k p))
  · have := gramUpper q k flip hk row col
    grind
  · intro i
    exact (cutSpec _).2.1

#print axioms certificate
#print axioms dualMass
#print axioms threshold
#print axioms telescope
#print axioms twoState
#print axioms trialCost
#print axioms trialMass

end Exchange
