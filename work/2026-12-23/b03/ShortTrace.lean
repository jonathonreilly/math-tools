-- A finite spectrum, scaled to nonnegative integers at the half time.
-- n is the leading weight. Multiplicities are retained in xs.
set_option maxRecDepth 2048
set_option maxHeartbeats 2800000

namespace ShortTrace

def sq : List Nat → Nat
 | [] => 0
 | x :: xs => x^2 + sq xs

def fourth : List Nat → Nat
 | [] => 0
 | x :: xs => x^4 + fourth xs

theorem moments (xs : List Nat) :
    sq xs ≤ xs.sum^2 ∧ 3 * (sq xs)^2 ≤ 2 * fourth xs + xs.sum^4 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have h := Nat.mul_le_mul_left (6*x^2) ih.1
    obtain ⟨ha,hb⟩ := ih
    simp only [sq, fourth, List.sum_cons]
    constructor <;> grind

theorem topBound (n : Nat) (xs : List Nat) (ht : ∀ x ∈ xs, x ≤ n) :
    fourth xs ≤ n^3 * xs.sum := by
  induction xs with
  | nil => simp [fourth]
  | cons x xs ih =>
    have h : x ≤ n := ht x (by simp)
    have b := ih (fun y hy => ht y (by simp [hy]))
    have c := Nat.mul_le_mul_right x (Nat.pow_le_pow_left h 3)
    simp only [fourth, List.sum_cons]
    grind

theorem small (n r a b : Nat) (hr : 8*r ≤ n) (ha : a ≤ r^2)
    (hm : 3*a^2 ≤ 2*b + r^4) :
    4097*(n^2+a)^2 ≤ 4225*(n^4+b) := by
  have t : 64*a ≤ n^2 := by
    have g := Nat.pow_le_pow_left hr 2
    grind
  have d : 286784*a ≤ 1044351*n^2 := by omega
  obtain ⟨u,hu⟩ := Nat.exists_eq_add_of_le t
  obtain ⟨v,hv⟩ := Nat.exists_eq_add_of_le d
  have id : 16388*4096*n^2*a + u*v = 1044351*n^4 + 4481*4096*a^2 := by
    grind
  have z := Nat.pow_le_pow_left hr 4
  grind

theorem middle (n r a b : Nat) (hr : n ≤ 8*r) (hr' : r ≤ n) (ha : a ≤ r^2)
    (h : 4097*(n+r)^4 ≤ 6561*(n^4+b)) :
    4097*(n^2+a)^2 ≤ 4225*(n^4+b) := by
  obtain ⟨u,hu⟩ := Nat.exists_eq_add_of_le hr
  obtain ⟨v,hv⟩ := Nat.exists_eq_add_of_le (show r ≤ 8*n by omega)
  have id : 81*(n^2+r^2) + 2*u*v = 65*(n+r)^2 := by grind
  have t : 81*(n^2+a) ≤ 65*(n+r)^2 := by omega
  have z := Nat.pow_le_pow_left t 2
  grind

theorem criterion (n : Nat) (hn : 0 < n) (xs : List Nat) (ht : ∀ x ∈ xs, x ≤ n)
    (h : 4097*(n+xs.sum)^4 ≤ 6561*(n^4+fourth xs)) :
    4097*(n^2+sq xs)^2 ≤ 4225*(n^4+fourth xs) := by
  obtain ⟨ha,hm⟩ := moments xs
  rcases Nat.le_total (8*xs.sum) n with hr | hr
  · exact small n xs.sum (sq xs) (fourth xs) hr ha hm
  have b := topBound n xs ht
  have hr' : xs.sum ≤ n := by
    apply Nat.le_of_not_gt
    intro h'
    have t : 2*n ≤ n+xs.sum := by omega
    have z := Nat.mul_le_mul_right (n+xs.sum) (Nat.pow_le_pow_left t 3)
    have np : 0 < n^4 := Nat.pow_pos hn
    grind
  exact middle n xs.sum (sq xs) (fourth xs) hr hr' ha h

theorem endpoint : 4097*(8+1)^4 = 6561*(8^4+1) ∧
                   4097*(8^2+1)^2 = 4225*(8^4+1) := by decide +kernel

#print axioms moments
#print axioms topBound
#print axioms small
#print axioms middle
#print axioms criterion
#print axioms endpoint
end ShortTrace
