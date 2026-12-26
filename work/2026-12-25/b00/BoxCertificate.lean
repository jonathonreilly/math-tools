import Init

/- All entries are upper bounds in units of 1/M. A is a short-side
   impurity bound and B is the bound after doubling that axis.
   At each scale i counts the number of long transverse sides.
   This file certifies the finite arithmetic and composition only.
   The analytic implications encoded by Rules are hypotheses. -/
namespace BoxCertificate
def M : Nat := 100000000
def Sq (a b : Nat) : Prop :=
  a < M ∧ b < M ∧ M*a*a ≤ 2*(M-a)^2*b
def Turn (a b c : Nat) : Prop :=
  a < M ∧ b < M ∧ c < M ∧ (M-c)*M^2 ≤ (M-a)^2*(M-b)

structure Row where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  g : Nat
  h : Nat

def Valid (r : Row) : Prop :=
  Sq r.a r.b ∧ Turn r.a r.b r.c ∧ Sq r.c r.d ∧ Turn r.c r.d r.e ∧
  Sq r.e r.f ∧ Turn r.e r.f r.g ∧ Sq r.g r.h
def loss (r : Row) := 8*r.b + 4*r.d + 2*r.f + r.h
def Small (r : Row) := 101 * loss r ≤ M
def Linked : Nat → List Row → Nat → Prop
  | a, [], z => a ≤ z
  | a, r :: rs, z => a ≤ r.a ∧ Valid r ∧ Linked r.h rs z

def last : Row := ⟨1210000,7501,2412680,30563,4796256,126902,9477493,548080⟩
def rows : List Row := [
  ⟨2295000,27587,4563666,114333,9023198,491847,17639306,2293470⟩,
  ⟨2293470,27550,4560641,114174,9017285,491139,17628014,2289907⟩,
  ⟨2289907,27462,4553596,113805,9003517,489492,17601718,2281623⟩,
  ⟨2281623,27259,4537218,112949,8971505,485676,17540572,2262439⟩,
  ⟨2262439,26792,4499286,110980,8897355,476903,17398896,2218410⟩,
  ⟨2218410,25736,4412214,106532,8727091,457115,17073372,2119438⟩,
  ⟨2119438,23444,4216417,96890,8343944,414373,16339782,1907325⟩,
  ⟨1907325,18904,3796461,77866,7520857,330687,14758898,1498925⟩,
  ⟨1498925,11579,2986617,47388,5928635,198594,11681528,874715⟩]

theorem finalCheck : Valid last ∧ Small last ∧ loss last = 984144 := by
  unfold Valid Small loss Sq Turn
  decide
theorem chainCheck : Linked 2295000 rows 1210000 := by
  simp only [rows, Linked, Valid, Sq, Turn]
  repeat' apply And.intro
  all_goals decide

-- k denotes side 2^k L. Pass k denotes the full log-defect bound there.
structure Rules (A B : Nat → Nat → Nat → Prop) (Pass : Nat → Prop) : Prop where
  relax : ∀ {k a b}, a ≤ b → A k 0 a → A k 0 b
  square : ∀ {k i a b}, i ≤ 3 → Sq a b → A k i a → B k i b
  turn : ∀ {k i a b c}, i < 3 → Turn a b c → A k i a → B k i b → A k (i+1) c
  next : ∀ {k h}, B k 3 h → A (k+1) 0 h
  close : ∀ {k b d f h}, 101*(8*b+4*d+2*f+h) ≤ M →
    B k 0 b → B k 1 d → B k 2 f → B k 3 h → Pass (k+1)

variable {A B : Nat → Nat → Nat → Prop} {Pass : Nat → Prop}

theorem advance (R : Rules A B Pass) {k : Nat} {r : Row}
    (v : Valid r) (start : A k 0 r.a) :
    A (k+1) 0 r.h ∧ (Small r → Pass (k+1)) := by
  obtain ⟨s0,t0,s1,t1,s2,t2,s3⟩ := v
  have b := R.square (i := 0) (by decide) s0 start
  have c := R.turn (i := 0) (by decide) t0 start b
  have d := R.square (i := 1) (by decide) s1 c
  have e := R.turn (i := 1) (by decide) t1 c d
  have f := R.square (i := 2) (by decide) s2 e
  have g := R.turn (i := 2) (by decide) t2 e f
  have h := R.square (i := 3) (by decide) s3 g
  exact ⟨R.next h, fun small => R.close small b d f h⟩

theorem iterateRows (R : Rules A B Pass) (rs : List Row) {k a z : Nat}
    (v : Linked a rs z) (start : A k 0 a) : A (k+rs.length) 0 z := by
  induction rs generalizing k a with
  | nil => exact R.relax v start
  | cons r rs ih =>
    obtain ⟨le,valid,rest⟩ := v
    have step := (advance R valid (R.relax le start)).1
    rw [List.length_cons, ← Nat.add_assoc, Nat.add_right_comm]
    exact ih rest step

theorem passTwice (R : Rules A B Pass) (start : A 0 0 1210000) : Pass 1 :=
  (advance R (r := last) finalCheck.1 start).2 finalCheck.2.1

theorem pass1024 (R : Rules A B Pass) (start : A 0 0 2295000) : Pass 10 := by
  have sm : A 9 0 1210000 := iterateRows R rows chainCheck start
  exact (advance R (r := last) finalCheck.1 sm).2 finalCheck.2.1

#print axioms finalCheck
#print axioms chainCheck
#print axioms passTwice
#print axioms pass1024

-- For invariant-sector mass at least c/d and conditional purity at
-- least p/q, total purity is at least (c/d)^2 * p/q.
theorem sectorsTwice : 9879 * 250^3 ≤ 10000 * 249^3 := by decide
theorem sectors1024 : 97705 * 1000^3 ≤ 100000 * 993^2 * 991 := by decide
#print axioms sectorsTwice
#print axioms sectors1024
end BoxCertificate
