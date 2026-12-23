-- Arithmetic and finite-sample implications of the half-slab estimate.
-- No assumption about the Wilson measure is proved by this file.
import Init
set_option autoImplicit false
namespace Slab

def f : Nat → Nat
  | 0 => 0
  | 1 => 4
  | 2 => 20
  | 3 => 164
  | 4 => 1972
  | _ => 31556

def hit (k : Nat) := if k ≥ 5 then 1 else 0

theorem constantTail (k : Nat) (h : 5 ≤ k) : f k = 31556 := by
  have : k = k - 5 + 5 := by omega
  rw [this]
  rfl

theorem tests (k : Nat) :
    (f k ≤ f (k+1) ∧ f (k+1) ≤ f k + 29584) ∧
    f (k+1) + 599568 * hit k ≤ 4 + 4*k*f k := by
  by_cases h : 5 ≤ k
  · rw [constantTail k h, constantTail (k+1) (by omega), hit, if_pos h]
    omega
  · have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
    rcases this with h|h|h|h|h <;> subst k <;> decide

theorem addNeighbors (k d : Nat) :
    f k ≤ f (k+d) ∧ f (k+d) ≤ f k + 29584*d := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := (tests (k+d)).1
    change f k ≤ f (k+d+1) ∧ f (k+d+1) ≤ f k + 29584*(d+1)
    rw [Nat.mul_succ]
    omega

-- One row for every occurring event on every sample.
structure Row where
  far : Nat
  near : Nat

def sum {α : Type} (g : α → Nat) : List α → Nat
  | [] => 0
  | x::xs => g x + sum g xs

theorem remove (rows : List Row) :
    sum (fun r => f (r.far+1+r.near)) rows ≤
      sum (fun r => f (r.far+1)) rows + 29584 * sum Row.near rows := by
  induction rows with
  | nil => decide
  | cons r rs ih =>
    simp only [sum, Nat.mul_add]
    have h := (addNeighbors (r.far+1) r.near).2
    omega

theorem integrated (counts : List Nat) :
    sum (fun k => f (k+1)) counts + 599568 * sum hit counts ≤
      4 * counts.length + 4 * sum (fun k => k * f k) counts := by
  induction counts with
  | nil => decide
  | cons k ks ih =>
    simp only [sum, List.length_cons, Nat.mul_add, Nat.mul_succ]
    have h := (tests k).2
    rw [Nat.mul_assoc] at h
    omega

theorem tail (counts : List Nat) (rows : List Row)
    (enumerated : sum (fun r => f (r.far+1+r.near)) rows =
      sum (fun k => k * f k) counts)
    (conditional : 4 * sum (fun r => f (r.far+1)) rows ≤
      sum (fun k => f (k+1)) counts) :
    149892 * sum hit counts ≤ counts.length + 29584 * sum Row.near rows := by
  have h := integrated counts
  have h' := remove rows
  omega

theorem cutoff (d : Nat) (hd : 512 ≤ d) :
    131072 * (16 * d^2 + 29584 * 9) ≤ 149892 * (16 * d^2) := by
  have h : 512^2 ≤ d^2 := by
    rw [Nat.pow_two, Nat.pow_two]
    exact Nat.mul_le_mul hd hd
  omega

-- 3001 * (1/55 + 1/131072)^2 < 1.
theorem fit : 3001 * (131072 + 55)^2 < (131072 * 55)^2 := by decide
theorem pressure (a b : Nat) (h : 3001*a < b) : 100*(30*a) < b-a := by omega
theorem weighted : 8 + 4 + 2 + 1 = 15 := by decide

#print axioms tests
#print axioms addNeighbors
#print axioms remove
#print axioms integrated
#print axioms tail
#print axioms cutoff
#print axioms fit
#print axioms pressure
#print axioms weighted
end Slab
