import Std
open Std Lean.Grind Lean.Grind.OrderedRing

/- Polynomial checks for the exchange bound.
   All probabilities in the inequalities are unnormalized.
   Geometric means are inputs, so the proof works over ordered rings. -/
namespace Slab
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem geom (a b c : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (_hc : 0 ≤ c)
    (he : c^2 = a*b) : 2*c ≤ a+b := by
  have hs := sq_nonneg (a := a-b)
  apply Classical.byContradiction
  intro bad
  have hp : 0 < (2*c - a - b) * (2*c + a + b) := mul_pos (by grind) (by grind)
  grind

theorem cancel_nonneg (a b : R) (hb : 0 < b) (hp : 0 ≤ a*b) : 0 ≤ a := by
  apply Classical.byContradiction
  intro bad
  have := mul_neg_of_neg_of_pos (show a < 0 by grind) hb
  grind

theorem logistic (a b c x y z : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : 0 ≤ c) (hc1 : c ≤ 1) (he : c^2 = a*b)
    (hx : x*(1+a) = a) (hy : y*(1+b) = b) (hz : z*(1+c) = c) :
    2*z ≤ x+y := by
  have ham := geom a b c ha hb hc he
  have hp : 0 < (1+a)*(1+b)*(1+c) := mul_pos (mul_pos (by grind) (by grind)) (by grind)
  have eq : (x+y-2*z)*((1+a)*(1+b)*(1+c)) =
      (a+b-2*c)*(1-c) := by
    have e1 := congrArg (fun t => t*((1+b)*(1+c))) hx
    have e2 := congrArg (fun t => t*((1+a)*(1+c))) hy
    have e3 := congrArg (fun t => t*((1+a)*(1+b))) hz
    have e4 := congrArg (fun t => t*(1+c)) he
    grind
  have h0 : 0 ≤ (a+b-2*c)*(1-c) := mul_nonneg (by grind) (by grind)
  have := cancel_nonneg (x+y-2*z) _ hp (by rw [eq]; exact h0)
  grind


/-- A node records h and the fraction h^3/(1+h^3). -/
structure Node (R : Type) [CommRing R] [LE R] where
  h : R
  w : R
  lo : 0 ≤ h
  hi : h ≤ 1
  wn : 0 ≤ w
  link : w * (1+h^3) = h^3

def v (H : R) (a : Node R) := (a.h+H)*a.w

theorem cubelo (a : R) (ha : 0 ≤ a) : 0 ≤ a^3 := by
  have h := mul_nonneg (sq_nonneg (a := a)) ha
  grind

theorem cubehi (a : R) (ha : 0 ≤ a) (ha' : a ≤ 1) : a^3 ≤ 1 := by
  have h1 := mul_nonneg ha (show 0 ≤ 1-a by grind)
  have h2 := mul_nonneg (sq_nonneg (a := a)) (show 0 ≤ 1-a by grind)
  grind

theorem aligned (a b : Node R) : 0 ≤ (a.h-b.h)*(a.w-b.w) := by
  have ca := cubelo a.h a.lo
  have cb := cubelo b.h b.lo
  have hp : 0 < (1+a.h^3)*(1+b.h^3) := mul_pos (by grind) (by grind)
  have h1 : (a.w-b.w)*((1+a.h^3)*(1+b.h^3)) = a.h^3-b.h^3 := by
    have e1 := congrArg (fun t => t*(1+b.h^3)) a.link
    have e2 := congrArg (fun t => t*(1+a.h^3)) b.link
    grind
  apply cancel_nonneg _ _ hp
  have h2 : 0 ≤ a.h^2 + a.h*b.h + b.h^2 := by
    have := mul_nonneg a.lo b.lo
    have := sq_nonneg (a := a.h)
    have := sq_nonneg (a := b.h)
    grind
  have fact : (a.h-b.h)*(a.w-b.w)*((1+a.h^3)*(1+b.h^3)) =
      (a.h-b.h)^2 * (a.h^2 + a.h*b.h + b.h^2) := by
    rw [show ∀ x y z : R, x*y*z = x*(y*z) by intros; grind, h1]
    grind
  rw [fact]
  exact mul_nonneg sq_nonneg h2

theorem smooth (H : R) (hH : 0 ≤ H) (a b c : Node R)
    (he : c.h^2 = a.h*b.h) : 2*v H c ≤ v H a + v H b := by
  have e : (c.h^3)^2 = a.h^3*b.h^3 := by
    have : (c.h^2)^3 = (a.h*b.h)^3 := congrArg (fun t => t^3) he
    grind
  have h := logistic _ _ _ _ _ _ (cubelo _ a.lo) (cubelo _ b.lo)
    (cubelo _ c.lo) (cubehi _ c.lo c.hi) e a.link b.link c.link
  have h1 := aligned a b
  have h2 := geom _ _ _ a.lo b.lo c.lo he
  have h3 := mul_nonneg (show 0 ≤ a.h+b.h-2*c.h by grind)
    (show 0 ≤ a.w+b.w by have := a.wn; have := b.wn; grind)
  have h4 := mul_nonneg (show 0 ≤ c.h+H by have := c.lo; grind)
    (show 0 ≤ a.w+b.w-2*c.w by grind)
  unfold v
  grind

theorem four (a b c d i j g : Node R)
    (ei : i.h^2 = a.h*b.h) (ej : j.h^2 = c.h*d.h)
    (eg : g.h^2 = i.h*j.h) :
    let H := a.h*b.h*c.h*d.h
    4*H ≤ v H a + v H b + v H c + v H d := by
  let H := a.h*b.h*c.h*d.h
  have e : H = g.h^4 := by
    have e1 : (g.h^2)^2 = (i.h*j.h)^2 := congrArg (fun t => t^2) eg
    have e2 : (i.h*j.h)^2 = i.h^2*j.h^2 := by grind
    rw [ei, ej] at e2
    unfold H
    grind
  have hH : 0 ≤ H := by
    rw [e, show g.h^4 = (g.h^2)^2 by grind]
    exact sq_nonneg
  have t1 := smooth H hH a b i ei
  have t2 := smooth H hH c d j ej
  have t3 := smooth H hH i j g eg
  have t4 : v H g = H := by
    unfold v
    rw [e]
    have := congrArg (fun t => g.h*t) g.link
    grind
  change 4*H ≤ v H a + v H b + v H c + v H d
  grind


/-- Parity recursion for all normalized orientation weights (1 ± h). -/
def orientation : List R → R × R
  | [] => (1,0)
  | a::xs =>
    let p := orientation xs
    ((1+a)*p.1+(1-a)*p.2, (1-a)*p.1+(1+a)*p.2)

def product : List R → R
  | [] => 1
  | a::xs => a * product xs

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem parity (xs : List R) :
    (orientation xs).1 + (orientation xs).2 = 2^xs.length ∧
    (orientation xs).1 - (orientation xs).2 = 2^xs.length * product xs := by
  induction xs with
  | nil => simp only [orientation, product, List.length_nil]; constructor <;> grind
  | cons a xs ih =>
    obtain ⟨hs,hd⟩ := ih
    simp only [orientation, product, List.length_cons]
    rw [Semiring.pow_succ]
    have := congrArg (fun t => a*t) hd
    constructor <;> grind

theorem localCharge (a : Node R) (t f : R)
    (hf : f*(1+a.h)*(1+a.h^3) = 4*a.h^4) :
    f*(1+a.h)*(1+t) = 4*v (a.h*t) a := by
  have hp : 0 < 1+a.h^3 := by have := cubelo _ a.lo; grind
  have hw : f*(1+a.h) = 4*a.h*a.w := by
    have hh : (f*(1+a.h)-4*a.h*a.w)*(1+a.h^3) = 0 := by
      have := congrArg (fun z => 4*a.h*z) a.link
      grind
    have ha := cancel_nonneg (f*(1+a.h)-4*a.h*a.w) _ hp (by grind)
    have hb := cancel_nonneg (4*a.h*a.w-f*(1+a.h)) _ hp (by grind)
    grind
  rw [hw]
  unfold v
  grind

theorem reparam (r h f : R) (hr : r*(1+h) = 2*h)
    (hf : f * (1+3*(1-r)^2) = r^4) : f*(1+h)*(1+h^3) = 4*h^4 := by
  have h1 : (1-r)*(1+h) = 1-h := by grind
  have h2 : (1+3*(1-r)^2)*(1+h)^4 = 4*(1+h)*(1+h^3) := by
    have := congrArg (fun t => t^2 * (1+h)^2) h1
    grind
  have h6 : 4*(f*(1+h)*(1+h^3)) = 4*(4*h^4) := by
    calc
      _ = f*((1+3*(1-r)^2)*(1+h)^4) := by rw [h2]; grind
      _ = r^4*(1+h)^4 := by rw [← Semiring.mul_assoc, hf]
      _ = (r*(1+h))^4 := by grind
      _ = _ := by rw [hr]; grind
  grind

structure Charge (a : Node R) where
  r : R
  f : R
  miss : r*(1+a.h) = 2*a.h
  paid : f*(1+3*(1-r)^2) = r^4

/-- Once the four preferred edges have even parity, the weight of orientations
    preferring the first edge is (1+a)(1+bcd) times four. Average the costs
    over four edges. The resulting sum dominates even minus odd. -/
theorem orbit (a b c d i j g : Node R)
    (ei : i.h^2 = a.h*b.h) (ej : j.h^2 = c.h*d.h)
    (eg : g.h^2 = i.h*j.h)
    (A : Charge a) (B : Charge b) (C : Charge c) (D : Charge d) :
    let p := orientation [a.h,b.h,c.h,d.h]
    p.1 - p.2 ≤
      A.f*(1+a.h)*(1+b.h*c.h*d.h) + B.f*(1+b.h)*(1+a.h*c.h*d.h) +
      C.f*(1+c.h)*(1+a.h*b.h*d.h) + D.f*(1+d.h)*(1+a.h*b.h*c.h) := by
  dsimp only
  rw [(parity [a.h,b.h,c.h,d.h]).2]
  simp only [product, List.length_cons, List.length_nil]
  rw [localCharge a _ A.f (reparam _ _ _ A.miss A.paid),
      localCharge b _ B.f (reparam _ _ _ B.miss B.paid),
      localCharge c _ C.f (reparam _ _ _ C.miss C.paid),
      localCharge d _ D.f (reparam _ _ _ D.miss D.paid)]
  rw [show a.h*(b.h*c.h*d.h) = a.h*b.h*c.h*d.h by grind,
      show b.h*(a.h*c.h*d.h) = a.h*b.h*c.h*d.h by grind,
      show c.h*(a.h*b.h*d.h) = a.h*b.h*c.h*d.h by grind,
      show d.h*(a.h*b.h*c.h) = a.h*b.h*c.h*d.h by grind]
  have := four a b c d i j g ei ej eg
  grind

theorem sharpen (r f : R) (hf : f * (1+3*(1-r)^2) = r^4)
    (hp : 0 ≤ f) : f ≤ r^4 := by
  have := mul_nonneg hp (sq_nonneg (a := 1-r))
  grind

theorem target (s h : R) (_hp : 0 ≤ s) (hs : 1501*s ≤ 1)
    (hh : h*(1-s) ≤ s) : 1500*h ≤ 1 := by
  apply Classical.byContradiction
  intro hn
  have h0 : 0 < 1500*h-1 := by grind
  have h1 : 0 < 1-s := by grind
  have := mul_pos h0 h1
  grind

theorem axes (a b c d : R) (ha : 1500*a ≤ 1) (hb : 1500*b ≤ 1)
    (hc : 1500*c ≤ 1) (hd : 1500*d ≤ 1) :
    100*(8*a+4*b+2*c+d) ≤ 1 := by grind

/-- Integer test in the two-state example after clearing positive denominators. -/
theorem binaryExample :
    let n := 7992^2 * 11^4
    let d := 8 * 7321^2 * 36^4
    1501*n > d ∧
    1501*n*36^2 ≤ d*(36^2+3*25^2) ∧
    1501*2*11^4 ≤ (11^4+1)^2 := by decide

/-- Two possible signs on opposite cube faces. The two small cells together
    have weight b. Each of the other two receives at least twice b. -/
theorem cubeSign (u v w x : R) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hw : 2*(u+v) ≤ w) (hx : 2*(u+v) ≤ x) (hp : 0 < w) (hq : 0 < x) :
    16*u*v ≤ w*x ∧ u*v < w*x := by
  have h := mul_le_mul_of_nonneg_right hw (show 0 ≤ x by grind)
  have k := mul_le_mul_of_nonneg_left hx (show 0 ≤ 2*(u+v) by grind)
  have := sq_nonneg (a := u-v)
  have := mul_pos hp hq
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- One coordinate of the collision-energy derivative identity. -/
theorem exchange (s v u w : R) :
    2*s*v*(s*v+u-w)-(s*v+u-w)^2 =
    (s*v+u)^2-w^2-2*u*(s*v+u-w) := by grind

#print axioms orbit
#print axioms parity
#print axioms four
#print axioms localCharge
#print axioms reparam
#print axioms sharpen
#print axioms target
#print axioms axes
#print axioms binaryExample
#print axioms cubeSign
#print axioms exchange
end Slab
