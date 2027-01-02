import Std
-- i = intersection, p and q = the two differences, r = complement.
def pairs (x : Nat) := x*(x-1)/2
def triples (x : Nat) := x*(x-1)*(x-2)/6
def weight (i p q r : Nat) :=
  11*(p+q)*pairs r + 2*(pairs p + pairs q)*r + 14*p*q*r +
  9*(pairs p*q + pairs q*p) + 12*i*pairs r + 5*i*(p+q)*r +
  14*i*(pairs p + pairs q) + 2*i*p*q + 17*pairs i*(p+q)
def price (n : Nat) := if n == 6 then 152 else if n == 5 then 72 else if n == 4 then 24 else 0
set_option maxRecDepth 2048
theorem allPatterns :
    (List.range 3).all (fun i => (List.range 3).all (fun p =>
    (List.range 3).all (fun q => (List.range 4).all (fun r =>
       decide (price (i+p+q+r) ≤ weight i p q r))))) = true := by decide +kernel
theorem capacity :
    2 * weight 4 2 2 3 = 2048 + weight 4 2 0 0 + weight 4 0 2 0 ∧
    2048 < 7*152 + 14*72 ∧ 2048 < 8*152 + 12*72 + 24 := by decide +kernel
def w7 (a b : Nat) := 5*triples a + 3*a*pairs b
def w6 (a b : Nat) := 4*triples a + 2*a*pairs b + triples b
def p7 (d : Nat) := match d with
 | 7 => 56
 | 6 => 32
 | 5 => 14
 | _ => 0
def p6 (d : Nat) := match d with
 | 6 => 23
 | 5 => 10
 | 4 => 4
 | _ => 0
theorem splitSeven :
    (List.range 8).all (fun a => (List.range 5).all (fun b =>
     decide (p7 (a+b) ≤ w7 a b))) = true ∧
    2*w7 7 4 = 427 + w7 7 0 ∧
    427 < 7*32 + 15*14 ∧ 427 < 8*32 + 13*14 ∧
    427 < 56 + 5*32 + 16*14 := by decide +kernel
theorem splitSix :
    (List.range 7).all (fun a => (List.range 6).all (fun b =>
       decide (p6 (a+b) ≤ w6 a b ∧ (w6 a b ≤ p6 (a+b)+2 →
         (a+b = 6 → a=3 ∨ a=4) ∧ (a+b = 5 → a=0 ∨ a=3) ∧
         (a+b = 4 → a=0 ∨ a=2 ∨ a=3))))) = true ∧
    2*w6 6 5 = 340 + w6 6 0 ∧ 10*23 + 10*10 + 2*4 = 338 := by decide +kernel
theorem noFour (x y w z : Nat) (h : 10+3*x+y+w=20)
    (h₁ : 148 ≤ 90+3*x+6*y+3*w+2*z) (h₂ : z+w ≤ 2) : x=0 := by omega
#print axioms allPatterns
#print axioms capacity
#print axioms splitSeven
#print axioms splitSix
#print axioms noFour
