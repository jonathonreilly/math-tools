import Init

namespace Budget

-- u = x - y for the two square roots. v = o (x + y)
-- where o is the bounded observable. Each list uses common units.
structure Pair where
  u : Int
  v : Int
def left (a : Pair) := a.u^2
def right (a : Pair) := a.v^2
def prod (a : Pair) := a.u*a.v

theorem sumSq (l : List Pair) (c d : Int) :
    2*c*d*(l.map prod).sum ≤ c^2*(l.map left).sum + d^2*(l.map right).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h := Int.sq_nonneg (c*a.u-d*a.v)
    have he : (c*a.u-d*a.v)^2 =
        c^2*left a + d^2*right a - 2*c*d*prod a := by
      unfold prod left right
      grind
    simp only [List.map_cons, List.sum_cons, Int.mul_add]
    omega

theorem cauchy (l : List Pair) :
    (l.map prod).sum^2 ≤ (l.map left).sum * (l.map right).sum := by
  let A := (l.map left).sum
  let B := (l.map right).sum
  let C := (l.map prod).sum
  have aux : ∀ t : List Pair, 0 ≤ (t.map left).sum ∧
      ((t.map left).sum = 0 → (t.map prod).sum = 0) := by
    intro t
    induction t with
    | nil => simp
    | cons a t ih =>
      simp only [List.map_cons, List.sum_cons]
      have hy : 0 ≤ left a := Int.sq_nonneg _
      refine ⟨Int.add_nonneg hy ih.1, ?_⟩
      intro ht
      have hu : a.u * a.u = 0 := by
        have hl : left a = 0 := by omega
        unfold left at hl
        grind
      have hv : a.u = 0 := (Int.mul_eq_zero.mp hu).elim id id
      have h0 := ih.2 (by omega)
      simp [prod, hv, h0]
  have nn : 0 ≤ A := (aux l).1
  change C^2 ≤ A*B
  by_cases ha : A = 0
  · have hc : C = 0 := (aux l).2 ha
    simp [ha,hc]
  · have h : 2*C*A*C ≤ C^2*A + A^2*B := sumSq l C A
    have he : 2*C*A*C = C^2*A + A*C^2 := by grind
    have he' : A^2*B = A*(A*B) := by grind
    apply Int.le_of_mul_le_mul_left _ (show 0 < A by omega)
    omega

-- h = mean loss, v = variance, c = absolute covariance, b = total cost.
-- All four are scaled by the same denominator N.
theorem oneCycle (c v h b N : Nat) (hc : c^2 ≤ 4*v*h)
    (hl : 49*h ≤ 48*b) (hb : 3200*b ≤ N) :
    2450*c^2 ≤ 3*v*N := by
  have step : 9800*h ≤ 3*N := by omega
  calc
    _ ≤ 2450*(4*v*h) := Nat.mul_le_mul_left _ hc
    _ = v*(9800*h) := by grind
    _ ≤ v*(3*N) := Nat.mul_le_mul_left _ step
    _ = 3*v*N := by grind

-- After using -log(1-t) ≤ t/(1-t).
theorem box : 100*15*96 < 49*3200-96 := by decide

#print axioms cauchy
#print axioms oneCycle
#print axioms box
end Budget
