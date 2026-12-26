import Init

/- Finite algebra for the hidden pairing test. No quadrature or continuum
   statement is assumed by the kernel, or inferred from the binary test. -/
namespace Response
variable {R X : Type} [Lean.Grind.CommRing R]

-- p,q are branch masses. u,v are their unnormalized score integrals.
theorem score (p q u v : R) :
    (u-v)*(p+q) - (p-q)*(u+v) = 2*(q*u-p*v) := by grind only

theorem common (p q u v h : R) :
    q*(u+p*h)-p*(v+q*h) = q*u-p*v := by grind only

theorem transform (p q : R) :
    (p+q)^2 + (p-q)^2 = 2*(p^2+q^2) := by grind only

def total (f : X → R) : List X → R
  | [] => 0
  | x::xs => f x + total f xs

-- d denotes the squared transformed bias.
theorem fold (p q d : X → R) (hd : ∀ x, (p x^2+q x^2)*d x = (p x-q x)^2)
    (xs : List X) :
    total (fun x => p x^2*d x) xs + total (fun x => q x^2*d x) xs =
    total (fun x => p x^2) xs + total (fun x => q x^2) xs -
      2*total (fun x => p x*q x) xs := by
  induction xs with
  | nil => simp only [total]; grind only
  | cons x xs ih =>
    have hx := hd x
    simp only [total]
    grind only

theorem binaryMass (q : R) :
    (1+q)^4 + (1-q)^4 = 2*(1+6*q^2+q^4) := by grind only

theorem spectral (q : R) :
    (1+q^2)^2 - (1+q^4) = 2*q^2 := by grind only

-- 3002 times the squared length is strictly below one at q = 1/64.
theorem lengthPrice :
    3002 * (64 : Nat)^2 * (64^4 + 6*64^2 + 1) < (64^2+1)^4 := by decide +kernel

theorem cutoffPrice : 2 * 1501 = (3002 : Nat) ∧
    100 * (8+4+2+1) ≤ (1501 : Nat)-1 := by decide +kernel

#print axioms score
#print axioms common
#print axioms transform
#print axioms fold
#print axioms binaryMass
#print axioms spectral
#print axioms lengthPrice
#print axioms cutoffPrice
end Response
