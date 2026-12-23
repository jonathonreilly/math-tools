import Init
open Std Lean.Grind
namespace LocalChecks

/- After halving even window sums, adjacent sums differ by at most one. -/
theorem crossing (f : Nat → Int) (n : Nat)
    (step : ∀ i, i < n → f i ≤ f (i+1)+1)
    (left : 0 < f 0) (right : f n ≤ 0) : ∃ i, i ≤ n ∧ f i = 0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn : f n ≤ 0
    · obtain ⟨i, b, eq⟩ := ih (fun j hj => step j (by omega)) hn
      exact ⟨i, by omega, eq⟩
    · have h := step n (by omega)
      exact ⟨n+1, by omega, by omega⟩

/- The four-bit gate, with multiplication as Boolean conjunction. -/
def gate (a b c d : Bool) : Bool := true ^^ b ^^ c ^^ ((a ^^ c) && (b ^^ d))

/- pa and pb indicate which child of each pair is individually sensitive.
   The last equation toggles the two individually insensitive children. -/
theorem gatePairs : ∀ a b c d : Bool,
    let v := gate a b c d
    let pa := gate (!a) b c d != v
    let pb := gate a (!b) c d != v
    (gate a b (!c) d != v) = (!pa) ∧
    (gate a b c (!d) != v) = (!pb) ∧
    gate (a ^^ (!pa)) (b ^^ (!pb)) (c ^^ pa) (d ^^ pb) ≠ v := by decide

/- Denominator cleared estimate for the polarity example at side 28. -/
theorem pressureMargin :
    100 * 16 * 28^3 * (4096^2 + 4096 : Nat) < 20^28 := by decide

/- The identity for a cross cell is coordinatewise, before summing.
   Only after summing does equality of the two squared lengths apply. -/
theorem spill (a b c d : Int) (h : a+d = c+b) :
    4*(a-b)^2 + ((a-d)-(c-b))^2 = 2*((a-d)^2+(c-b)^2) := by
  have e : d = c+b-a := by omega
  rw [e]
  grind

/- At the bottom of a recursive pebbling, completed calls toggle once. -/
def turns : Nat → Nat
| 0 => 1
| n+1 => 4*turns n+1

theorem pebbleLength (d : Nat) : 3*turns d+1 = 4^(d+1) := by
  induction d with
  | zero => rfl
  | succ d ih => rw [turns, Nat.pow_succ 4 (d+1)]; omega

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- Square-root contraction for the dyadic step.
   u,v are nonnegative square roots of 1+η and 1-η, with 2η ≥ b.
   The output is (u+v)/2 ≤ 1-b²/32, without division. -/
theorem rootStep (u v b η : R)
    (hu : u^2 = 1+η) (hv : v^2 = 1-η)
    (hb : 0 ≤ b) (hη : b ≤ 2*η) (huv : 0 < u+v) :
    16*(u+v) ≤ 32-b^2 := by
  have d := OrderedRing.sq_nonneg (a:=u-v)
  have s := OrderedRing.sq_nonneg (a:=u+v-2)
  have z : 0 ≤ u-v := by
    apply Classical.byContradiction
    intro h
    have := OrderedRing.mul_pos (a:=v-u) (b:=u+v) (by grind) (by grind)
    grind
  have two : u+v ≤ 2 := by grind
  have mul := OrderedRing.mul_le_mul_of_nonneg_left two z
  have low : b ≤ 2*(u-v) := by grind
  have sq := OrderedRing.mul_nonneg (a:=2*(u-v)-b) (b:=2*(u-v)+b) (by grind) (by grind)
  grind

#print axioms crossing
#print axioms gatePairs
#print axioms pressureMargin
#print axioms spill
#print axioms pebbleLength
#print axioms rootStep
end LocalChecks
