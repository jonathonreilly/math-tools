import Std
open Std Lean.Grind

/- A positive normalized mean with the product interchange law.
   Finite probability spaces are the intended instance. No axiom about
   Yang--Mills, Hilbert space spectra or limits is declared here. -/
namespace Patch
variable {X R : Type} [CommRing R] [LE R]

structure Mean (X R : Type) [CommRing R] [LE R] where
  E : (X → R) → R
  const : ∀ r, E (fun _ => r) = r
  sub : ∀ f g, E (fun x => f x - g x) = E f - E g
  scale : ∀ r f, E (fun x => r * f x) = r * E f
  mono : ∀ f g, (∀ x, f x ≤ g x) → E f ≤ E g
  swap : ∀ f : X → X → R, E (fun x => E (f x)) = E (fun y => E (fun x => f x y))

variable (μ : Mean X R)
theorem positive (f : X → R) (p : ∀ x, 0 ≤ f x) : 0 ≤ μ.E f := by
  have h := μ.mono (fun _ => 0) f p
  rwa [μ.const] at h

theorem squareDiff (f g : X → R) :
    μ.E (fun x => (f x - g x)^2) =
    μ.E (fun x => (f x)^2) - (2 * μ.E (fun x => f x * g x) - μ.E (fun x => (g x)^2)) := by
  have h : (fun x => (f x - g x)^2) =
           (fun x => (f x)^2 - (2 * (f x * g x) - (g x)^2)) := by
    funext x
    grind
  rw [h, μ.sub, μ.sub, μ.scale]

theorem variance (f : X → R) :
    μ.E (fun x => (f x - μ.E f)^2) = μ.E (fun x => (f x)^2) - (μ.E f)^2 := by
  rw [squareDiff μ f (fun _ => μ.E f)]
  have h : (fun x => f x * μ.E f) = (fun x => μ.E f * f x) := by funext x; grind
  rw [h, μ.scale, μ.const]
  grind

def row (k : X → X → R) (x : X) := μ.E (k x)
def gram (k : X → X → R) (x y : X) := μ.E (fun z => k x z * k y z)
def cost (k : X → X → R) :=
  μ.E (fun y => μ.E (fun x => ((k x y - row μ k x) - (row μ k y - μ.E (row μ k)))^2))

variable (k : X → X → R) (sym : ∀ x y, k x y = k y x)
  (unitRow : ∀ x, μ.E (fun z => (k x z)^2) = 1)
  (nn : ∀ x y, 0 ≤ k x y)

include sym unitRow in
theorem costIdentity :
    cost μ k = 1 - 2 * μ.E (fun x => (row μ k x)^2) + (μ.E (row μ k))^2 := by
  let b := row μ k
  let u := fun x y => k x y - b x
  have cent (y : X) : μ.E (fun x => u x y) = b y - μ.E b := by
    have h : (fun x => k x y) = k y := funext (fun x => sym x y)
    dsimp [u]
    rw [μ.sub, h]
    rfl
  have hv (y : X) : μ.E (fun x => (u x y - (b y - μ.E b))^2) =
      μ.E (fun x => (u x y)^2) - (b y - μ.E b)^2 := by
    have h := variance μ (fun x => u x y)
    rw [cent] at h
    exact h
  have hu (x : X) : μ.E (fun y => (u x y)^2) = 1 - (b x)^2 := by
    have h := variance μ (k x)
    rw [unitRow] at h
    exact h
  change μ.E (fun y => μ.E (fun x => (u x y - (b y - μ.E b))^2)) =
    1 - 2 * μ.E (fun x => (b x)^2) + (μ.E b)^2
  simp only [hv]
  rw [μ.sub, variance, ← μ.swap (fun x y => (u x y)^2)]
  simp only [hu]
  rw [μ.sub, μ.const]
  grind

include sym in
theorem gramMean :
    μ.E (fun x => μ.E (gram μ k x)) = μ.E (fun x => (row μ k x)^2) := by
  have h (z : X) : μ.E (fun y => k y z) = row μ k z := by
    rw [show (fun y => k y z) = k z from funext (fun y => sym y z)]
    rfl
  have h1 (x : X) : μ.E (gram μ k x) = μ.E (fun z => row μ k z * k x z) := by
    unfold gram
    rw [μ.swap (fun y z => k x z * k y z)]
    simp only [μ.scale, h]
    congr 1
    funext z
    grind
  simp only [h1]
  rw [μ.swap (fun x z => row μ k z * k x z)]
  simp only [μ.scale, h]
  congr 1
  funext z
  grind

variable [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

include sym unitRow nn in
theorem gramBounds :
    (μ.E (row μ k))^2 ≤ μ.E (fun x => (row μ k x)^2) ∧
    μ.E (fun x => μ.E (fun y => (gram μ k x y)^2)) ≤ μ.E (fun x => (row μ k x)^2) := by
  constructor
  · have h := positive μ (fun x => (row μ k x - μ.E (row μ k))^2)
      (fun _ => OrderedRing.sq_nonneg)
    rw [variance] at h
    grind
  · rw [← gramMean μ k sym]
    apply μ.mono
    intro x
    apply μ.mono
    intro y
    have a : 0 ≤ gram μ k x y :=
      positive μ _ (fun z => OrderedRing.mul_nonneg (nn x z) (nn y z))
    have b := positive μ (fun z => (k x z - k y z)^2) (fun _ => OrderedRing.sq_nonneg)
    rw [squareDiff, unitRow, unitRow] at b
    have hb : 0 ≤ 1 - gram μ k x y := by unfold gram; grind
    have h := OrderedRing.mul_nonneg a hb
    grind

theorem neutral (j a c t : R) (hJ : j = 1 - 2*c + a^2)
    (ht : c ≤ t*a) (hj : 3*j ≤ 1) : 2 ≤ 3*t^2 := by
  have ha : 0 ≤ (t-a)^2 := OrderedRing.sq_nonneg
  grind

/- Sharpness on the constant-plus-sign kernel. Here s is the squared
   coefficient and z the squared Hilbert--Schmidt normalization. -/
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem binary (s z : R) (hz : z = 1+s) :
    z^2 - (1+s^2) = 2*s ∧
    z^2 - (1+s^2) - s*z = s*(1-s) ∧
    2*s*z - (z^2 - (1+s^2)) = 2*s^2 := by grind

#print axioms costIdentity
#print axioms gramMean
#print axioms gramBounds
#print axioms neutral
#print axioms binary
end Patch
