/- Finite parts of rows 07 and 09. No numerical approximation.
   Integer profiles include rational ones after clearing a common denominator.
   The minimum witnesses are inputs. The two exchanges also allow error. -/
namespace Exchange

def PairMin (A : Nat → Int) (h a t : Nat) (V : Int) : Prop :=
  (∃ i j, a ≤ i ∧ i+h ≤ j ∧ j ≤ t ∧ V = A i + A j) ∧
  ∀ i j, a ≤ i → i+h ≤ j → j ≤ t → V ≤ A i + A j

variable {A : Nat → Int} {h a p t v r : Nat} {V W err : Int}

theorem cutRight (parent : PairMin A h a t V) (child : PairMin A h a p W)
    (pr : p ≤ r) (rt : r ≤ t)
    (inner : ∀ j, a+h ≤ j → j ≤ p → A p ≤ A j + err) :
    V + (A p - A r) ≤ W + err := by
  obtain ⟨i, j, ai, ij, jp, val⟩ := child.1
  have hi := inner j (by omega) jp
  have hv := parent.2 i r ai (by omega) rt
  omega

theorem cutLeft (parent : PairMin A h a t V) (child : PairMin A h p v W)
    (ar : a ≤ r) (rp : r ≤ p) (vt : v ≤ t)
    (inner : ∀ i, p ≤ i → i+h ≤ v → A p ≤ A i + err) :
    V + (A p - A r) ≤ W + err := by
  obtain ⟨i, j, pi, ij, jv, val⟩ := child.1
  have hi := inner i pi (by omega)
  have hv := parent.2 r j ar (by omega) (by omega)
  omega

theorem oldAnchor {b u L q l z : Nat}
    (parent : PairMin A (10*q) a v V) (child : PairMin A (10*q) p v W)
    (ar : a ≤ r) (rp : r ≤ p) (gain : A r < A p)
    (left : b+L ≤ p) (right : p+L ≤ u) (length : v ≤ a+2*L)
    (ll : l ≤ b+2*q) (lp : l ≤ p) (pz : p ≤ z) (zz : u ≤ z+2*q)
    (inner : ∀ i, l ≤ i → i ≤ z → A p ≤ A i) :
    V + (A p - A r) ≤ W := by
  have rl : r < l := by
    apply Nat.lt_of_not_ge
    intro hn
    have hf := inner r (by omega) (by omega)
    omega
  have hi : ∀ i, p ≤ i → i+10*q ≤ v → A p ≤ A i + 0 := by
    intro i pi iv
    have hb := inner i (by omega) (by omega)
    omega
  have hc := cutLeft parent child ar rp (Nat.le_refl v) hi
  omega

theorem charges (values costs errors : Nat → Int)
    (step : ∀ i, values i + costs i ≤ values (i+1) + errors i)
    (n : Nat) : values 0 + ((List.range n).map costs).sum ≤
      values n + ((List.range n).map errors).sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hn := step n
    simp only [List.range_succ, List.map_append, List.sum_append,
      List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    omega

-- Strict margin G(49/200) > 257/250. Denominator 200^6.
theorem margin :
    3*49*249*(200^2+49^2)^2*250 > 257*200^6 ∧
    4*49 < 200 ∧ 257*100 > 102*250 := by decide

#print axioms cutRight
#print axioms cutLeft
#print axioms oldAnchor
#print axioms charges
#print axioms margin
end Exchange
