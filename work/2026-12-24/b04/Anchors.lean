import Std

/- Independent form of the simply laced anchor criterion.
   s i denotes left multiplication. t denotes right multiplication.
   G need only be a set with the displayed maps. -/
namespace Audit
variable {V G : Type} (s : V → G → G) (e : G)

inductive Pos : Nat → G → Prop where
  | nil : Pos 0 e
  | cons {n x} (i : V) : Pos n x → Pos (n+1) (s i x)

structure Rules (A : G → V → Int → Prop) (edge : V → V → Prop) : Prop where
  cancel : ∀ i x y, s i x = s i y → x = y
  far : ∀ i v, v ≠ i → ¬ edge i v → ∀ x, s i (s v x) = s v (s i x)
  near : ∀ i v, v ≠ i → edge i v → ∀ x, s i (s v (s i x)) = s v (s i (s v x))
  base : ∀ i, A e i 0
  bound : ∀ i k, A e i k → k ≤ 0
  raise : ∀ x i k, A (s i x) i (k+1) ↔ A x i k
  back : ∀ x i v k, v ≠ i → A (s i x) v k → A x v k ∨ A x i k
  keep : ∀ x i v k, v ≠ i → A x v k → A (s i x) v k ∨ A (s i x) i k
  cross : ∀ x i v k, v ≠ i → edge i v → A (s i (s v x)) v k → A x i k

variable {s e} {A : G → V → Int → Prop} {edge : V → V → Prop}
def Cap (A : G → V → Int → Prop) (x : G) (k : Int) :=
  ∀ v j, A x v j → j ≤ k

namespace Rules
variable (r : Rules s e A edge)
include r

theorem down {x i k} (h : Cap A (s i x) k) : Cap A x k := by
  intro v j a
  by_cases eq : v = i
  · subst v
    have := h i _ ((r.raise x i j).mpr a)
    omega
  · rcases r.keep x i v j eq a with b | b
    · exact h _ _ b
    · exact h _ _ b

theorem up {x i k} (h : Cap A x k) {m : Int} (le : k ≤ m)
    (own : ∀ j, A x i j → j+1 ≤ m) : Cap A (s i x) m := by
  intro v j a
  by_cases eq : v = i
  · subst v
    have b := (r.raise x i (j-1)).mp (by simpa using a)
    have := own _ b
    omega
  · rcases r.back x i v j eq a with b | b
    · exact Int.le_trans (h _ _ b) le
    · exact Int.le_trans (h _ _ b) le

theorem peak {n x} (p : Pos s e (n+1) x) :
    ∃ v k, 0 < k ∧ A x v k ∧ Cap A x k := by
  induction n generalizing x with
  | zero =>
    cases p with
    | cons i q =>
      cases q
      exact ⟨i, 1, by decide, (r.raise e i 0).mpr (r.base i),
        r.up r.bound (by decide : (0 : Int) ≤ 1) (by
          intro j a
          have := r.bound i j a
          omega)⟩
  | succ n ih =>
    cases p with
    | @cons _ z i q =>
      obtain ⟨v,k,h,a,b⟩ := ih q
      by_cases c : A z i k
      · exact ⟨i,k+1,by omega,(r.raise _ i k).mpr c,
          r.up b (by omega) (by
            intro j d
            have := b i j d
            omega)⟩
      · have ne : v ≠ i := by intro eq; subst v; exact c a
        have m := r.up (i := i) b (Int.le_refl k) (by
          intro j d
          have := b i j d
          have : j ≠ k := by intro eq; subst j; exact c d
          omega)
        rcases r.keep _ i v k ne a with d | d
        · exact ⟨v,k,h,d,m⟩
        · exact ⟨i,k,h,d,m⟩

theorem peel {n x} (p : Pos s e n x) {v k} (hk : 0 < k)
    (a : A x v k) (h : Cap A x k) :
    ∃ y, x = s v y ∧ Pos s e (n-1) y := by
  induction n using Nat.strongRecOn generalizing x v with
  | ind n ih =>
    cases p with
    | nil => have := r.bound _ _ a; omega
    | @cons m z i q =>
      by_cases eq : v = i
      · subst v; exact ⟨z,rfl,q⟩
      have hz := r.down h
      have az : A z v k := (r.back _ _ _ _ eq a).resolve_right (by
        intro b
        have := h i _ ((r.raise z i k).mpr b)
        omega)
      cases m with
      | zero =>
        cases q
        have := r.bound _ _ az
        omega
      | succ l =>
        obtain ⟨u, eqz, pu⟩ := ih (l+1) (by omega) q az hz
        subst z
        change Pos s e l u at pu
        by_cases adj : edge i v
        · have ai := r.cross u i v k eq adj a
          cases l with
          | zero =>
            cases pu
            have := r.bound _ _ ai
            omega
          | succ d =>
            obtain ⟨w, equ, pw⟩ := ih (d+1) (by omega) pu ai (r.down hz)
            subst u
            exact ⟨_,r.near i v eq adj w,.cons i (.cons v pw)⟩
        · exact ⟨_,r.far i v eq adj u,.cons i pu⟩

theorem detect (t : G → G) (comm : ∀ i x, t (s i x) = s i (t x))
    (fix : ∀ x v j, A (t x) v j ↔ A x v j)
    {n m x} (p : Pos s e n x) (q : Pos s e m (t x)) : t e = e := by
  induction n generalizing m x with
  | zero =>
    cases p
    cases m with
    | zero =>
      have hz : ∀ z, Pos s e 0 z → z = e := by intro z h; cases h; rfl
      exact hz _ q
    | succ d =>
      obtain ⟨v,k,h,a,_⟩ := r.peak q
      have := r.bound v k ((fix e v k).mp a)
      omega
  | succ n ih =>
    obtain ⟨v,k,h,a,b⟩ := r.peak p
    obtain ⟨y,eqy,py⟩ := r.peel p h a b
    obtain ⟨z,eqz,pz⟩ := r.peel q h ((fix x v k).mpr a)
      (fun u j d => b u j ((fix x u j).mp d))
    rw [eqy,comm] at eqz
    have yz := r.cancel _ _ _ eqz
    rw [← yz] at pz
    exact ih py pz
end Rules
#print axioms Rules.detect
end Audit
