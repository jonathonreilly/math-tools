import Std

/- Finite probability spaces over a linearly ordered commutative ring.
   Hypotheses on the averaging operators state the laws used.
   No existence or regularity of Wilson measures is assumed as a theorem. -/
open Std Lean.Grind
namespace Mixture
variable {R X Y : Type} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

structure Average (X R : Type) [CommRing R] [LE R] where
  E : (X → R) → R
  const : ∀ c, E (fun _ => c) = c
  mono : ∀ f g, (∀ x, f x ≤ g x) → E f ≤ E g
  add : ∀ f g, E (fun x => f x + g x) = E f + E g
  mul : ∀ (c : R) f, E (fun x => c * f x) = c * E f

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem aboveZero (A : Average X R) (f : X → R) (h : ∀ x, 0 ≤ f x) :
    0 ≤ A.E f := by
  have m := A.mono (fun _ => 0) f h
  rwa [A.const] at m

theorem jensen (A : Average X R) (f : X → R) :
    (A.E f)^2 ≤ A.E (fun x => f x ^ 2) := by
  have h := A.mono (fun x => (2 * A.E f) * f x)
      (fun x => f x ^ 2 + (A.E f)^2) (by
    intro x
    have := OrderedRing.sq_nonneg (a := f x - A.E f)
    grind)
  rw [A.mul, A.add, A.const] at h
  grind

theorem unitProduct (A : Average X R) (f g : X → R)
    (hf : A.E (fun x => f x ^ 2) = 1) (hg : A.E (fun x => g x ^ 2) = 1) :
    A.E (fun x => f x * g x) ≤ 1 := by
  have h := A.mono (fun x => 2 * (f x * g x)) (fun x => f x^2 + g x^2) (by
    intro x
    have := OrderedRing.sq_nonneg (a := f x - g x)
    grind)
  rw [A.mul, A.add, hf, hg] at h
  grind

theorem shrink (x : R) (hx : 0 ≤ x) (cap : x ≤ 1) : x^2 ≤ x := by
  have := OrderedRing.mul_le_mul_of_nonneg_left cap hx
  grind

theorem squareMono (x y : R) (hx : 0 ≤ x) (le : x ≤ y) : x^2 ≤ y^2 := by
  have := OrderedRing.mul_nonneg (show 0 ≤ y - x by grind) (show 0 ≤ y + x by grind)
  grind

-- z = sqrt(d pi / d(mu x nu)), both marginal densities are one.
-- p is the weighted four-cycle integral and u is affinity with independence.
theorem sandwich (A : Average X R) (B : Average Y R)
    (swap : ∀ F : X → Y → R, A.E (fun x => B.E (F x)) =
      B.E (fun y => A.E (fun x => F x y)))
    (z : X → Y → R) (hz : ∀ x y, 0 ≤ z x y)
    (row : ∀ x, B.E (fun y => z x y ^ 2) = 1)
    (col : ∀ y, A.E (fun x => z x y ^ 2) = 1) :
    let m := fun y => A.E (fun x => z x y)
    let a := fun x w => B.E (fun y => z x y * z w y)
    let u := B.E m
    let p := A.E (fun x => A.E (fun w => a x w ^ 2))
    u^4 ≤ p ∧ p ≤ u := by
  intro m a u p
  have hm : ∀ y, 0 ≤ m y := fun y => aboveZero A _ (fun x => hz x y)
  have hm1 : ∀ y, m y ≤ 1 := by
    intro y
    have h := unitProduct A (fun x => z x y) (fun _ => 1) (col y) (by rw [A.const]; grind)
    have e : (fun x => z x y * 1) = (fun x => z x y) := by
      funext x
      grind
    rw [e] at h
    exact h
  have ha : ∀ x w, 0 ≤ a x w := fun x w =>
    aboveZero B _ (fun y => OrderedRing.mul_nonneg (hz x y) (hz w y))
  have ha1 : ∀ x w, a x w ≤ 1 := fun x w => unitProduct B (z x) (z w) (row x) (row w)
  have exchange : A.E (fun x => A.E (a x)) = B.E (fun y => m y ^ 2) := by
    have inner (x : X) : A.E (a x) = B.E (fun y => z x y * m y) := by
      unfold a
      rw [swap (fun w y => z x y * z w y)]
      simp only [A.mul, m]
    simp only [inner]
    rw [swap (fun x y => z x y * m y)]
    apply congrArg B.E
    funext y
    have commute : (fun x => z x y * m y) = (fun x => m y * z x y) := by
      funext x
      grind
    rw [commute, A.mul]
    unfold m
    grind
  constructor
  · have first := jensen B m
    rw [← exchange] at first
    have second := squareMono _ _ (OrderedRing.sq_nonneg (a := B.E m)) first
    have third := jensen A (fun x => A.E (a x))
    have fourth := A.mono (fun x => A.E (a x) ^ 2)
      (fun x => A.E (fun w => a x w ^ 2)) (fun x => jensen A (a x))
    unfold u p
    grind
  · have first : p ≤ A.E (fun x => A.E (a x)) :=
      A.mono _ _ (fun x => A.mono _ _ (fun w => shrink _ (ha x w) (ha1 x w)))
    rw [exchange] at first
    have second := B.mono (fun y => m y ^ 2) m (fun y => shrink _ (hm y) (hm1 y))
    unfold u
    grind

-- q = cos² t, b = sin² t, z = terminal density square root.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem mixtureIdentity (q b z : R) (unit : q+b=1) :
    (q+z^2*b)*(z^2*q+b) - z^2 = (z^2-1)^2*q*b := by
  have e : q = 1-b := by grind
  rw [e]
  grind

#print axioms sandwich
#print axioms mixtureIdentity
end Mixture
