import Init
set_option maxHeartbeats 1200000
set_option maxRecDepth 4096

-- Signed expansion in the first row of a square matrix.
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | _ + 1, [] => 0
  | n + 1, r :: rs =>
    (List.range (n+1)).foldl (fun s j =>
      s + (if j % 2 == 0 then 1 else -1) * r[j]! *
        det n (rs.map (fun a => a.eraseIdx j))) 0

theorem jetDet : det 5 [[-1,-2,-2,-2,-2],[8,6,4,2,0],[-12,-6,-2,0,0],
    [8,2,0,0,0],[-25,-10,-2,2,4]] = 16 := by decide +kernel

-- Moment matrix at p=3, r=3. Build factorials and inverse powers
-- simultaneously, working mod 3^14 only AFTER the factorial division.
def modulus : Nat := 3^14
def inv8 : Nat := (7*modulus+1)/8
theorem invOK : (8*inv8)%modulus = 1 := by decide +kernel

def rowAt (n : Nat) : List Int :=
  let (_, _, _, _, a, b, c) := (List.range n).foldl (fun (f,g,h,w,a,b,c) k =>
    let u := (g*h / (f^5) * w) % modulus
    (f*(k+1), g*(2*k+1)*(2*k+2), h*(3*k+1)*(3*k+2)*(3*k+3),
      (w*inv8)%modulus, a+u, b+k*u, c+k*k*u))
    ((1,1,1,1,0,0,0) : Nat × Nat × Nat × Nat × Nat × Nat × Nat)
  [Int.ofNat (a%modulus), Int.ofNat (b%modulus), Int.ofNat (c%modulus)]

def cm := [rowAt 27,rowAt 54,rowAt 81]
def minors (m : List (List Int)) := (List.range 3).flatMap fun i =>
  (List.range 3).map fun j => det 2 ((m.eraseIdx i).map (fun r => r.eraseIdx j))
theorem momentDet : (det 3 cm) % (3^13) = 0 ∧ (det 3 cm) % (3^14) ≠ 0 := by decide +kernel
theorem momentCofactors : (minors cm).all (fun x => x % (3^4) == 0) = true ∧
    (minors cm).any (fun x => x % (3^5) != 0) = true := by decide +kernel
#print axioms jetDet
#print axioms invOK
#print axioms momentDet
#print axioms momentCofactors
