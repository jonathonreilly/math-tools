import Std

/- Finite rational part of the periodic separator test.
   No transfer operator or continuum assumption is built into this file. -/
namespace PeriodicCuts

def total {α : Type} (l : List α) (f : α → Rat) : Rat :=
  l.foldr (fun x s => f x + s) 0

variable {α : Type}

theorem total_cons (a : α) (l : List α) (f : α → Rat) :
    total (a :: l) f = f a + total l f := rfl

theorem total_nil (f : α → Rat) : total [] f = 0 := rfl

theorem zero (l : List α) : total l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons x l ih => rw [total_cons, ih]; decide +kernel

theorem nonneg (l : List α) (w : α → Rat) (hw : ∀ i, 0 ≤ w i) : 0 ≤ total l w := by
  induction l with
  | nil => rw [total_nil]; decide +kernel
  | cons x l ih => exact Rat.add_nonneg (hw x) ih

theorem lin (l : List α) (f g : α → Rat) (a b : Rat) :
    total l (fun x => a * f x + b * g x) = a * total l f + b * total l g := by
  induction l with
  | nil => simp only [total_nil]; grind only
  | cons x l ih => simp only [total_cons]; rw [ih]; grind only

theorem scale (l : List α) (f : α → Rat) (a : Rat) :
    total l (fun x => a * f x) = a * total l f := by
  induction l with
  | nil => simp only [total_nil]; grind only
  | cons x l ih => simp only [total_cons]; rw [ih]; grind only

theorem mono (l : List α) (f g : α → Rat) (h : ∀ i, f i ≤ g i) :
    total l f ≤ total l g := by
  induction l with
  | nil => simp only [total_nil]; decide +kernel
  | cons x l ih =>
    simp only [total_cons]
    have := h x
    grind

theorem twice (a b c : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : 0 ≤ c) (bound : a*b ≤ c*c) : 2*(a*b) ≤ c*a+c*b := by
  have hs : 0 ≤ (a-b)*(a-b) := by
    rcases Rat.nonneg_total (a-b) with pos | neg
    · exact Rat.mul_nonneg pos pos
    · rw [show (a-b)*(a-b) = (-(a-b))*(-(a-b)) by grind only]
      exact Rat.mul_nonneg neg neg
  have h₁ := Rat.mul_nonneg (Rat.mul_nonneg ha hb) hs
  have h₂ := Rat.mul_nonneg ((Rat.le_iff_sub_nonneg _ _).mp bound)
    (Rat.mul_nonneg (Rat.add_nonneg ha hb) (Rat.add_nonneg ha hb))
  have hd : 0 ≤ (c*a+c*b-2*(a*b))*(c*a+c*b+2*(a*b)) := by
    rw [show (c*a+c*b-2*(a*b))*(c*a+c*b+2*(a*b)) =
        a*b*((a-b)*(a-b))+(c*c-a*b)*((a+b)*(a+b)) by grind only]
    exact Rat.add_nonneg h₁ h₂
  have hu := Rat.add_nonneg (Rat.mul_nonneg hc ha) (Rat.mul_nonneg hc hb)
  by_cases h : 2*(a*b) ≤ c*a+c*b
  · exact h
  · have hp : 0 < c*a+c*b+2*(a*b) := by grind
    have he := Rat.le_of_mul_le_mul_right
      (show 0*(c*a+c*b+2*(a*b)) ≤ (c*a+c*b-2*(a*b))*(c*a+c*b+2*(a*b)) by
        rw [show (0:Rat)*(c*a+c*b+2*(a*b)) = 0 by grind only]; exact hd) hp
    exact (Rat.le_iff_sub_nonneg _ _).mpr he

-- A pair of states is one index. b i j majorizes the geometric
-- mean of the two crossed entries of the rank-one contribution.
theorem mass (l : List α) (w : α → Rat) (b : α → α → Rat) (C : Rat)
    (hw : ∀ i, 0 ≤ w i) (hb : ∀ i j, 0 ≤ b i j)
    (cross : ∀ i j, w i * w j ≤ b i j * b i j)
    (rows : ∀ i, total l (b i) ≤ C)
    (cols : ∀ j, total l (fun i => b i j) ≤ C) :
    total l w ≤ C ∨ total l w = 0 := by
  have upper (i : α) :
      2*w i * total l w ≤ C*w i + total l (fun j => w j * b i j) := by
    rw [← scale]
    have v := mono l (fun j => 2*w i * w j)
      (fun j => w i*b i j + 1*(w j*b i j)) (fun j => by
        have hx := twice (w i) (w j) (b i j) (hw i) (hw j) (hb i j) (cross i j)
        rw [show 2*w i*w j = 2*(w i*w j) by grind only,
            show w i*b i j + 1*(w j*b i j) = b i j*w i + b i j*w j by grind only]
        exact hx)
    rw [lin l (b i) (fun j => w j * b i j) (w i) 1] at v
    have h := Rat.mul_le_mul_of_nonneg_left (rows i) (hw i)
    rw [show C*w i = w i*C by grind only]
    grind
  have sw (r : List α) :
      total l (fun i => total r (fun j => w j*b i j)) ≤ C*total r w := by
    induction r with
    | nil => simp only [total_nil, zero]; grind
    | cons j r ih =>
      simp only [total_cons]
      have h := Rat.mul_le_mul_of_nonneg_left (cols j) (hw j)
      have e := lin l (fun i => b i j)
        (fun i => total r (fun k => w k*b i k)) (w j) 1
      simp only [Rat.one_mul] at e
      rw [e, Rat.mul_add, show C*w j = w j*C by grind only]
      grind
  have e := mono l _ _ upper
  have e₁ : total l (fun i => 2*w i * total l w) = (2*total l w)*total l w := by
    rw [← scale l w (2*total l w)]
    congr 1
    funext i
    grind only
  have e₂ := lin l w (fun i => total l (fun j => w j*b i j)) C 1
  simp only [Rat.one_mul] at e₂
  rw [e₁,e₂] at e
  have h := sw l
  by_cases hz : total l w = 0
  · exact Or.inr hz
  · have nn := nonneg l w hw
    have pos : 0 < total l w := by grind
    exact Or.inl (Rat.le_of_mul_le_mul_right
      (show total l w * total l w ≤ C*total l w by
        rw [show 2*total l w*total l w = 2*(total l w*total l w) by grind only] at e
        grind) pos)

theorem crossed (a b c d x y : Rat) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (rank : a*b = c*d) (cx : c ≤ x*x) (dy : d ≤ y*y) :
    a*b ≤ (x*y)*(x*y) := by
  have hx : 0 ≤ x*x := Rat.le_trans hc cx
  rw [rank, show (x*y)*(x*y) = x*x*(y*y) by grind only]
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right cx hd)
    (Rat.mul_le_mul_of_nonneg_left dy hx)

theorem telescoping (a b c d e : Rat) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by grind only

theorem threshold : (15:Rat)*2*(1/3001)/(1-1/3001) = 1/100 := by decide +kernel

theorem exampleNumbers :
    (15:Rat)*256*(3/5)^32 < 1/100 ∧
    (9:Rat)/10 * (1+(3/5)^31) < 91/100 ∧
    (32:Rat)*(91/100)^128 < 1/1000 := by decide +kernel

#print axioms mass
#print axioms crossed
#print axioms telescoping
#print axioms threshold
#print axioms exampleNumbers
-- A certified upper bound for the affinity of a tensor of sign laws
-- with any product between the two strings. Index sets are represented
-- by binary trees. The envelope can differ at each coordinate.
inductive Envelope where
  | scalar
  | step (a b : Rat) (rest : Envelope)

def Vec : Envelope → Type
  | .scalar => Rat
  | .step _ _ k => Vec k × Vec k

def prodR (x y : Rat) : Rat := x*y

def energy : (k : Envelope) → Vec k → Rat
  | .scalar, x => prodR x x
  | .step _ _ k, x => energy k x.1 + energy k x.2

def form : (k : Envelope) → Vec k → Vec k → Rat
  | .scalar, x, y => prodR x y
  | .step a b k, x, y =>
    a*(form k x.1 y.1 + form k x.2 y.2) +
    b*(form k x.1 y.2 + form k x.2 y.1)

def weight : Envelope → Rat
  | .scalar => 1
  | .step a b k => (a+b)*weight k

def admissible : Envelope → Prop
  | .scalar => True
  | .step a b k => 0 ≤ a ∧ 0 ≤ b ∧ admissible k

theorem aff (k : Envelope) (hk : admissible k) (x y : Vec k) :
    2*form k x y ≤ weight k * (energy k x + energy k y) := by
  induction k with
  | scalar =>
    have sq (u v : Rat) : 0 ≤ (u-v)*(u-v) := by
      rcases Rat.nonneg_total (u-v) with h|h
      · exact Rat.mul_nonneg h h
      · rw [show (u-v)*(u-v) = (-(u-v))*(-(u-v)) by grind only]
        exact Rat.mul_nonneg h h
    change Rat at x y
    change 2*(x*y) ≤ 1*(x*x+y*y)
    rw [Rat.le_iff_sub_nonneg]
    exact (show (0:Rat) ≤ 1*(x*x+y*y)-2*(x*y) from by
      rw [show (1:Rat)*(x*x+y*y)-2*(x*y)=(x-y)*(x-y) by grind only]
      exact sq x y)
  | step a b k ih =>
    obtain ⟨ha,hb,h⟩ := hk
    have pp := Rat.mul_le_mul_of_nonneg_left (ih h x.1 y.1) ha
    have mm := Rat.mul_le_mul_of_nonneg_left (ih h x.2 y.2) ha
    have pm := Rat.mul_le_mul_of_nonneg_left (ih h x.1 y.2) hb
    have mp := Rat.mul_le_mul_of_nonneg_left (ih h x.2 y.1) hb
    simp only [form, weight, energy]
    simp only [Rat.mul_add, Rat.add_mul] at *
    grind

-- q is either 1 + 1/1000 or 1 - 1/1000, u = 1 +/- correlation.
theorem tangentGap (u q : Rat) :
    (u+q*q)^2 - 4*q*q*u = (u-q*q)^2 := by grind only

theorem rowIdentity (c : Rat) :
    (1+c+(1001/1000:Rat)^2)/(4*(1001/1000)) +
    (1-c+(999/1000:Rat)^2)/(4*(999/1000)) =
    1 - (1000*c-1)/1999998 := by
  simp only [Rat.div_def]
  grind

theorem signRow (c : Rat) (h : 1/500 ≤ c) :
    1 - (1000*c-1)/1999998 ≤ 1-1/1999998 := by
  have hs : 1 ≤ 1000*c-1 := by grind
  have hu := Rat.mul_le_mul_of_nonneg_right hs
    (show (0:Rat) ≤ (1999998:Rat)⁻¹ by decide +kernel)
  have hv : (1:Rat)/1999998 ≤ 1*(1999998:Rat)⁻¹ := by decide +kernel
  rw [Rat.div_def (1000*c-1)]
  grind

theorem signConstants :
    (95:Rat)/100 * (7/10) ≥ 1/2 ∧
    (1:Rat)/4 * ((1+2/100)-1)/((1+2/100)+1) > 1/500 ∧
    ((1:Rat)-1/1999998)^2 < 1-1/1000000 := by decide +kernel

#print axioms aff
#print axioms tangentGap
#print axioms rowIdentity
#print axioms signRow
#print axioms signConstants

end PeriodicCuts
