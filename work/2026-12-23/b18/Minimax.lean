import Std

namespace Minimax

/- Uniform parity bit followed by a binary symmetric observation. -/
theorem denominator (p rho : Rat) :
    (1+rho*(2*p-1))*(1-rho*(2*p-1)) = 1-rho*rho*((2*p-1)*(2*p-1)) := by
  grind

theorem sq (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hs := Rat.mul_nonneg h' h'
    grind

theorem comparison (p r : Rat) (h : 0 ≤ r) (h' : r ≤ 1) :
    4*p*(1-p)*r ≤ r*(1-r*((2*p-1)*(2*p-1))) := by
  have hn : 0 ≤ 1-r := by grind
  have u := Rat.mul_nonneg h (Rat.mul_nonneg hn (sq (2*p-1)))
  grind

/- Gram identities for an equivariant posterior. A row records an
   observation, the joint probability masses for the two signs and the
   posterior mean. -/
structure Row where
  plus : Rat
  minus : Rat
  post : Rat

def Moment (t : List Row) : Rat :=
  (t.map (fun a => (a.plus+a.minus)*(a.post*a.post))).sum
def Against (t : List Row) : Rat :=
  (t.map (fun a => (a.plus-a.minus)*a.post)).sum

theorem posterior (t : List Row)
    (h : ∀ a ∈ t, (a.plus+a.minus)*a.post = a.plus-a.minus) :
    Against t = Moment t := by
  induction t with
  | nil => rfl
  | cons a t ih =>
    have h0 := h a (by simp)
    have h1 := ih (fun x hx => h x (by simp [hx]))
    unfold Against Moment at *
    simp only [List.map_cons, List.sum_cons]
    rw [h1, ← h0]
    grind

/- If the conditional risk of a bounded predictor changes only through
   perturbing the joint masses, each row gives this variation bound. -/
theorem boundedCost (prediction sign : Rat)
    (hl : -1 ≤ prediction) (hu : prediction ≤ 1)
    (hs : sign = 1 ∨ sign = -1) :
    (prediction-sign)*(prediction-sign) ≤ 4 := by
  have ha : 0 ≤ 2 - (prediction-sign) := by grind
  have hb : 0 ≤ 2 + (prediction-sign) := by grind
  have hx := Rat.mul_nonneg ha hb
  grind

/- All large-spin inputs on a six-valent vertex obey the polygon bound. -/
theorem six (N m a b c d e f : Nat)
    (hm : 2*m ≤ N) (ha : a < N+2*m)
    (hb : N ≤ b) (hc : N ≤ c) (hd : N ≤ d) (he : N ≤ e) (hf : N ≤ f) :
    2*a+3*N < a+b+c+d+e+f := by omega

/- The two largest legs are decremented. A third cannot saturate the
   old half-total in a nonempty tuple. -/
theorem pairLegs (a b c d e f n : Nat)
    (ha : a ≤ n+1) (ha' : b ≤ a) (hb : c ≤ b)
    (hc : d ≤ c) (hd : e ≤ d) (he : f ≤ e)
    (total : a+b+c+d+e+f = 2*(n+1)) :
    0 < b ∧ a-1 ≤ n ∧ b-1 ≤ n ∧ c ≤ n ∧ d ≤ n ∧ e ≤ n ∧ f ≤ n ∧
    (a-1)+(b-1)+c+d+e+f = 2*n := by omega

theorem ratio (n j : Nat) :
    2*(n+j)+3 = ((n+j)+n+3)+j ∧
    2*(n+j)+3 ≤ 2*((n+j)+n+3) := by omega

/- Product estimator on disjoint planes. Entries of the second moment
   matrix are 1 off diagonal, t on diagonal. -/
theorem planes (d t : Rat) :
    d*t + d*(d-1) = d*d + d*(t-1) := by grind

/- Row estimate after extracting one obligatory bond per column. -/
theorem flip (a b : Bool) : (!a != !b) = (a != b) := by
  cases a <;> cases b <;> decide

theorem nonminimal (d r : Rat) (hd : 1 ≤ d) (hr : 0 ≤ r) (hs : d*r ≤ 1/2) :
    (1+d)*r*r ≤ 1 := by
  have h0 := Rat.mul_le_mul_of_nonneg_right hd hr
  have h1 : r ≤ 1/2 := by grind
  have h2 : (1+d)*r ≤ 1 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 hr
  grind

theorem treeExponent (d r : Rat) :
    d*r+d*d*(2*r*r+d*r*r*r*r+d*d*r*r*r*r)
      = d*r+2*(d*r)^2+d^3*r^4+(d*r)^4 := by grind

end Minimax
#print axioms Minimax.denominator
#print axioms Minimax.comparison
#print axioms Minimax.posterior
#print axioms Minimax.boundedCost
#print axioms Minimax.six
#print axioms Minimax.pairLegs
#print axioms Minimax.ratio
#print axioms Minimax.planes
#print axioms Minimax.flip
#print axioms Minimax.nonminimal
#print axioms Minimax.treeExponent
