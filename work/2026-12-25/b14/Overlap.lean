import Init

/- The overlap estimate for two gauge-averaged heat laws.
   An expectation on all functions covers finite probability spaces.
   The integrals, Fubini step and heat estimates in the note are analytic
   inputs. No assumption here concerns the Wilson uniformity question. -/
open Lean.Grind
namespace HeatOverlap

variable {R : Type} [CommRing R] [LE R] [LT R]
         [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
variable {α : Type}

structure Mean (α R : Type) [CommRing R] [LE R] where
  val : (α → R) → R
  mono : ∀ f g, (∀ x, f x ≤ g x) → val f ≤ val g
  const : ∀ c, val (fun _ => c) = c
  add : ∀ f g, val (fun x => f x + g x) = val f + val g
  sub : ∀ f g, val (fun x => f x - g x) = val f - val g
  scale : ∀ (c : R) f, val (fun x => c * f x) = c * val f

theorem sqGap (u : R) (hu : 0 ≤ u) : (u-1)^2 ≤ (u^2-1)^2 := by
  have he : 0 ≤ (u-1)^2 := OrderedRing.sq_nonneg
  have ht : 0 ≤ u^2+2*u := by
    have hp : 0 ≤ u^2 := OrderedRing.sq_nonneg
    grind
  have h := OrderedRing.mul_le_mul_of_nonneg_left ht he
  grind

theorem point (a b m r u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (ha : a = u^2) (hb : b = v^2) (hm : 0 < m) (hr : m*r = a*b) :
    a+b-m-2*((a-1)^2+(b-1)^2) ≤ r := by
  have hp : 0 ≤ (u*v-m)^2 := OrderedRing.sq_nonneg
  have ht : 2*u*v ≤ r+m := by
    apply Classical.byContradiction
    intro h
    have he : 0 < 2*u*v-(r+m) := by grind
    have hs := OrderedRing.mul_pos hm he
    grind
  subst a b
  clear hr hp
  have h₁ := sqGap u hu
  have h₂ := sqGap v hv
  have h₃ : 0 ≤ (u+v-2)^2 := OrderedRing.sq_nonneg
  grind

theorem overlap (E : Mean α R) (a b m r u v : α → R) (d : R)
    (ha : E.val a = 1) (hb : E.val b = 1) (hm : E.val m = 1)
    (h₁ : E.val (fun y => (a y-1)^2) ≤ d)
    (h₂ : E.val (fun y => (b y-1)^2) ≤ d)
    (hu : ∀ y, 0 ≤ u y) (hv : ∀ y, 0 ≤ v y)
    (ha' : ∀ y, a y = (u y)^2) (hb' : ∀ y, b y = (v y)^2)
    (hm' : ∀ y, 0 < m y) (hr : ∀ y, m y*r y = a y*b y) :
    1-4*d ≤ E.val r := by
  have h := E.mono (fun y => a y+b y-m y-2*((a y-1)^2+(b y-1)^2)) r
    (fun y => point _ _ _ _ _ _ (hu y) (hv y) (ha' y) (hb' y) (hm' y) (hr y))
  rw [E.sub, E.sub, E.add, E.scale, E.add] at h
  grind

/- For a fixed output y, k is the likelihood as a function of input x.
   Twice the conditional variance times the squared output density. -/
omit [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem pairIdentity (E : Mean α R) (k h : α → R) (m g z : R)
    (hm : E.val k = m) (hg : E.val (fun x => k x*h x) = m*g)
    (hz : E.val (fun x => k x*(h x)^2) = z) :
    E.val (fun x => E.val (fun y => k x*k y*(h x-h y)^2)) =
      2*m*(z-m*g^2) := by
  have inner (x : α) :
      E.val (fun y => k x*k y*(h x-h y)^2) =
      m*(k x*(h x)^2) - (2*(m*g))*(k x*h x) + z*k x := by
    have e : (fun y => k x*k y*(h x-h y)^2) =
        (fun y => (k x*(h x)^2)*k y -
          (2*k x*h x)*(k y*h y) + k x*(k y*(h y)^2)) := by
      funext y
      grind
    rw [e, E.add, E.sub, E.scale, E.scale, E.scale, hm, hg, hz]
    grind
  rw [funext inner, E.add, E.sub, E.scale, E.scale, E.scale, hm, hg, hz]
  grind

/- Given the integrated pair identity after Fubini. The pair weight w is a
   squared difference. "loss" here is the energy V(0)-V(t), not purity loss. -/
theorem tail (E : Mean α R) (w L : α → R) (v t : R)
    (hw : ∀ x, 0 ≤ w x) (hl : ∀ x, 187 ≤ 191*L x)
    (hv : E.val w = 2*v)
    (ht : E.val (fun x => L x*w x) = 2*(v-t)) :
    191*t ≤ 4*v := by
  have h := E.mono (fun x => 187*w x) (fun x => 191*(L x*w x)) (by
    intro x
    have hx := OrderedRing.mul_le_mul_of_nonneg_right (hl x) (hw x)
    grind)
  rw [E.scale, E.scale, ht, hv] at h
  grind

theorem budget (v t j loss : R) (h : v = t+j) (ht : 191*t ≤ 4*v)
    (hj : 3100*j ≤ 1) (hl : loss ≤ 2*v) :
    1501*loss ≤ 1 := by
  grind

theorem witness (E : Mean α R) (f h : α → R) (δ : R)
    (hf : ∀ x, (f x)^2 ≤ 1) (hd : 2*E.val (fun x => h x*f x) = δ) :
    δ^2 ≤ 4*E.val (fun x => (h x)^2) := by
  have h₀ := E.mono (fun _ => (0 : R))
    (fun x => 4*(h x)^2 - (4*δ)*(h x*f x) + δ^2) (by
      intro x
      have h₁ : 0 ≤ (2*h x-δ*f x)^2 := OrderedRing.sq_nonneg
      have h₂ : 0 ≤ δ^2 := OrderedRing.sq_nonneg
      have h₃ := OrderedRing.mul_le_mul_of_nonneg_left (hf x) h₂
      grind)
  rw [E.const, E.add, E.sub, E.scale, E.scale, E.const] at h₀
  have he : (4*δ)*E.val (fun x => h x*f x) = 2*δ^2 := by grind
  grind

theorem test (v t j variance : R) (h : v = t+j) (ht : 191*t ≤ 4*v)
    (hv : variance ≤ 2*v) (hj : 3100*j ≤ 1) :
    289850*variance ≤ 191 := by
  grind

#print axioms sqGap
#print axioms point
#print axioms overlap
#print axioms pairIdentity
#print axioms tail
#print axioms budget
#print axioms witness
#print axioms test
end HeatOverlap
