import Std

namespace Slabs

-- The rewrite used before any measure or representation estimates.
structure Operations (G : Type) where
  prod : G → G → G
  inv : G → G
  unit : G
  assoc : ∀ a b c, prod (prod a b) c = prod a (prod b c)
  left : ∀ a, prod unit a = a
  right : ∀ a, prod a unit = a
  cancel : ∀ a, prod a (inv a) = unit
  cancel' : ∀ a, prod (inv a) a = unit

section
variable {G : Type} (o : Operations G)
local infixl:70 " ⊙ " => o.prod
local notation "iv" => o.inv

theorem quartet (x u v y C E : G) :
    let P := x ⊙ C ⊙ v
    let Q := u ⊙ E ⊙ y
    let s := iv C ⊙ u
    let t := v ⊙ iv E
    let t' := E ⊙ iv v
    let s' := iv u ⊙ C
    P ⊙ iv E ⊙ (t' ⊙ s ⊙ t ⊙ s') ⊙ iv C ⊙ Q = x ⊙ u ⊙ v ⊙ y := by
  have f (a b : G) : a ⊙ (iv a ⊙ b) = b := by
    rw [← o.assoc, o.cancel, o.left]
  have g (a b : G) : iv a ⊙ (a ⊙ b) = b := by
    rw [← o.assoc, o.cancel', o.left]
  simp only [o.assoc, f, g]

end

-- All quantities below are cleared natural numerators.
-- For each center, w/Q encodes the squared cross product, x encodes
-- the squared field there, on the same scale as the energy E.
abbrev Centers := List (Nat × Nat)
def weights (l : Centers) := (l.map Prod.fst).sum
def cost (l : Centers) := (l.map (fun p => p.1*p.2)).sum

theorem combine (l : Centers) (Z t : Nat)
    (h : ∀ p ∈ l, Z ≤ 2*p.2 + t) :
    weights l * Z ≤ 2*cost l + weights l*t := by
  induction l with
  | nil => simp [weights, cost]
  | cons p l ih =>
    have ha := Nat.mul_le_mul_left p.1 (h p (by simp))
    have hb := ih (fun v hv => h v (List.mem_cons_of_mem _ hv))
    have hc := Nat.add_le_add ha hb
    rw [show weights (p::l) = p.1 + weights l from rfl,
        show cost (p::l) = p.1*p.2 + cost l from rfl]
    grind

theorem site (m E Q : Nat) (l : Centers) (Z : Nat)
    (hQ : 0 < Q) (hmass : Q ≤ 2*m*weights l)
    (hcost : cost l ≤ 4*E*Q)
    (hlocal : ∀ p ∈ l, Z ≤ 2*p.2 + 18*m*E) :
    Z ≤ 34*m*E := by
  have hw : 0 < weights l := by
    apply Nat.pos_of_ne_zero
    intro hn
    have h0 : weights l = 0 := by omega
    rw [h0, Nat.mul_zero] at hmass
    omega
  have hh := Nat.le_trans hcost (Nat.mul_le_mul_left (4*E) hmass)
  have hr : weights l * Z ≤ weights l * (34*m*E) := by
    apply Nat.le_trans (combine l Z (18*m*E) hlocal)
    have hu := Nat.add_le_add (Nat.mul_le_mul_left 2 hh) (Nat.le_refl (weights l*(18*m*E)))
    grind
  exact Nat.le_of_mul_le_mul_left hr hw

theorem countBound (L z : Nat) (l : List Nat)
    (h : ∀ x ∈ l, x ≤ z) (hc : l.length ≤ L) : l.sum ≤ L*z := by
  have first : l.sum ≤ l.length*z := by
    clear hc
    induction l with
    | nil => simp
    | cons x l ih =>
      rw [List.sum_cons, List.length_cons, Nat.succ_mul, Nat.add_comm (l.length*z)]
      exact Nat.add_le_add (h x (by simp))
        (ih (fun v hv => h v (List.mem_cons_of_mem _ hv)))
  exact Nat.le_trans first (Nat.mul_le_mul_right _ hc)

theorem rectangle (m E Q : Nat) (l : Centers) (vertices : List Nat)
    (hQ : 0 < Q) (hmass : Q ≤ 2*m*weights l)
    (hcost : cost l ≤ 4*E*Q)
    (hlocal : ∀ Z ∈ vertices, ∀ p ∈ l, Z ≤ 2*p.2 + 18*m*E)
    (hsize : vertices.length ≤ 24*m) :
    vertices.sum ≤ 816*m^2*E := by
  have h := countBound (24*m) (34*m*E) vertices
    (fun Z hz => site m E Q l Z hQ hmass hcost (hlocal Z hz)) hsize
  grind

theorem losses : 2*8*(8+4+2+1) = 240 ∧
    (1/15 : Rat)*(4/15)*(3/2)*2 = 4/75 := by decide +kernel

#print axioms quartet
#print axioms combine
#print axioms site
#print axioms countBound
#print axioms rectangle
#print axioms losses

end Slabs
