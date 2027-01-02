import Std
set_option autoImplicit false
namespace Splits

def fee : Nat → Nat
  | 0 => 0
  | n+1 => fee n + (n+1).log2

def bound (l w : Nat) := l + fee w

theorem feeMono {a b : Nat} (h : a ≤ b) : fee a ≤ fee b := by
  induction b with
  | zero => have : a = 0 := by omega
            rw [this]
            exact Nat.le_refl _
  | succ b ih =>
    by_cases e : a = b + 1
    · rw [e]
      exact Nat.le_refl _
    have := ih (by omega)
    rw [fee]
    omega

theorem shortSide {a b : Nat} (h : b ≤ a) :
    fee a + fee b + b ≤ fee (a+b) := by
  induction b with
  | zero => simp [fee]
  | succ b ih =>
    have prev := ih (by omega)
    have hi : (2*(b+1)).log2 ≤ (a+b+1).log2 := by
      apply (Nat.le_log2 (by omega : a+b+1 ≠ 0)).2
      exact Nat.le_trans (Nat.log2_self_le (by omega)) (by omega)
    rw [Nat.log2_two_mul (by omega)] at hi
    change fee a + (fee b + (b+1).log2) + (b+1) ≤ fee (a+b) + (a+b+1).log2
    omega

theorem splitBudget {l w l₁ w₁ l₂ w₂ : Nat}
    (hw : w₁ + w₂ ≤ w) (hl : l₁ + l₂ + 1 ≤ l + min w₁ w₂) :
    bound l₁ w₁ + bound l₂ w₂ + 1 ≤ bound l w := by
  unfold bound
  have := feeMono hw
  by_cases h : w₂ ≤ w₁
  · have := shortSide h
    omega
  · have := shortSide (show w₁ ≤ w₂ by omega)
    rw [Nat.add_comm w₂ w₁] at this
    omega

-- Intersection here counts the shared live vertices, including the new one.
theorem lifeBudget {l l₁ l₂ w₁ w₂ shared : Nat}
    (hu : l₁+l₂+1 = l+shared) (h₁ : shared ≤ w₁) (h₂ : shared ≤ w₂) :
    l₁+l₂+1 ≤ l + min w₁ w₂ := by omega

theorem singleBudget {l w l' w' : Nat} (hw : w' ≤ w) (hl : l' < l) :
    bound l' w' + 1 ≤ bound l w := by
  have := feeMono hw
  unfold bound
  omega

-- Orientable genus k. Nonorientable genus 2k+s where s is 1 or 2.
def residue (s : Nat) : Prop := s = 1 ∨ s = 2

theorem splitResidue {k i j s a b : Nat} (hs : residue s)
    (ha : residue a) (hb : residue b)
    (he : 2*k+s = (2*i+a)+(2*j+b)) :
    ∃ c : Nat, c ≤ 1 ∧ k = i+j+c ∧ a+b = s+2*c := by
  unfold residue at *
  exact ⟨k-(i+j), by omega, by omega, by omega⟩

theorem singleResidue {k i s a removed : Nat} (hs : residue s)
    (ha : a = 0 ∨ residue a) (hr : 1 ≤ removed ∧ removed ≤ 2)
    (he : 2*k+s = 2*i+a+removed) :
    ∃ c : Nat, c ≤ 1 ∧ k = i+c ∧ a+removed = s+2*c := by
  unfold residue at *
  exact ⟨k-i, by omega, by omega, by omega⟩

variable {P : Type}
-- Tag f t means f varies one resource with threshold t in fixed context.
-- Every option has a uniform one-child or two-child template.
def Templates (step : P → P → Prop) (tag : (Nat → P) → Nat → Prop) : Prop :=
  ∀ {f t k x}, tag f t → step (f k) x →
    (∃ (g : Nat → P) (a i c : Nat),
      tag g a ∧ a+c ≤ t ∧ k = i+c ∧ x = g i ∧
      ∀ u, step (f (u+c)) (g u)) ∨
    (∃ (g : Nat → Nat → P) (a b i j c : Nat),
      (∀ v, tag (fun u => g u v) a) ∧ (∀ u, tag (g u) b) ∧
      a+b+c ≤ t ∧ k = i+j+c ∧ x = g i j ∧
      ∀ u v, step (f (u+v+c)) (g u v))

def pairs (tag : (Nat → P) → Nat → Prop) (x y : P) : Prop :=
  ∃ (f : Nat → P) (t k : Nat), tag f t ∧ t ≤ k ∧ x = f k ∧ y = f (k+1)

def Bisimulation (step R : P → P → Prop) : Prop :=
  ∀ x y, R x y →
    (∀ p, step x p → ∃ q, step y q ∧ R p q) ∧
    (∀ q, step y q → ∃ p, step x p ∧ R p q)

theorem stabilize {step : P → P → Prop} {tag : (Nat → P) → Nat → Prop}
    (T : Templates step tag) : Bisimulation step (pairs tag) := by
  rintro _ _ ⟨f,t,k,hf,hk,rfl,rfl⟩
  constructor
  · intro p hp
    rcases T hf hp with ⟨g,a,i,c,hg,h₁,h₂,rfl,S⟩ |
      ⟨g,a,b,i,j,c,ha,hb,h₁,h₂,rfl,S⟩
    · refine ⟨g (i+1), ?_, g,a,i,hg,by omega,rfl,rfl⟩
      rw [show k+1=i+1+c by omega]
      exact S _
    · by_cases h : a ≤ i
      · refine ⟨g (i+1) j, ?_, (fun u => g u j),a,i,ha j,h,rfl,rfl⟩
        rw [show k+1=i+1+j+c by omega]
        exact S _ _
      · refine ⟨g i (j+1), ?_, g i,b,j,hb i,by omega,rfl,rfl⟩
        rw [show k+1=i+(j+1)+c by omega]
        exact S _ _
  · intro q hq
    rcases T hf hq with ⟨g,a,i,c,hg,h₁,h₂,rfl,S⟩ |
      ⟨g,a,b,i,j,c,ha,hb,h₁,h₂,rfl,S⟩
    · refine ⟨g (i-1), ?_, g,a,i-1,hg,by omega,rfl,?_⟩
      · rw [show k=i-1+c by omega]
        exact S _
      · exact congrArg g (by omega)
    · by_cases h : a < i
      · refine ⟨g (i-1) j, ?_, (fun u => g u j),a,i-1,ha j,by omega,rfl,?_⟩
        · rw [show k=i-1+j+c by omega]
          exact S _ _
        · exact congrArg (fun u => g u j) (show i=i-1+1 by omega)
      · refine ⟨g i (j-1), ?_, g i,b,j-1,hb i,by omega,rfl,?_⟩
        · rw [show k=i+(j-1)+c by omega]
          exact S _ _
        · exact congrArg (g i) (by omega)

#print axioms feeMono
#print axioms shortSide
#print axioms splitBudget
#print axioms lifeBudget
#print axioms singleBudget
#print axioms splitResidue
#print axioms singleResidue
#print axioms stabilize
end Splits
