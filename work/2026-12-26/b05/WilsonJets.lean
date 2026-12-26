import Std

/- Pure algebra of the transfer argument. Integration is an abstract linear
functional, so analytic statements about the Wilson kernel are separate. -/
open Lean.Grind
namespace WilsonJets
variable {R X : Type} [CommRing R]

structure Functional (X R : Type) [CommRing R] where
  eval : (X → R) → R
  sub : ∀ f g, eval (fun x => f x - g x) = eval f - eval g
  scale : ∀ (a : R) f, eval (fun x => a * f x) = a * eval f

abbrev Ker (X R : Type) := X → X → R

def minor (A : Ker X R) (x y u v : X) :=
  A x u * A y v - A x v * A y u

def comp (I : Functional X R) (A B : Ker X R) : Ker X R :=
  fun x y => I.eval (fun i => A x i * B i y)

def steps (I : Functional X R) (A : Ker X R) : Nat → Ker X R
  | 0 => A
  | n+1 => comp I A (steps I A n)

theorem cb (I : Functional X R) (A B : Ker X R) (x y u v : X) :
    I.eval (fun i => I.eval (fun j => minor A x y i j * minor B i j u v)) =
    2 * minor (comp I A B) x y u v := by
  have sep (f g : X → R) :
      I.eval (fun i => I.eval (fun j => f i * g j)) = I.eval g * I.eval f := by
    simp only [I.scale]
    have w : (fun i => f i * I.eval g) = (fun i => I.eval g * f i) := by
      funext i
      exact CommSemiring.mul_comm _ _
    rw [w, I.scale]
  have ex (i j : X) : minor A x y i j * minor B i j u v =
      ((A x i * B i u) * (A y j * B j v) - (A x i * B i v) * (A y j * B j u)) -
      ((A y i * B i u) * (A x j * B j v) - (A y i * B i v) * (A x j * B j u)) := by
    unfold minor
    grind
  simp only [ex, I.sub, sep]
  unfold minor comp
  grind

def HasFactor (s : R) (A : Ker X R) :=
  ∃ f : X → X → X → X → R, ∀ x y u v, minor A x y u v = s * f x y u v

theorem one_step (a b : X → R) (s : R) (E : Ker X R) :
    HasFactor s (fun x u => a x * b u + s * E x u) := by
  refine ⟨fun x y u v => a x * b u * E y v + a y * b v * E x u -
    a x * b v * E y u - a y * b u * E x v + s * minor E x y u v, ?_⟩
  intro x y u v
  unfold minor
  grind

theorem multiply (I : Functional X R) (half : R) (h : half * 2 = 1)
    {A B : Ker X R} {s t : R} (ha : HasFactor s A) (hb : HasFactor t B) :
    HasFactor (s*t) (comp I A B) := by
  obtain ⟨f,hf⟩ := ha
  obtain ⟨g,hg⟩ := hb
  refine ⟨fun x y u v => half * I.eval (fun i => I.eval (fun j => f x y i j * g i j u v)), ?_⟩
  intro x y u v
  have H := cb I A B x y u v
  have e (i j : X) : minor A x y i j * minor B i j u v =
      (s*t) * (f x y i j * g i j u v) := by
    rw [hf, hg]
    grind
  simp only [e, I.scale] at H
  rw [← Semiring.mul_assoc, CommSemiring.mul_comm (s*t) half, Semiring.mul_assoc, H,
    ← Semiring.mul_assoc, h, Semiring.one_mul]

def traceK (I : Functional X R) (A : Ker X R) := I.eval (fun x => A x x)

theorem paired_trace (I : Functional X R) (A : Ker X R) :
    traceK I A * traceK I A - traceK I (comp I A A) =
      I.eval (fun i => I.eval (fun j => minor A i j i j)) := by
  have e (i j : X) : minor A i j i j = A i i * A j j - A i j * A j i := by
    unfold minor
    grind
  simp only [e, I.sub, I.scale]
  have w : (fun i => A i i * I.eval (fun j => A j j)) =
           (fun i => I.eval (fun j => A j j) * A i i) := by
    funext i
    exact CommSemiring.mul_comm _ _
  rw [w, I.scale]
  rfl

theorem doubling (I : Functional X R) (half : R) (h : half * 2 = 1)
    (z : R) (A : Ker X R) (ha : HasFactor (z^4) A) (n : Nat) :
    let T := steps I A n
    ∃ c : R, traceK I T * traceK I T - traceK I (comp I T T) = z^(4*(n+1)) * c := by
  have aux (k : Nat) : HasFactor (z^(4*(k+1))) (steps I A k) := by
    induction k with
    | zero => exact ha
    | succ k ih =>
      rw [steps, Nat.mul_succ 4 (k+1), Nat.add_comm, Semiring.pow_add]
      exact multiply I half h ha ih
  obtain ⟨f,hf⟩ := aux n
  refine ⟨I.eval (fun i => I.eval (fun j => f i j i j)), ?_⟩
  rw [paired_trace]
  simp only [hf, I.scale]

#print axioms one_step
#print axioms doubling
end WilsonJets

namespace WilsonJets
variable {R : Type} [CommRing R]

def geom (x : R) : Nat → R
  | 0 => 0
  | n+1 => 1 + x * geom x n

theorem geometric (x : R) (m : Nat) : (1-x)*geom x m = 1-x^m := by
  induction m with
  | zero => simp only [geom, Semiring.pow_zero]; grind
  | succ n ih =>
    rw [geom, Semiring.pow_succ]
    grind

-- x and y are the two conjugate radial phases. p is the Poisson kernel.
theorem poisson (x y p : R) (hp : p * ((1-x)*(1-y)) = 1-x*y) (m : Nat) :
    p * (1 - x^m - y^m + x^m*y^m) = (1-x*y) * (geom x m * geom y m) := by
  calc
    _ = p * ((1-x^m)*(1-y^m)) := by grind
    _ = p * ((1-x)*(1-y)) * (geom x m * geom y m) := by
      rw [← geometric x m, ← geometric y m]
      grind
    _ = _ := by rw [hp]

-- u and v are nonnegative Poisson averages, a and b their cosine-weighted versions.
-- Apply twice, in opposite orders.
theorem relative [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
    (u v a b r : R) (hr : 0 ≤ r) (ha : a ≤ u) (hb : -v ≤ b)
    (h : (1+r*r)*u - (r+r)*a = (1+r*r)*v - (r+r)*b) :
    (1+r*r)*(u-v) ≤ (r+r)*(u+v) := by
  have hc : a-b ≤ u+v := by grind
  have hd : 0 ≤ r+r := by grind
  have he : (1+r*r)*(u-v) = (r+r)*(a-b) := by grind
  rw [he]
  exact OrderedRing.mul_le_mul_of_nonneg_left hc hd

theorem axis_sum (v : R) :
    8*(2*(3*v)) + 4*(2*(3*(2*v))) + 2*(2*(3*(4*v))) + 2*(3*(8*v)) = 192*v := by
  grind

#print axioms poisson
#print axioms relative
#print axioms axis_sum
end WilsonJets
