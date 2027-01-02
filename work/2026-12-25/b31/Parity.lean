import Init

namespace Face
-- A monomial is recorded by its last four exponents. The first is forced.
structure W where
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  deriving DecidableEq, Repr

def pool : List W :=
  (List.range 5).flatMap fun b =>
    (List.range (5-b)).flatMap fun c =>
      (List.range (5-b-c)).flatMap fun d =>
        (List.range (5-b-c-d)).map fun e => ⟨b,c,d,e⟩

def valid (x : W) := x.b + x.c + x.d + x.e ≤ 4
theorem covers (x : W) (h : valid x) : x ∈ pool := by
  simp only [pool, List.mem_flatMap, List.mem_map, List.mem_range]
  unfold valid at h
  exact ⟨x.b, by omega, x.c, by omega, x.d, by omega, x.e, by omega, rfl⟩

def cost (x : W) := 4*x.b + 6*x.c + 7*x.d + 9*x.e
def odd4 (x : W) := x.d % 2
def plus (x : W) := 18 + odd4 x - cost x
def minus (x : W) := 18 - odd4 x - cost x
def total (f : W → Nat) (l : List W) := (l.map f).sum

set_option maxRecDepth 5000
set_option maxHeartbeats 800000
theorem budgets : total plus pool = 139 ∧ total minus pool = 127 := by decide +kernel

theorem dominate (f : W → Nat) (l u : List W) (hd : l.Nodup) (h : ∀ x ∈ l, x ∈ u) :
    total f l ≤ total f u := by
  induction l generalizing u with
  | nil => exact Nat.zero_le _
  | cons x l ih =>
    obtain ⟨hx, hl⟩ := List.nodup_cons.mp hd
    have hp := ((List.perm_cons_erase (h x (by simp))).map f).sum_nat
    unfold total
    rw [hp, List.map_cons, List.map_cons, List.sum_cons, List.sum_cons]
    apply Nat.add_le_add_left
    apply ih (u := u.erase x) hl
    intro y hy
    exact (List.mem_erase_of_ne (show y ≠ x by rintro rfl; exact hx hy)).mpr
      (h y (List.mem_cons_of_mem _ hy))

theorem accounting (l : List W) :
    18*l.length + total odd4 l ≤ total cost l + total plus l ∧
    18*l.length ≤ total cost l + total minus l + total odd4 l ∧
    total W.d l % 2 = total odd4 l % 2 ∧
    total cost l = 4 * total W.b l + 6 * total W.c l + 7 * total W.d l + 9 * total W.e l := by
  induction l with
  | nil => decide
  | cons x l ih =>
    simp only [total, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    have h₁ : plus x = 18 + odd4 x - cost x := rfl
    have h₂ : minus x = 18 - odd4 x - cost x := rfl
    have h₃ : odd4 x = x.d % 2 := rfl
    have h₄ : cost x = 4*x.b + 6*x.c + 7*x.d + 9*x.e := rfl
    omega

theorem fence (l : List W) (hd : l.Nodup) (hv : ∀ x ∈ l, valid x) (hn : l.length = 23) :
    281 ≤ total cost l ∧
    (total cost l = 281 → total odd4 l = 6 ∧ total W.d l % 2 = 0) := by
  have hp := dominate plus l pool hd (fun x h => covers x (hv x h))
  have hm := dominate minus l pool hd (fun x h => covers x (hv x h))
  have ha := accounting l
  rw [budgets.1] at hp
  rw [budgets.2] at hm
  omega

theorem hole (l : List W) (hd : l.Nodup) (hv : ∀ x ∈ l, valid x) (hn : l.length = 23) :
    ¬ (total W.b l = 23 ∧ total W.c l = 12 ∧ total W.d l = 9 ∧ total W.e l = 6) := by
  have hf := fence l hd hv hn
  have ha := accounting l
  omega

def high := pool.filter (fun v => cost v < 18)
def edge₁ := (⟨0,3,0,0⟩ : W) :: ⟨3,1,0,0⟩ :: high
def edge₂ := (⟨0,0,0,2⟩ : W) :: ⟨1,0,2,0⟩ :: high
def witnesses (l : List W) (b c d e : Nat) : Prop :=
  l.length = 23 ∧ l.Nodup ∧ l.all (fun x => x.b + x.c + x.d + x.e ≤ 4) = true ∧
  total cost l = 281 ∧ total W.b l = b ∧ total W.c l = c ∧ total W.d l = d ∧ total W.e l = e
theorem segment : witnesses edge₁ 24 14 8 5 ∧ witnesses edge₂ 22 10 10 7 := by
  unfold witnesses
  decide +kernel

#print axioms fence
#print axioms hole
#print axioms segment
end Face
