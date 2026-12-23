import Init

namespace Carry
def potential (h l : Nat) : Nat :=
  if h = 1 then
    if l = 0 then 0 else if l = 1 ∨ l = 9 then 1 else 2
  else if h = 2 ∧ l = 1 then 1
  else if (h = 2 ∧ l = 2) ∨ (h = 3 ∧ (l = 2 ∨ l = 3)) ∨ (h = 4 ∧ l = 3) then 2
  else 3

abbrev H := Fin 9
abbrev L := Fin 10
abbrev C := Fin 2
def charge (h : H) (l : L) := potential (h.val+1) l.val
def top (h : H) (l : L) (c : C) := h.val+1+l.val+c.val

def ok (h : H) (l : L) (c : C) : Bool := decide (
    potential (if top h l c ≥ 10 then 1 else top h l c) ((h.val+1+l.val)%10)
      + 2 * (top h l c / 10) ≤ charge h l + 1)

def each : (n : Nat) → (Fin n → Bool) → Bool
  | 0, _ => true
  | n+1, f => f (Fin.last n) && each n (fun i => f i.castSucc)
theorem all_ok {n : Nat} {f : Fin n → Bool} (a : each n f = true) (i : Fin n) : f i = true := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    rw [each, Bool.and_eq_true] at a
    exact Fin.lastCases a.1 (fun j => ih a.2 j) i

theorem table : each 9 (fun h => each 10 (fun l => each 2 (ok h l))) = true := by
  rfl

theorem step (h : H) (l : L) (c : C) :
    potential (if top h l c ≥ 10 then 1 else top h l c) ((h.val+1+l.val)%10)
      + 2 * (top h l c / 10) ≤ charge h l + 1 :=
  of_decide_eq_true (all_ok (all_ok (all_ok table h) l) c)

def count (o : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => count o n + o n

theorem budget (h : Nat → H) (l : Nat → L) (c : Nat → C) (p : Nat)
    (hi : ∀ i < p, (h (i+1)).val + 1 =
        if top (h i) (l i) (c i) ≥ 10 then 1 else top (h i) (l i) (c i))
    (lo : ∀ i < p, (l (i+1)).val = ((h i).val+1+(l i).val)%10)
    (hc : h p = h 0) (lc : l p = l 0) :
    2 * count (fun i => top (h i) (l i) (c i) / 10) p ≤ p := by
  let o := fun i => top (h i) (l i) (c i) / 10
  have partialSum : ∀ n ≤ p, charge (h n) (l n) + 2 * count o n ≤ charge (h 0) (l 0) + n := by
    intro n
    induction n with
    | zero => intro; simp [count]
    | succ n ih =>
      intro hn
      have earlier := ih (by omega)
      have now : charge (h (n+1)) (l (n+1)) + 2 * o n ≤ charge (h n) (l n) + 1 := by
        unfold charge
        rw [hi n hn, lo n hn]
        exact step (h n) (l n) (c n)
      rw [count]
      omega
  have last := partialSum p (Nat.le_refl _)
  rw [hc, lc] at last
  change 2 * count o p ≤ p
  omega

#print axioms step
#print axioms budget
end Carry
