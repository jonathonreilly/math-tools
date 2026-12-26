import Std

/- A finite spectrum already evolved to time s. Each pair is an
   eigenvalue x at that time and its additional multiplier g.
   Comonotone nonnegative data suffice. -/
namespace MonotonePurity

structure Data where
  z : Rat
  p : Rat
  r : Rat
  u : Rat
  v : Rat

abbrev Pairs := List (Rat × Rat)

def stats : Pairs → Data
  | [] => ⟨0,0,0,0,0⟩
  | (x,g) :: l =>
    let a := stats l
    ⟨a.z+x, a.p+x*x, a.r+x*g, a.u+x*x*g, a.v+x*x*g*g⟩

def Nonnegative (l : Pairs) : Prop := ∀ i ∈ l, 0 ≤ i.1 ∧ 0 ≤ i.2
def SortedTogether (l : Pairs) : Prop :=
  ∀ i ∈ l, ∀ j ∈ l, 0 ≤ (i.1-j.1)*(i.2-j.2)

theorem sq (z : Rat) : 0 ≤ z*z := by
  by_cases h : 0 ≤ z
  · exact Rat.mul_nonneg h h
  · have a : 0 ≤ -z := by grind
    have := Rat.mul_nonneg a a
    grind

theorem offDiag (l : Pairs) (x g : Rat) (hn : Nonnegative l)
    (hs : ∀ j ∈ l, 0 ≤ (x-j.1)*(g-j.2)) :
    0 ≤ x*g*(stats l).z - g*(stats l).p - x*(stats l).r + (stats l).u := by
  induction l with
  | nil => simp [stats]; decide +kernel
  | cons i l ih =>
    obtain ⟨y,h⟩ := i
    have a := Rat.mul_nonneg (hn (y,h) (by simp)).1 (hs (y,h) (by simp))
    have b := ih (fun i hi => hn i (by simp [hi])) (fun i hi => hs i (by simp [hi]))
    simp only [stats]
    dsimp at a
    grind

theorem variance (l : Pairs) (g : Rat) :
    0 ≤ g*g*(stats l).p - 2*g*(stats l).u + (stats l).v := by
  induction l with
  | nil => simp [stats]; decide +kernel
  | cons i l ih =>
    obtain ⟨y,h⟩ := i
    have a := sq (y*(g-h))
    simp only [stats]
    grind

def Valid (a : Data) : Prop :=
  0 ≤ a.z ∧ 0 ≤ a.p ∧ 0 ≤ a.r ∧ 0 ≤ a.u ∧ 0 ≤ a.v ∧
  a.p*a.r ≤ a.z*a.u ∧ a.u*a.u ≤ a.p*a.v

theorem moments (l : Pairs) (hn : Nonnegative l) (hs : SortedTogether l) :
    Valid (stats l) := by
  induction l with
  | nil => simp [stats, Valid]
  | cons i l ih =>
    obtain ⟨x,g⟩ := i
    have hx : 0 ≤ x := (hn (x,g) (by simp)).1
    have hg : 0 ≤ g := (hn (x,g) (by simp)).2
    have nn : Nonnegative l := fun j hj => hn j (by simp [hj])
    have ss : SortedTogether l := fun i hi j hj => hs i (by simp [hi]) j (by simp [hj])
    have a := Rat.mul_nonneg hx (offDiag l x g nn
      (fun j hj => hs (x,g) (by simp) j (by simp [hj])))
    have b := Rat.mul_nonneg (sq x) (variance l g)
    have c := sq x
    have d := Rat.mul_nonneg hx hg
    have e := Rat.mul_nonneg c hg
    have f := sq (x*g)
    obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇⟩ := ih nn ss
    simp only [stats, Valid]
    grind

theorem compare (a : Data) (h : Valid a) (pos : 0 < a.p) :
    a.p*a.r^2 ≤ a.v*a.z^2 := by
  obtain ⟨hz,hp,hr,hu,hv,hc,hs⟩ := h
  have r := Rat.mul_nonneg hp hr
  have s := Rat.mul_nonneg hz hu
  have w := Rat.mul_nonneg (show 0 ≤ a.z*a.u-a.p*a.r by grind)
      (show 0 ≤ a.z*a.u+a.p*a.r by grind)
  have y := Rat.mul_nonneg (sq a.z) (show 0 ≤ a.p*a.v-a.u*a.u by grind)
  apply Rat.le_of_mul_le_mul_left _ pos
  grind

theorem later (l : Pairs) (hn : Nonnegative l) (hs : SortedTogether l)
    (pos : 0 < (stats l).p) :
    (stats l).p*(stats l).r^2 ≤ (stats l).v*(stats l).z^2 :=
  compare _ (moments l hn hs) pos

#print axioms MonotonePurity.later
end MonotonePurity
