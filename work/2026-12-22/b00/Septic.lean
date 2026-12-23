-- Standalone Lean 4.37.1, import Init only. Homogeneous factors x U + y V.
-- The 12 residues encode U-rV for 0..10, and V for infinity.
import Init
set_option maxHeartbeats 8000000
namespace Septic

def xx (r : Nat) := if r = 11 then 0 else 1
def yy (r : Nat) := if r = 11 then 1 else 11-r
-- 2 by 2 minors of rows, and Laplace expansion along the first two rows.
structure Row where
  a : Nat
  b : Nat
  c : Nat
  d : Nat

def m (x y z w : Nat) := (x*w + 121 - y*z) % 11
def minor (p q r s : Row) : Bool :=
  let pos := m p.a p.b q.a q.b * m r.c r.d s.c s.d +
             m p.a p.d q.a q.d * m r.b r.c s.b s.c +
             m p.b p.c q.b q.c * m r.a r.d s.a s.d +
             m p.c p.d q.c q.d * m r.a r.b s.a s.b
  let neg := m p.a p.c q.a q.c * m r.b r.d s.b s.d +
             m p.b p.d q.b q.d * m r.a r.c s.a s.c
  pos % 11 != neg % 11

def test (a b c d : Nat) : Bool :=
  -- multiply in pairs, then multiply the quartic by U V (U-V)
  let u := xx a * xx b
  let v := xx a * yy b + yy a * xx b
  let w := yy a * yy b
  let x := xx c * xx d
  let y := xx c * yy d + yy c * xx d
  let z := yy c * yy d
  let A := u*x % 11
  let B := (v*x + u*y) % 11
  let C := (w*x + v*y + u*z) % 11
  let D := (w*y + v*z) % 11
  let E := w*z % 11
  -- divide coefficients by binom(7,j) in F_11
  let h1 := 8*A % 11
  let h2 := 10*(B+11-A) % 11
  let h3 := 6*(C+11-B) % 11
  let h4 := 6*(D+11-C) % 11
  let h5 := 10*(E+11-D) % 11
  let h6 := 8*(11-E) % 11
  let p : Row := ⟨0,h1,h2,h3⟩
  let q : Row := ⟨h1,h2,h3,h4⟩
  let r : Row := ⟨h2,h3,h4,h5⟩
  let s : Row := ⟨h3,h4,h5,h6⟩
  let t : Row := ⟨h4,h5,h6,0⟩
  minor p q r s || minor q r s t || minor p q r t || minor p q s t || minor p r s t

def crowd (i : Nat) : Bool := i == 0 || i == 1 || i == 11
def ok (a b c d : Nat) : Bool :=
  a != d && !(a == c && crowd a) && !(b == d && crowd b)
def cases : List (Nat × Nat × Nat × Nat) :=
  (List.range 12).flatMap fun a =>
  (List.range' a (12-a)).flatMap fun b =>
  (List.range' b (12-b)).flatMap fun c =>
  (List.range' c (12-c)).flatMap fun d =>
  if ok a b c d then [(a,b,c,d)] else []
theorem census : cases.length = 1320 := by decide +kernel
theorem check : cases.all (fun (a,b,c,d) => test a b c d) = true := by decide +kernel
#print axioms census
#print axioms check
end Septic

-- Check the nontrivial divisions in the chosen encoding against the binomial row.
theorem inverseRow :
    ([1,7,21,35,35,21,7,1] : List Nat).zipWith (fun x y => x*y % 11)
      [1,8,10,6,6,10,8,1] = List.replicate 8 1 := by decide +kernel
#print axioms inverseRow
