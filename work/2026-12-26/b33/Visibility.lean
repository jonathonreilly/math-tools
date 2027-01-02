import Std

/- Half-period eigenvalue ratios x, diagonal probe weights w.
   The designated leading direction is omitted from the list.
   No spectral theorem, logarithms or Wilson inputs are assumed as axioms. -/
namespace Visibility
open Lean Grind
open OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R]
    [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

structure Entry (R : Type) where
  x : R
  w : R

def Sees (c r : R) (v : Entry R) : Prop :=
  0 ≤ v.x ∧ v.x ≤ 1 ∧ 0 ≤ v.w ∧ (v.x ≤ r ∨ c ≤ v.w)

def half (L : List (Entry R)) : R := (L.map fun v => v.x).sum
def full (L : List (Entry R)) : R := (L.map fun v => v.x*v.x).sum
def seen (L : List (Entry R)) : R := (L.map fun v => v.w*(v.x*v.x)).sum

theorem step {c r : R} (hc : 0 < c) (hr : 0 ≤ r) (hr' : r ≤ 1)
    {v : Entry R} (hv : Sees c r v) :
    c*(v.x*v.x) ≤ c*r*v.x + (1-r)*(v.w*(v.x*v.x)) := by
  obtain ⟨hx, hx', hw, h⟩ := hv
  have cp := Std.le_of_lt hc
  have rp : 0 ≤ 1-r := by grind
  have xx := mul_nonneg hx hx
  rcases h with h | h
  · have low := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h hx) cp
    have ok := mul_nonneg rp (mul_nonneg hw xx)
    grind
  · have seenCap := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h xx) rp
    have left := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hx' hx)
      (mul_nonneg cp hr)
    grind

theorem moments {c r : R} (hc : 0 < c) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (L : List (Entry R)) (hv : ∀ v ∈ L, Sees c r v) :
    0 ≤ full L ∧ full L ≤ half L ∧
    c*full L ≤ c*r*half L + (1-r)*seen L := by
  induction L with
  | nil => simp [half,full,seen]; grind
  | cons v L ih =>
    have h := hv v (List.mem_cons_self ..)
    have a := step hc hr hr' h
    have b := ih (fun t ht => hv t (List.mem_cons_of_mem _ ht))
    have x := mul_nonneg h.1 h.1
    have y := mul_le_mul_of_nonneg_right h.2.1 h.1
    unfold half full seen at *
    simp only [List.map_cons,List.sum_cons]
    grind

theorem bound {c r B : R} (hc : 0 < c) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (L : List (Entry R)) (hv : ∀ v ∈ L, Sees c r v)
    (hb : (1+half L)*(1+half L) ≤ B*(1+full L)) :
    c*full L ≤ c*r*(B-1) + (1-r)*seen L := by
  obtain ⟨hn,hf,h⟩ := moments hc hr hr' L hv
  have hB : 1+half L ≤ B := by
    apply Classical.byContradiction
    intro bad
    have m := mul_le_mul_of_nonneg_left hf (show 0 ≤ 1+half L by grind)
    have t := mul_pos (show 0 < 1+half L - B by grind) (show 0 < 1+full L by grind)
    grind
  have k := mul_le_mul_of_nonneg_left hB (mul_nonneg (Std.le_of_lt hc) hr)
  grind

theorem criterion {c r B : R} (hc : 0 < c) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (L : List (Entry R)) (hv : ∀ v ∈ L, Sees c r v)
    (hb : (1+half L)*(1+half L) ≤ B*(1+full L))
    (budget : 3000*(c*r*(B-1)+(1-r)*seen L) ≤ c) :
    3000*full L ≤ 1 := by
  have b := bound hc hr hr' L hv hb
  apply Classical.byContradiction
  intro bad
  have k := mul_pos hc (show 0 < 3000*full L-1 by grind)
  grind

theorem four {a b c d : R} (ha : 3000*a ≤ 1) (hb : 3000*b ≤ 1)
    (hc : 3000*c ≤ 1) (hd : 3000*d ≤ 1) :
    100*(8*(2*a)+4*(2*b)+2*(2*c)+2*d) ≤ 1 := by grind

#print axioms step
#print axioms moments
#print axioms bound
#print axioms criterion
#print axioms four
end Visibility
