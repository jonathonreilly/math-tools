import Std

/- Finite scalar part of the rectangle test, over any linearly ordered
   commutative ring. Convexity, the transfer representation and the
   Wilson lower estimates are not asserted by this file. -/
open Std Lean.Grind

namespace Pressure
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- f i is the value at a+i. The last point is b=a+k+1.
def width : Nat → R
  | 0 => 1
  | k+1 => width k + 1

def triangle (f : Nat → R) : Nat → R
  | 0 => 0
  | k+1 => triangle f k + width k * (f k - 2*f (k+1) + f (k+2))

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem triangle_eq (f : Nat → R) (k : Nat) :
    triangle f k = f 0 - f (k+1) + width k*(f (k+1)-f k) := by
  induction k with
  | zero => simp only [triangle, width]; grind
  | succ k ih =>
    rw [triangle, ih, width]
    grind

-- Heights of the same affine chord at twice the two endpoints are l and r.
-- secant is twice the last one-step slope times the interval length,
-- bounded above by the change in the chord.
theorem window (f : Nat → R) (k : Nat) (doubled l r : R)
    (chord : doubled ≤ l)
    (secant : 2*(width k*(f (k+1)-f k)) ≤ r-l)
    (cost : 2*f 0 - doubled ≤ 4*triangle f k) :
    2*(2*f (k+1)-r) ≤ 2*f 0 - l := by
  rw [triangle_eq] at cost
  grind

theorem seven (r0 r1 r2 r3 r4 r5 r6 r7 : R)
    (h1 : 2*r1 ≤ r0) (h2 : 2*r2 ≤ r1) (h3 : 2*r3 ≤ r2)
    (h4 : 2*r4 ≤ r3) (h5 : 2*r5 ≤ r4) (h6 : 2*r6 ≤ r5)
    (h7 : 2*r7 ≤ r6) : 128*r7 ≤ r0 := by
  grind

def H (c0 c1 c2 c3 b0 b1 b2 b3 : R) : R :=
  8*(2*c0-b0)+4*(2*c1-b1)+2*(2*c2-b2)+(2*c3-b3)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem cube_end (b0 b1 b2 b3 b4 : R) :
    H b0 b1 b2 b3 b1 b2 b3 b4 = 16*b0-b4 := by
  unfold H
  grind

-- Comparisons are exactly those from nonincreasing log Z per volume.
theorem cube_start (a b0 b1 b2 b3 b4 c0 c1 c2 c3 : R)
    (h0 : c0 ≤ 8*a) (h1 : c1 ≤ 16*a) (h2 : c2 ≤ 32*a) (h3 : c3 ≤ 64*a)
    (k1 : b4 ≤ 8*b1) (k2 : b4 ≤ 4*b2) (k3 : b4 ≤ 2*b3) :
    2*H c0 c1 c2 c3 b0 b1 b2 b3 ≤ 64*(16*a-b0)+3*(16*b0-b4) := by
  unfold H
  grind

theorem close (start old next : R)
    (spatial : 2*start ≤ 64*old + 3*next)
    (temporal : 128*next ≤ start) :
    253*next ≤ 64*old := by
  grind

#print axioms triangle_eq
#print axioms window
#print axioms seven
#print axioms cube_end
#print axioms cube_start
#print axioms close
end Pressure

namespace Pressure
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Each witness stores the sampled profile and two chord heights.
-- Only common endpoint values of R(t) are needed between intervals.
def Pass (x y : R) : Prop :=
  ∃ (f : Nat → R) (k : Nat) (doubled l r : R),
    x = 2*f 0-l ∧ y = 2*f (k+1)-r ∧ doubled ≤ l ∧
    2*(width k*(f (k+1)-f k)) ≤ r-l ∧
    2*f 0-doubled ≤ 4*triangle f k

theorem pass_half {x y : R} (p : Pass x y) : 2*y ≤ x := by
  obtain ⟨f,k,d,l,r,hx,hy,hc,hs,hw⟩ := p
  rw [hx,hy]
  exact window f k d l r hc hs hw

theorem certificate (a b0 b1 b2 b3 b4 c0 c1 c2 c3 r1 r2 r3 r4 r5 r6 : R)
    (h0 : c0 ≤ 8*a) (h1 : c1 ≤ 16*a) (h2 : c2 ≤ 32*a) (h3 : c3 ≤ 64*a)
    (k1 : b4 ≤ 8*b1) (k2 : b4 ≤ 4*b2) (k3 : b4 ≤ 2*b3)
    (w1 : Pass (H c0 c1 c2 c3 b0 b1 b2 b3) r1)
    (w2 : Pass r1 r2) (w3 : Pass r2 r3) (w4 : Pass r3 r4)
    (w5 : Pass r4 r5) (w6 : Pass r5 r6)
    (w7 : Pass r6 (H b0 b1 b2 b3 b1 b2 b3 b4)) :
    253*(16*b0-b4) ≤ 64*(16*a-b0) := by
  apply close (H c0 c1 c2 c3 b0 b1 b2 b3)
  · exact cube_start a b0 b1 b2 b3 b4 c0 c1 c2 c3 h0 h1 h2 h3 k1 k2 k3
  · rw [← cube_end b0 b1 b2 b3 b4]
    exact seven _ _ _ _ _ _ _ _ (pass_half w1) (pass_half w2)
      (pass_half w3) (pass_half w4) (pass_half w5) (pass_half w6) (pass_half w7)

#print axioms certificate
end Pressure
