import Std
open Std Lean.Grind

/- Finite part of the positive polynomial filter argument.
   Atom contributions in the first and second columns are U_k and U_(2k).
   The ordered-ring statements do not take a limit or integrate. -/
namespace EdgeChecks
variable {R : Type} [CommRing R]

def cheb (z : R) : Nat → R
  | 0 => 1
  | 1 => z
  | n+2 => 2*z*cheb z (n+1) - cheb z n

def fejer (z : R) : Nat → R
  | 0 => 0
  | 1 => 1
  | n+2 => 2*fejer z (n+1) - fejer z n + 2*cheb z (n+1)

theorem fejerPair (z : R) (n : Nat) :
    (1-z)*fejer z n = 1-cheb z n ∧
    (1-z)*fejer z (n+1) = 1-cheb z (n+1) := by
  induction n with
  | zero => simp [fejer, cheb]; grind
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    rw [fejer, cheb]
    grind

theorem oneNode {F : Type} [Field F] (v w a b t : F) (h1 : v*a = w*t)
    (h2 : v*b = w*t^2) (h3 : v ≠ 0) :
    v*a^2 = w*b := by
  have h : v * (v*a^2 - w*b) = 0 := by
    rw [show v * (v*a^2 - w*b) = (v*a)^2 - w*(v*b) by grind, h1, h2]
    grind
  have hzero := (Field.of_mul_eq_zero h).resolve_left h3
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def cost (L : List (R × R)) : R × R :=
  L.foldr (fun z s => (z.1+s.1, z.2+s.2)) (0,0)

theorem merge (a b A B C : R) (hc : 0 ≤ C) (ha : 0 ≤ a) (hA : 0 ≤ A)
    (h : b ≤ C*a^2) (H : B ≤ C*A^2) :
    b+B ≤ C*(a+A)^2 := by
  have hm := OrderedRing.mul_nonneg hc (OrderedRing.mul_nonneg ha hA)
  grind

theorem atomic (L : List (R × R)) (C : R) (hc : 0 ≤ C)
    (h : ∀ z ∈ L, 0 ≤ z.1 ∧ z.2 ≤ C*z.1^2) :
    0 ≤ (cost L).1 ∧ (cost L).2 ≤ C*(cost L).1^2 := by
  induction L with
  | nil => simp [cost]; grind
  | cons z L ih =>
    have hz := h z (List.mem_cons_self ..)
    have ht := ih (fun w hw => h w (List.mem_cons_of_mem z hw))
    change 0 ≤ z.1 + (cost L).1 ∧ z.2 + (cost L).2 ≤ C*(z.1 + (cost L).1)^2
    exact ⟨by grind, merge _ _ _ _ _ hc hz.1 ht.1 hz.2 ht.2⟩

theorem absorb (a b A B C : R) (ha : 0 ≤ a) (hA : 0 ≤ A)
    (hc : 0 ≤ C) (e1 : A ≤ 2*a) (e2 : b ≤ B+a^2) (h : B ≤ C*A^2) :
    b ≤ (4*C+1)*a^2 := by
  have aux := OrderedRing.mul_nonneg (show 0 ≤ 2*a-A by grind) (show 0 ≤ 2*a+A by grind)
  have hm := OrderedRing.mul_nonneg hc aux
  grind

#print axioms fejerPair
#print axioms oneNode
#print axioms merge
#print axioms atomic
#print axioms absorb
end EdgeChecks
