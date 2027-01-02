import Std

/- Finite algebra of the test in projected-seam.md.
   No Gaussian approximation or Wilson-law hypothesis is formalized here. -/
namespace ProjectedSeam

-- One coordinate. a,b,c,d are sums of the five staple coordinates per edge.
def quad (x y z w a b c d : Rat) : Rat :=
  (x+y+z+w)^2 + 5*(x^2+y^2+z^2+w^2) - 2*(a*x+b*y+c*z+d*w)

def score (x y z w a b c d : Rat) : Rat := 9*(x+y+z+w) - (a+b+c+d)

theorem translation (x y z w a b c d t : Rat) :
    score (x+t) (y+t) (z+t) (w+t) a b c d = score x y z w a b c d + 36*t ∧
    36*(quad (x+t) (y+t) (z+t) (w+t) a b c d - quad x y z w a b c d) =
    (score x y z w a b c d + 36*t)^2 - (score x y z w a b c d)^2 := by
  unfold quad score
  constructor <;> grind only

-- Multiply the score by the true orientation of the test. The two CDF
-- forecasts are u and v, the actual conditional probability is p.
theorem forecast (u v p e : Rat)
    (hu : u - e/4 ≤ p) (hv : p ≤ u + e/4)
    (gap : v + e ≤ u ∨ u + e ≤ v) (he : 0 < e) :
    e/4 ≤ if v ≤ u then p - (u+v)/2 else (u+v)/2 - p := by
  split <;> grind

structure Trial where
  active : Bool
  bad : Bool
  mean : Rat

def bit (x : Bool) : Rat := if x then 1 else 0

def valid (e : Rat) (t : Trial) : Prop :=
  (-1 ≤ t.mean) ∧ (t.active = false → t.mean = 0) ∧
  (t.active = true → t.bad = false → e/4 ≤ t.mean)

def total {α : Type} (l : List α) (f : α → Rat) : Rat :=
  l.foldr (fun t r => f t + r) 0

def hits (t : Trial) := bit t.active
def losses (t : Trial) := bit t.bad

theorem point (e : Rat) (h : e ≤ 1) (t : Trial) (ok : valid e t) :
    e*hits t ≤ 4*t.mean + 8*losses t := by
  unfold valid at ok
  unfold hits losses bit
  cases ha : t.active <;> cases hb : t.bad <;> simp only [Bool.false_eq_true,
    ite_true, ite_false, Rat.mul_zero, Rat.mul_one] <;> grind

theorem addTrials (e : Rat) (h : e ≤ 1) (l : List Trial)
    (ok : ∀ t ∈ l, valid e t) :
    e * total l hits ≤ 4 * total l Trial.mean + 8 * total l losses := by
  induction l with
  | nil => simp [total]; decide +kernel
  | cons t l ih =>
    have a := point e h t (ok t (by simp))
    have b := ih (fun s hs => ok s (List.mem_cons_of_mem _ hs))
    change e * (hits t + total l hits) ≤ 4 * (t.mean + total l Trial.mean) +
      8 * (losses t + total l losses)
    grind

theorem testMargin (e m : Rat) (he : 0 ≤ e) (h : e ≤ 1) (hm : 0 ≤ m)
    (l : List Trial) (ok : ∀ t ∈ l, valid e t)
    (active : m ≤ 2 * total l hits)
    (rare : 64 * total l losses ≤ e*m) :
    e*m ≤ 16 * total l Trial.mean := by
  have a := addTrials e h l ok
  have b := Rat.mul_le_mul_of_nonneg_left active he
  have c := Rat.mul_nonneg he hm
  grind

-- Two copies with the same return weights. Each i denotes an ordered
-- boundary pair. A and B are the two possible pairings at the seam.
variable {α : Type}

def pairSum (l : List α) (g : α → α → Rat) : Rat :=
  total l (fun i => total l (g i))

theorem mono (l : List α) (f g : α → Rat)
    (h : ∀ x, f x ≤ g x) : total l f ≤ total l g := by
  induction l with
  | nil => simp [total]
  | cons x l ih =>
    change f x + total l f ≤ g x + total l g
    have := h x
    grind

theorem pull (l : List α) (f : α → Rat) (r : Rat) :
    total l (fun i => r * f i) = r * total l f := by
  induction l with
  | nil => simp [total]
  | cons i l ih =>
    change r * f i + total l (fun j => r * f j) = r * (f i + total l f)
    rw [ih, Rat.mul_add]

theorem productToOverlap (l : List α) (r : α → Rat) (a b : α → α → Rat)
    (ha : ∀ i j, r i * r j ≤ a i j) (hb : ∀ i j, r i * r j ≤ b i j) :
    total l r * total l r ≤ pairSum l (fun i j => (if a i j ≤ b i j then a i j else b i j)) := by
  rw [← pull]
  apply mono
  intro i
  rw [Rat.mul_comm, ← pull]
  apply mono
  intro j
  dsimp only
  split
  · exact ha i j
  · exact hb i j

theorem overlapToErrors (l : List α) (a b : α → α → Rat) (test : α → α → Bool) :
    pairSum l (fun i j => (if a i j ≤ b i j then a i j else b i j)) ≤
    pairSum l (fun i j => if test i j then b i j else a i j) := by
  apply mono
  intro i
  apply mono
  intro j
  dsimp only
  split <;> split <;> grind

#print axioms translation
#print axioms forecast
#print axioms point
#print axioms addTrials
#print axioms testMargin
#print axioms productToOverlap
#print axioms overlapToErrors

end ProjectedSeam
