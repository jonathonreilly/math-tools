import Init
namespace Balance

-- Monotonicity of r^m * (1+m*(1-r)) on [0,1].
theorem grow (x z : Int) (h : 0 ≤ x) (u : x ≤ z) (m : Nat) :
    ((m: Int)+1)*x^m*(z-x) ≤ z^(m+1)-x^(m+1) := by
  induction m with
  | zero => simp [Int.pow_one]
  | succ m ih =>
    have hx := Int.mul_le_mul_of_nonneg_left ih h
    have hm : 0 ≤ (m:Int)+1 := by omega
    have step : x^(m+1) ≤ z^(m+1) := by
      have hh := Int.mul_nonneg (Int.mul_nonneg hm (show 0 ≤ x^m from Int.pow_nonneg h))
        (Int.sub_nonneg.mpr u)
      omega
    have extra := Int.mul_le_mul_of_nonneg_right step (Int.sub_nonneg.mpr u)
    rw [Int.pow_succ z (m+1), Int.pow_succ x (m+1)]
    simp only [Int.natCast_succ]
    rw [Int.pow_succ x m] at *
    grind

def A (y x : Int) (m : Nat) := y+(m:Int)*(y-x)

theorem ordered (x z y : Int) (h : 0 ≤ x) (u : x ≤ z) (v : z ≤ y) (m : Nat) :
    x^m * A y x m ≤ z^m * A y z m := by
  cases m with
  | zero => simp [A]
  | succ m =>
    have hm : 0 ≤ (m:Int)+1 := by omega
    have hv : x ≤ A y z (m+1) := by
      have q := Int.mul_nonneg hm (Int.sub_nonneg.mpr v)
      simp only [A, Int.natCast_succ]
      omega
    have g := grow x z h u m
    have nonneg : 0 ≤ z^(m+1) - x^(m+1) := by
      have hh := Int.mul_nonneg (Int.mul_nonneg hm (show 0 ≤ x^m from Int.pow_nonneg h))
        (Int.sub_nonneg.mpr u)
      omega
    have a := Int.mul_le_mul_of_nonneg_left g h
    have b := Int.mul_le_mul_of_nonneg_left hv nonneg
    simp only [A, Int.natCast_succ, Int.pow_succ] at a b ⊢
    grind

theorem product (x z y : Int) (h : 0 ≤ x) (u : x ≤ z) (v : z ≤ y) (m n : Nat) :
    (x^m*A y x m)*(x^n*A y x n) ≤ (z^m*A y z m)*(z^n*A y z n) := by
  have hz : 0 ≤ z := Int.le_trans h u
  have hy : 0 ≤ y := Int.le_trans hz v
  have ax : 0 ≤ A y x n :=
    Int.add_nonneg hy (Int.mul_nonneg (Int.natCast_nonneg n) (Int.sub_nonneg.mpr (Int.le_trans u v)))
  have az : 0 ≤ A y z m :=
    Int.add_nonneg hy (Int.mul_nonneg (Int.natCast_nonneg m) (Int.sub_nonneg.mpr v))
  exact Int.mul_le_mul (ordered x z y h u v m) (ordered x z y h u v n)
    (Int.mul_nonneg (Int.pow_nonneg h) ax) (Int.mul_nonneg (Int.pow_nonneg hz) az)

-- Integer comparison of two unnormalized tables via a pairwise test.
def total {α : Type} (l : List α) (f : α → Int) := (l.map f).sum
def dot {α : Type} (l : List α) (f g : α → Int) := total l (fun i => f i * g i)

theorem linear {α : Type} (l : List α) (f g h : α → Int)
    (pair : ∀ i ∈ l, ∀ j ∈ l, 0 ≤ (g i*f j - f i*g j)*(h i-h j)) :
    total l g * dot l f h ≤ total l f * dot l g h := by
  induction l with
  | nil => simp [dot, total]
  | cons i l ih =>
    have prev := ih (fun a ha b hb => pair a (by simp [ha]) b (by simp [hb]))
    have mix : g i * dot l f h + total l g * (f i*h i) ≤
               f i * dot l g h + total l f * (g i*h i) := by
      have part := pair i (by simp)
      clear pair prev ih
      induction l with
      | nil => simp [dot, total]
      | cons j t hyp =>
        have sub := hyp (fun a ha => part a (by
          simp only [List.mem_cons] at ha ⊢
          exact ha.elim Or.inl (fun q => Or.inr (Or.inr q))))
        have term := part j (by simp)
        simp only [dot, total, List.map_cons, List.sum_cons] at sub ⊢
        grind
    simp only [dot, total, List.map_cons, List.sum_cons] at mix prev ⊢
    grind

theorem purity {α : Type} (l : List α) (f g : α → Int)
    (hf : 0 ≤ total l f) (hg : 0 ≤ total l g)
    (pairF : ∀ i ∈ l, ∀ j ∈ l, 0 ≤ (g i*f j - f i*g j)*(f i-f j))
    (pairG : ∀ i ∈ l, ∀ j ∈ l, 0 ≤ (g i*f j - f i*g j)*(g i-g j)) :
    (total l g)^2 * dot l f f ≤ (total l f)^2 * dot l g g := by
  have a := Int.mul_le_mul_of_nonneg_left (linear l f g f pairF) hg
  have b := Int.mul_le_mul_of_nonneg_left (linear l f g g pairG) hf
  have e : dot l g f = dot l f g := by
    simp only [dot, Int.mul_comm]
  rw [e] at a
  grind

#print axioms product
#print axioms purity
end Balance
