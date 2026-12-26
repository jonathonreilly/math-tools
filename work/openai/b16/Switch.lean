import Std

/- Finite algebra only. Each row is a pair of integer square-root weights.
   One block groups rows with the same projected endpoint. -/
namespace Switch

abbrev Rows := List (Int × Int)

def dot (xs : Rows) (f : Int → Int → Int) : Int :=
  match xs with
  | [] => 0
  | (a,b) :: ys => f a b + dot ys f

def left (xs : Rows) := dot xs (fun a _ => a*a)
def right (xs : Rows) := dot xs (fun _ b => b*b)
def cross (xs : Rows) := dot xs (fun a b => a*b)
def loss (xs : Rows) := dot xs (fun a b => (a-b)*(a-b))

theorem balance (xs : Rows) :
    left xs + right xs = 2 * cross xs + loss xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    simp only [left, right, cross, loss, dot] at *
    grind

theorem squares (xs : Rows) (u v : Int) :
    0 ≤ u*u*left xs + v*v*right xs - 2*u*v*cross xs := by
  induction xs with
  | nil => simp [left, right, cross, dot]
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    have h := Int.sq_nonneg (u*a-v*b)
    simp only [left, right, cross, dot] at *
    grind

theorem projection (xs : Rows) (l : 0 < left xs) :
    cross xs * cross xs ≤ left xs * right xs := by
  have h := squares xs (cross xs) (left xs)
  have h' : 0 ≤ left xs * (left xs * right xs - cross xs * cross xs) := by
    grind
  by_cases bad : left xs * right xs < cross xs * cross xs
  · have n := Int.mul_neg_of_pos_of_neg l (Int.sub_neg_of_lt bad)
    omega
  · omega

structure Block where
  rows : Rows
  charge : Int

def Valid (b : Block) : Prop :=
  0 < left b.rows ∧ loss b.rows ≤ b.charge

def energy (b : Block) := left b.rows + right b.rows

/-- A lower estimate for twice the projected affinity numerator.
    No integral square root is required. -/
def lower (b : Block) := max (energy b - b.charge) 0

theorem fibre (b : Block) (h : Valid b) :
    0 ≤ lower b ∧ lower b * lower b ≤ 4 * left b.rows * right b.rows := by
  obtain ⟨l,hc⟩ := h
  have p := projection b.rows l
  have q := balance b.rows
  have sq := Int.sq_nonneg (cross b.rows)
  have d : cross b.rows * cross b.rows ≥ 0 := by grind
  have bnd : lower b = 0 ∨ lower b ≤ 2 * cross b.rows := by
    unfold lower energy
    omega
  have pos : 0 ≤ lower b := by unfold lower; omega
  refine ⟨pos, ?_⟩
  rcases bnd with he | he
  · rw [he, Int.mul_assoc]
    omega
  · have n : 0 ≤ (2 * cross b.rows - lower b) * (2 * cross b.rows + lower b) :=
      Int.mul_nonneg (by omega) (by omega)
    grind

def total (bs : List Block) (f : Block → Int) : Int :=
  match bs with
  | [] => 0
  | b :: more => f b + total more f

theorem sum_bound (bs : List Block) :
    total bs energy ≤ total bs lower + total bs Block.charge := by
  induction bs with
  | nil => simp [total]
  | cons b bs ih =>
    have step : energy b ≤ lower b + b.charge := by unfold lower; omega
    simp only [total]
    omega

/-- The local estimates are genuine minorants, and together they
    cover at least 1500/1501 of the total two-law mass. -/
theorem threshold (bs : List Block) (h : ∀ b ∈ bs, Valid b)
    (budget : 1501 * total bs Block.charge ≤ total bs energy) :
    (∀ b ∈ bs, 0 ≤ lower b ∧
      lower b * lower b ≤ 4 * left b.rows * right b.rows) ∧
    1500 * total bs energy ≤ 1501 * total bs lower := by
  refine ⟨fun b hb => fibre b (h b hb), ?_⟩
  have := sum_bound bs
  omega

/-- An event common under the first law and rare under the second
    limits overlap. The two lists group the event and its complement. -/
theorem event_obstruction (yes no : Rows) (m t : Int)
    (hy : 0 < left yes) (hn : 0 < left no)
    (hm : left yes ≤ m) (ht : right yes ≤ t)
    (hm' : right no ≤ m) (ht' : left no ≤ t) (hr : 0 ≤ right no) :
    (cross yes + cross no)^2 ≤ 4 * m * t := by
  have p := projection yes hy
  have q := projection no hn
  have ty : 0 ≤ t := by omega
  have mm : 0 ≤ m := by omega
  have a := Int.mul_nonneg (Int.le_of_lt hy) (Int.sub_nonneg_of_le ht)
  have b := Int.mul_nonneg (Int.sub_nonneg_of_le hm) ty
  have c := Int.mul_nonneg hr (Int.sub_nonneg_of_le ht')
  have d := Int.mul_nonneg (Int.sub_nonneg_of_le hm') ty
  have s := Int.sq_nonneg (cross yes - cross no)
  grind

/-- Exact binary test for a loss of affinity. The two lists group the
    outcomes of a sign test. They carry the two square-root densities. -/
def polarized (xs : Rows) : Rows :=
  xs.map fun (a,b) => (a+b, a-b)

theorem polarization (xs : Rows) :
    left (polarized xs) = left xs + right xs + 2 * cross xs ∧
    right (polarized xs) = left xs + right xs - 2 * cross xs ∧
    cross (polarized xs) = left xs - right xs := by
  induction xs with
  | nil => exact ⟨rfl,rfl,rfl⟩
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    simp only [left, right, cross, polarized, List.map_cons, dot] at *
    grind

def negateRight (xs : Rows) : Rows :=
  xs.map fun (a,b) => (a,-b)

theorem merge (xs ys : Rows) :
    left (xs ++ negateRight ys) = left xs + left ys ∧
    right (xs ++ negateRight ys) = right xs + right ys ∧
    cross (xs ++ negateRight ys) = cross xs - cross ys := by
  induction xs with
  | nil =>
    simp only [List.nil_append, left, right, cross, dot, Int.zero_add, Int.zero_sub]
    induction ys with
    | nil => simp [negateRight,dot]
    | cons p ys ih =>
      obtain ⟨a,b⟩ := p
      simp only [negateRight, List.map_cons, dot] at *
      grind
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    simp only [left, right, cross, List.cons_append, dot] at *
    grind

theorem sign_obstruction (yes no : Rows) (m : Int) (hm : 0 < m)
    (hp : left yes + left no = m) (hq : right yes + right no = m)
    (test : m ≤ 10 * ((left yes - left no) - (right yes - right no)))
    (positive : 0 ≤ cross yes + cross no) :
    400 * (cross yes + cross no)^2 ≤ 399 * m^2 := by
  obtain ⟨a,b,c⟩ := polarization yes
  obtain ⟨d,e,f⟩ := polarization no
  obtain ⟨g,h,i⟩ := merge (polarized yes) (polarized no)
  let w := polarized yes ++ negateRight (polarized no)
  have hl : left w = 2*m + 2*(cross yes + cross no) := by unfold w; omega
  have hr : right w = 2*m - 2*(cross yes + cross no) := by unfold w; omega
  have hc : m ≤ 10 * cross w := by unfold w; omega
  have proj := projection w (by omega)
  have strong : 0 ≤ (10 * cross w - m) * (10 * cross w + m) :=
    Int.mul_nonneg (by omega) (by omega)
  rw [hl, hr] at proj
  grind

/-- Integer version of a local test with Gaussian comparison baseline
    91 / 891 and maximum error 1 / 480. -/
theorem corrected_sign (yes no : Rows) (m : Int) (hm : 0 < m)
    (hp : left yes + left no = m) (hq : right yes + right no = m)
    (test : (91 * 480 - 891) * m ≤
      (891 * 480) * ((left yes - left no) - (right yes - right no)))
    (positive : 0 ≤ cross yes + cross no) :
    400 * (cross yes + cross no)^2 ≤ 399 * m^2 := by
  exact sign_obstruction yes no m hm hp hq (by omega) positive

/-- Tensor products of finite tests preserve the saving per factor.
    Each input pair is the overlap numerator and the common mass. -/
def mulAll (rs : Rows) (f : Int × Int → Int) : Int :=
  match rs with
  | [] => 1
  | r :: more => f r * mulAll more f

theorem tensor (rs : Rows)
    (h : ∀ r ∈ rs, 400 * r.1^2 ≤ 399 * r.2^2) :
    400^rs.length * (mulAll rs Prod.fst)^2 ≤
    399^rs.length * (mulAll rs Prod.snd)^2 := by
  induction rs with
  | nil => simp [mulAll]
  | cons r rs ih =>
    have single := h r (by simp)
    have rest := ih (fun a ha => h a (by simp [ha]))
    have ha : 0 ≤ (400:Int)^rs.length * (mulAll rs Prod.fst)^2 :=
      Int.mul_nonneg (Int.pow_nonneg (by decide)) (Int.sq_nonneg _)
    have hb : 0 ≤ 399 * r.2^2 := Int.mul_nonneg (by decide) (Int.sq_nonneg _)
    have h₁ := Int.mul_nonneg (Int.sub_nonneg_of_le single) ha
    have h₂ := Int.mul_nonneg hb (Int.sub_nonneg_of_le rest)
    simp only [List.length_cons, mulAll, Int.pow_succ]
    grind

#print axioms Switch.threshold
#print axioms Switch.event_obstruction
#print axioms Switch.sign_obstruction
#print axioms Switch.corrected_sign
#print axioms Switch.tensor
end Switch
