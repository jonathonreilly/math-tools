import Std

/- Finite algebra under the crossing-purity argument.
   X indexes the test side, Y the opposite side with a purification index.
   After clearing denominators take w(y,x) v(y,x) = K. No normalization,
   nonvanishing amplitude or dimension bound is required. -/
namespace Forest
variable {X Y : Type}
def tot : List X → (X → Int) → Int
  | [], _ => 0
  | i::l, f => f i + tot l f

theorem linear (l : List X) (f g : X → Int) (a b : Int) :
    tot l (fun i => a * f i + b * g i) = a * tot l f + b * tot l g := by
  induction l with
  | nil => simp [tot]
  | cons i l ih => simp only [tot, ih, Int.mul_add]; omega

theorem out (l : List X) (f : X → Int) (a : Int) :
    tot l (fun i => a * f i) = a * tot l f := by
  induction l with
  | nil => simp [tot]
  | cons i l ih => simp only [tot, ih, Int.mul_add]

theorem swap (l : List X) (m : List Y) (f : X → Y → Int) :
    tot l (fun i => tot m (f i)) = tot m (fun j => tot l (fun i => f i j)) := by
  induction l with
  | nil =>
    change 0 = tot m (fun _ => 0)
    induction m with
    | nil => rfl
    | cons j m ih => rw [tot, ← ih, Int.add_zero]
  | cons i l ih =>
    simp only [tot, ih]
    simpa using (linear m (f i) (fun j => tot l (fun x => f x j)) 1 1).symm

theorem mono (l : List X) (f g : X → Int) (h : ∀ i, f i ≤ g i) :
    tot l f ≤ tot l g := by
  induction l with
  | nil => exact Int.le_refl _
  | cons i l ih => exact Int.add_le_add (h i) ih

theorem square (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hy : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hy hy
    have e : (-x)*(-x) = x*x := by grind
    rw [e] at h
    exact h

-- The off-diagonal terms are paired before summing.
theorem pair (a b c d w v W V K : Int)
    (pos : 0 < w * V) (h : w * v = K) (H : W * V = K) :
    (2 * (K * (a*b))) * (c*d) ≤
    (w * (a*a)) * (V * (d*d)) + (v * (b*b)) * (W * (c*c)) := by
  apply Int.le_of_mul_le_mul_left _ pos
  have hprod : w * V * (v * W) = K*K := by
    calc
      _ = (w*v)*(W*V) := by grind
      _ = _ := by rw [h, H]
  have hs := square (w*V*a*d - K*b*c)
  have heq :
      w*V*((w*(a*a))*(V*(d*d))+(v*(b*b))*(W*(c*c))) =
      (w*V*a*d)*(w*V*a*d)+(w*V*(v*W))*(b*c)*(b*c) := by grind
  rw [heq, hprod]
  grind

theorem row (l : List X) (p f w v : X → Int) (K : Int)
    (hp : ∀ i, 0 < w i) (hv : ∀ i, 0 < v i) (h : ∀ i, w i*v i = K) :
    K * (tot l (fun i => p i*f i) * tot l (fun i => p i*f i)) ≤
    tot l (fun i => w i*(p i*p i)) * tot l (fun i => v i*(f i*f i)) := by
  let z := fun i => p i*f i
  let u := fun i => w i*(p i*p i)
  let t := fun i => v i*(f i*f i)
  have one (i : X) :
      (2*(K*z i)) * tot l z ≤ u i * tot l t + t i * tot l u := by
    rw [← out, ← linear]
    exact mono l _ _ (fun j => pair (p i) (f i) (p j) (f j) (w i) (v i) (w j) (v j)
      K (Int.mul_pos (hp i) (hv j)) (h i) (h j))
  have two (i : X) :
      (2*K*tot l z)*z i ≤ tot l t*u i+tot l u*t i := by
    have hi := one i
    grind
  have three := mono l _ _ two
  rw [out, linear] at three
  change K*(tot l z*tot l z) ≤ tot l u * tot l t
  grind

-- M is the bound on the reciprocal weight integrated against the weighted
-- marginal. The gauge/forest computation supplying it is a hand argument.
theorem forestBound (l : List X) (m : List Y) (p w v : Y → X → Int)
    (f : X → Int) (K M : Int)
    (hw : ∀ y i, 0 < w y i) (hv : ∀ y i, 0 < v y i)
    (h : ∀ y i, w y i*v y i = K)
    (hm : ∀ i, tot m (fun y => tot l (fun j => w y j*(p y j*p y j))*v y i) ≤ M) :
    K * tot m (fun y => tot l (fun i => p y i*f i) * tot l (fun i => p y i*f i))
    ≤ M * tot l (fun i => f i*f i) := by
  let mass := fun y => tot l (fun j => w y j*(p y j*p y j))
  let F := fun y i => (f i*f i)*(mass y*v y i)
  have one (y : Y) : K * (tot l (fun i => p y i*f i) * tot l (fun i => p y i*f i)) ≤
      tot l (F y) := by
    apply Int.le_trans (row l (p y) f (w y) (v y) K (hw y) (hv y) (h y))
    rw [← out]
    apply mono
    intro i
    change mass y*(v y i*(f i*f i)) ≤ (f i*f i)*(mass y*v y i)
    grind
  have two (i : X) : tot m (fun y => F y i) ≤ M * (f i*f i) := by
    unfold F
    rw [out, Int.mul_comm M]
    exact Int.mul_le_mul_of_nonneg_left (hm i) (square _)
  rw [← out, ← out]
  apply Int.le_trans (mono m _ _ one)
  rw [swap m l F]
  exact mono l _ _ two

#print axioms forestBound

-- Joint weights for signs (++,+-,-+,--). No independence is used.
theorem twoHits (a b c d : Int) :
    4*d = (a+b+c+d) - (a+b-c-d) - (a-b+c-d) + (a-b-c+d) := by omega

theorem swapGram (a b c d f g h k : Int) :
    a*(f+g+h+k)^2 + b*(f+g-h-k)^2 + c*(f-g+h-k)^2 + d*(f-g-h+k)^2 =
    (a+b+c+d)*(f^2+g^2+h^2+k^2) +
    2*(a+b-c-d)*(f*g+h*k) + 2*(a-b+c-d)*(f*h+g*k) +
    2*(a-b-c+d)*(f*k+g*h) := by grind

-- Signed local exchange in paper 10. A,B,C,D are the four corner costs.
theorem exchange (A B C D x y : Int) :
    x*(B-A)+y*(D-B)-(y*(C-A)+x*(D-C)) = (y-x)*(D+A-B-C) := by grind

-- Paper 18, condition on a first hit. Write z=p/q for the other odds.
-- The two remaining coefficients after cancellation are a-c and b-d.
theorem secondTest (p q a b c d : Int) :
    q*(q*(a-c)+p*(b-d))^2+p*(q*(a-c)-q*(b-d))^2 =
    q*(p+q)*(q*(a-c)^2+p*(b-d)^2) := by grind

#print axioms twoHits
#print axioms swapGram
#print axioms exchange
#print axioms secondTest
end Forest
