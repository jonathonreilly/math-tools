import Init

/- Ordered perturbation in an arbitrary group. Each pair gives a
   prescribed displacement and an original factor. -/
namespace PrefixMove
structure Ops (G : Type) where
  mul : G → G → G
  inv : G → G
  one : G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  left : ∀ a, mul one a = a
  right : ∀ a, mul a one = a
  cancel : ∀ a, mul a (inv a) = one

variable {G : Type} (o : Ops G)

def step (a b x : G) :=
  o.mul (o.inv a) (o.mul b (o.mul a x))

theorem oneStep (a c b x : G) :
    o.mul (o.mul c a) (step o a b x) = o.mul (o.mul c b) (o.mul a x) := by
  unfold step
  rw [o.assoc c a, ← o.assoc a (o.inv a), o.cancel, o.left, o.assoc c b]

def moved (a v : G) : List (G × G) → G
  | [] => v
  | (b,x)::xs => moved (o.mul a x) (o.mul v (step o a b x)) xs

def accum (a : G) (p : G × G → G) : List (G × G) → G
  | [] => a
  | y::ys => accum (o.mul a (p y)) p ys

theorem prefixes (xs : List (G × G)) (a c : G) :
    moved o a (o.mul c a) xs =
    o.mul (accum o c Prod.fst xs) (accum o a Prod.snd xs) := by
  induction xs generalizing a c with
  | nil => rfl
  | cons y ys ih =>
    obtain ⟨b,x⟩ := y
    simp only [moved, accum, oneStep]
    exact ih _ _

theorem wholeWord (xs : List (G × G)) :
    moved o o.one o.one xs =
      o.mul (accum o o.one Prod.fst xs) (accum o o.one Prod.snd xs) := by
  have h := prefixes o xs o.one o.one
  rw [o.left] at h
  exact h

theorem costCompare (n : Int) (h : 2 ≤ n) :
    2 * (n - 1) < 3 * n := by omega

theorem cycleBudget (l k d u v : Int) (hl : 0 ≤ l) (h : v ≤ u) :
    2*(4*l*k*d+2*l*u)+(4*l*(2*k)*d+2*l*v) ≤ 16*l*k*d+6*l*u := by
  have b := Int.mul_le_mul_of_nonneg_left h hl
  grind

#print axioms oneStep
#print axioms prefixes
#print axioms wholeWord
#print axioms costCompare
#print axioms cycleBudget
end PrefixMove
