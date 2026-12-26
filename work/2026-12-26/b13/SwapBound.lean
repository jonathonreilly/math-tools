-- Finite paired transfer, integer weights. Arbitrary inclusion of a
-- nonnegative channel invariant under exchanging each end separately.
-- Integer entries also cover rational matrices via common denominators.
variable {X : Type}
abbrev PairFn (X : Type) := X × X → Int
abbrev Mat (X : Type) := X × X → X × X → Int

def tot : List X → (X → Int) → Int
  | [], _ => 0
  | x :: xs, f => f x + tot xs f

theorem totAdd (xs : List X) (f g : X → Int) :
    tot xs (fun i => f i + g i) = tot xs f + tot xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [tot, ih]; omega

theorem totSub (xs : List X) (f g : X → Int) :
    tot xs (fun i => f i - g i) = tot xs f - tot xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [tot, ih]; omega

theorem totNeg (xs : List X) (f : X → Int) :
    tot xs (fun i => - f i) = - tot xs f := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [tot, ih]; omega

theorem totZero (xs : List X) : tot xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [tot, ih, Int.add_zero]

theorem totPos (xs : List X) (f : X → Int) (hf : ∀ x, 0 ≤ f x) : 0 ≤ tot xs f := by
  induction xs with
  | nil => exact Int.le_refl 0
  | cons x xs ih => exact Int.add_nonneg (hf x) ih

theorem transpose (xs ys : List X) (f : PairFn X) :
    tot xs (fun x => tot ys (fun y => f (x,y))) =
    tot ys (fun y => tot xs (fun x => f (x,y))) := by
  induction xs with
  | nil => simp only [tot, totZero]
  | cons x xs ih => simp only [tot, totAdd, ih]

def both (xs : List X) (f : PairFn X) := tot xs (fun x => tot xs (fun y => f (x,y)))

theorem swapSum (xs : List X) (f : PairFn X) :
    both xs f = both xs (fun z => f z.swap) := transpose xs xs f

def act (xs : List X) (A : Mat X) (f : PairFn X) : PairFn X :=
  fun x => both xs (fun y => A x y * f y)

def OddPair (f : PairFn X) := ∀ x, f x.swap = -f x
def EquivPair (A : Mat X) := ∀ x y, A x.swap y = A x y.swap
def Common (C : Mat X) := ∀ x y, C x y.swap = C x y

theorem actOdd (xs : List X) (A : Mat X) (ha : EquivPair A)
    (f : PairFn X) (hf : OddPair f) : OddPair (act xs A f) := by
  intro x
  unfold act
  rw [swapSum xs (fun y => A x.swap y * f y)]
  unfold EquivPair at ha
  unfold OddPair at hf
  simp only [ha, Prod.swap_swap, hf, Int.mul_neg, both, totNeg]

theorem kill (xs : List X) (C : Mat X) (hc : Common C)
    (f : PairFn X) (hf : OddPair f) (x : X × X) : act xs C f x = 0 := by
  have e := swapSum xs (fun y => C x y * f y)
  unfold Common at hc
  unfold OddPair at hf
  simp only [hc, hf, Int.mul_neg, both, totNeg] at e
  simp only [act, both]
  omega

def residual (A C : Mat X) : Mat X := fun x y => A x y - C x y

theorem removeCommon (xs : List X) (A C : Mat X) (hc : Common C)
    (f : PairFn X) (hf : OddPair f) :
    act xs (residual A C) f = act xs A f := by
  funext x
  have h := kill xs C hc f hf x
  unfold act both at h
  simp only [act, residual, Int.sub_mul, both, totSub, h, Int.sub_zero]

def steps (xs : List X) (A : Mat X) : Nat → PairFn X → PairFn X
  | 0, f => f
  | n+1, f => act xs A (steps xs A n f)

theorem sameOdd (xs : List X) (A C : Mat X) (ha : EquivPair A) (hc : Common C)
    (f : PairFn X) (hf : OddPair f) (n : Nat) :
    OddPair (steps xs A n f) ∧ steps xs (residual A C) n f = steps xs A n f := by
  induction n with
  | zero => exact ⟨hf,rfl⟩
  | succ n ih =>
    refine ⟨actOdd xs A ha _ ih.1, ?_⟩
    simp only [steps, ih.2]
    exact removeCommon xs A C hc _ ih.1

theorem stepSub (xs : List X) (A : Mat X) (n : Nat) (f g : PairFn X) (x : X × X) :
    steps xs A n (fun y => f y - g y) x = steps xs A n f x - steps xs A n g x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp only [steps, act, both, ih, Int.mul_sub, totSub]

theorem stepPos (xs : List X) (A : Mat X) (ha : ∀ x y, 0 ≤ A x y)
    (n : Nat) (g : PairFn X) (hg : ∀ x, 0 ≤ g x) (x : X × X) :
    0 ≤ steps xs A n g x := by
  induction n generalizing x with
  | zero => exact hg x
  | succ n ih =>
    exact totPos xs _ (fun _ => totPos xs _ (fun _ => Int.mul_nonneg (ha _ _) (ih _)))

theorem swapBound (xs : List X) (A C : Mat X) (ha : EquivPair A) (hc : Common C)
    (hle : ∀ x y, C x y ≤ A x y) (n : Nat) (g : PairFn X)
    (hg : ∀ y, 0 ≤ g y) (x : X × X) :
    steps xs A n g x - steps xs A n (fun y => g y.swap) x ≤
       steps xs (residual A C) n g x := by
  let f : PairFn X := fun y => g y - g y.swap
  have hf : OddPair f := by
    intro y
    simp only [f, Prod.swap_swap]
    omega
  have e := congrFun (sameOdd xs A C ha hc f hf n).2 x
  dsimp only [f] at e
  rw [stepSub,stepSub] at e
  have h := stepPos xs (residual A C) (fun u v => Int.sub_nonneg.mpr (hle u v))
    n (fun y => g y.swap) (fun y => hg y.swap) x
  omega

def tensor (K : X → X → Int) : Mat X := fun x y => K x.1 y.1 * K x.2 y.2
theorem tensorSymm (K : X → X → Int) : EquivPair (tensor K) := by
  intro x y
  exact Int.mul_comm _ _

def cap (A : Mat X) : Mat X := fun x y => min (A x y) (A x y.swap)
theorem capCommon (A : Mat X) : Common (cap A) := by
  intro x y
  simp only [cap,Prod.swap_swap]
  omega

theorem capBound (xs : List X) (K : X → X → Int) (n : Nat)
    (g : PairFn X) (hg : ∀ y, 0 ≤ g y) (x : X × X) :
    steps xs (tensor K) n g x - steps xs (tensor K) n (fun y => g y.swap) x ≤
       steps xs (residual (tensor K) (cap (tensor K))) n g x := by
  apply swapBound xs _ _ (tensorSymm K) (capCommon _) _ n g hg x
  intro u v
  unfold cap
  omega

theorem budget : 1501 * 2 ≤ 2^12 ∧ 100 * (8+4+2+1) ≤ 1501-1 ∧
    12 * (8*1 + 4*2 + 2*4 + 1*8) = 384 := by decide +kernel

#print axioms swapBound
#print axioms tensorSymm
#print axioms capCommon
#print axioms capBound
#print axioms budget
