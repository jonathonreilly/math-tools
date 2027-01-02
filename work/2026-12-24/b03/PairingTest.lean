import Init

/- Local arithmetic of three pairing outcomes. No external project imports. -/
namespace PairingTest
open Std Lean.Grind

def eps (i j : Bool) : Int :=
  if i = j then 0 else if i then -1 else 1

/-- Twice the three unit tensors, evaluated on each of the 16 basis states. -/
theorem tensors (i j k l : Bool) :
    eps i j * eps k l + eps i k * eps l j + eps i l * eps j k = 0 := by
  cases i <;> cases j <;> cases k <;> cases l <;> decide

section Algebra
variable {R : Type} [CommRing R]

/-- Three real pairing effects scaled by 2/3 resolve the identity.
    The second components use t = sqrt 3. -/
theorem frame (x y t : R) (ht : t*t = 3) :
    (2*x)^2 + (-x+t*y)^2 + (-x-t*y)^2 = 6*(x^2+y^2) := by
  grind

/-- q is the sum of unnormalized diagonal measurements. For real
    compressions the two equations encode the trace and determinant.
    Hence e*l/s = q*(1/2 - (a^2+b^2+c^2)/q^2) when q > 0. -/
theorem collision (a b c e l q s : R) (hq : q = a+b+c) (hs : 3*s = 2*q)
    (h : 3*(e*l) = 2*(a*b+b*c+c*a) - (a^2+b^2+c^2)) :
    2*q*(e*l) = s*(q^2-2*(a^2+b^2+c^2)) := by
  grind
end Algebra

section Bounds
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

/-- A tangent line to e - e^2/s at e = s*E. Zero trace
    can be included separately as a zero contribution. -/
theorem tangent (s e d E : R) (hs : 0 < s) (hd : d*s = e*(s-e)) :
    d ≤ (1-2*E)*e + E^2*s := by
  have sq : 0 ≤ (e-E*s)^2 := OrderedRing.sq_nonneg
  apply Classical.byContradiction
  intro h
  have hlt : (1-2*E)*e + E^2*s < d := by grind
  have hm := OrderedRing.mul_lt_mul_of_pos_right hlt hs
  grind

/-- Each triple contains d = determinant/trace, the smaller eigenvalue,
    and the trace. E is an arbitrary common tangent parameter. -/
theorem sumTangent (xs : List (R × R × R)) (E : R)
    (h : ∀ p ∈ xs, p.1 ≤ (1-2*E)*p.2.1 + E^2*p.2.2) :
    (xs.map fun p => p.1).sum ≤ (1-2*E)*(xs.map fun p => p.2.1).sum +
    E^2*(xs.map fun p => p.2.2).sum := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hi := ih (fun p hp => h p (by simp [hp]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem sumCost (xs : List (R × R × R)) (E : R)
    (h : ∀ p ∈ xs, 0 < p.2.2 ∧ p.1*p.2.2 = p.2.1*(p.2.2-p.2.1))
    (ht : (xs.map fun p => p.2.2).sum ≤ 1)
    (he : (xs.map fun p => p.2.1).sum = E) :
    (xs.map fun p => p.1).sum ≤ E*(1-E) := by
  have H := sumTangent xs E (fun p hp =>
    tangent _ _ _ _ (h p hp).1 (h p hp).2)
  rw [he] at H
  have Ht := OrderedRing.mul_le_mul_of_nonneg_left ht
    (show 0 ≤ E^2 from OrderedRing.sq_nonneg)
  grind

/-- h is the conditional collision probability, S the accepted mass,
    d the total determinant cost. The first rectangle has weight eight. -/
theorem veto (h S d E loss : R)
    (hd : 4*d = 3*S*(1-2*h)) (ha : d ≤ E*(1-E))
    (hl : 2*E*(1-E) ≤ loss) (hit : 1 < 1200*S*(1-2*h)) :
    1 < 100*(8*loss) := by
  grind
end Bounds

#print axioms tensors
#print axioms frame
#print axioms collision
#print axioms tangent
#print axioms sumTangent
#print axioms sumCost
#print axioms veto
end PairingTest
