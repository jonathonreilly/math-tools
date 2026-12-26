import Init
/- Table 1, rows 727 and 742 of 2612.07819v1. Bit i-1 denotes position i.
   Only positive witnesses and clause counts are tested. No LRAT replay. -/
namespace Palindrome
def left727 : List Nat :=
 [27,33,47,56,76,90,101,121,134,150,158,159,172,174,187,188,193,
  203,206,222,245,261,264,274,280,293,295,309,324,333,346,351,362]
def left742 : List Nat :=
 [22,45,47,52,78,89,91,115,127,128,138,146,150,158,159,169,184,
  212,213,233,251,252,256,262,275,287,295,305,306,314,336,349,363,370]

def red (n : Nat) (L : List Nat) : Nat :=
 L.foldl (fun a i => a ||| (1 <<< (i-1)) ||| (1 <<< (n-i))) 0

def pairs (mask d : Nat) := mask &&& (mask >>> d)
def three (mask d : Nat) := pairs mask d &&& (mask >>> (2*d))
def twentyEight (mask d : Nat) :=
 let four := pairs (pairs mask d) (2*d)
 let eight := pairs four (4*d)
 let sixteen := pairs eight (8*d)
 sixteen &&& (eight >>> (16*d)) &&& (four >>> (24*d))

def checkSteps (p : Nat → Nat) : Nat → Bool
 | 0 => true
 | d+1 => (p (d+1) == 0) && checkSteps p d
def verify (n : Nat) (L : List Nat) : Bool :=
 let r := red n L
 let b := ((1 <<< n) - 1) ^^^ r
 (L.all fun i => 0 < i && i ≤ n/2) &&
 checkSteps (three r) ((n-1)/2) && checkSteps (twentyEight b) ((n-1)/27)

set_option maxRecDepth 5000
set_option maxHeartbeats 1200000
theorem w727 : verify 727 left727 = true := by
  unfold verify
  have hr : red 727 left727 = 5342330551264352922173939095294804025666355579399518406395561897892943846102605473332907881839447825857432279385596112387677566133944429510075366980371170921449624788044768727946791069114775173332268187482324992 := by decide +kernel
  simp only [hr]
  decide +kernel
theorem w742 : verify 742 left742 = true := by
  unfold verify
  have hr : red 742 left742 = 5515653090135073458609693338503181610090364762394930628425110365598143570484063519690377222505438438234790177839138799450208135388106524538224980726135508550417082649115913447690806005301303077566289877989887175557120 := by decide +kernel
  simp only [hr]
  decide +kernel
def countAP (n k : Nat) :=
 let d := (n-1)/(k-1)
 d*n-(k-1)*d*(d+1)/2
def clauses (n : Nat) := 2*(n/2) + countAP n 3 + countAP n 28
theorem counts : clauses 729 = 142701 ∧ clauses 744 = 148638 := by decide +kernel
#print axioms w727
#print axioms w742
#print axioms counts
end Palindrome
