import Init

/- The lists transcribe Table 1 on p. 3. Position i corresponds to bit i-1.
   The tests below are on bit masks. No external decision procedure. -/
set_option maxHeartbeats 1500000
set_option maxRecDepth 4096

def mirrorMask (n : Nat) (xs : List Nat) : Nat :=
  xs.foldl (fun z i => Nat.lor z (Nat.lor (Nat.shiftLeft 1 (Nat.sub i 1)) (Nat.shiftLeft 1 (Nat.sub n i)))) 0

def red809 := mirrorMask 809 [23,44,73,87,91,98,103,120,143,160,172,185,186,189,197,203,214,226,230,236,259,261,265,290,302,306,313,323,335,348,360,363,388,389,393]
def red820 := mirrorMask 820 [14,16,17,34,50,65,67,72,75,103,108,109,124,137,154,161,169,180,188,195,212,225,246,256,261,283,299,307,314,328,335,336,348,369,391,393,399,406]

def starts3 (x d : Nat) := Nat.land x (Nat.land (Nat.shiftRight x d) (Nat.shiftRight x (Nat.mul 2 d)))
def starts29 (x d : Nat) :=
  let b := Nat.land x (Nat.shiftRight x d)
  let c := Nat.land b (Nat.shiftRight b (Nat.mul 2 d))
  let e := Nat.land c (Nat.shiftRight c (Nat.mul 4 d))
  let f := Nat.land e (Nat.shiftRight e (Nat.mul 8 d))
  Nat.land f (Nat.land (Nat.shiftRight e (Nat.mul 16 d)) (Nat.land (Nat.shiftRight c (Nat.mul 24 d)) (Nat.shiftRight x (Nat.mul 28 d))))
def clean (test : Nat → Nat → Nat) (x offset : Nat) : Nat → Bool
  | 0 => true
  | d+1 => (test x (Nat.succ (Nat.add offset d)) == 0) && clean test x offset d

theorem odd3_0 : clean starts3 red809 0 40 = true := by decide +kernel
theorem odd3_40 : clean starts3 red809 40 40 = true := by decide +kernel
theorem odd3_80 : clean starts3 red809 80 40 = true := by decide +kernel
theorem odd3_120 : clean starts3 red809 120 40 = true := by decide +kernel
theorem odd3_160 : clean starts3 red809 160 40 = true := by decide +kernel
theorem odd3_200 : clean starts3 red809 200 40 = true := by decide +kernel
theorem odd3_240 : clean starts3 red809 240 40 = true := by decide +kernel
theorem odd3_280 : clean starts3 red809 280 40 = true := by decide +kernel
theorem odd3_320 : clean starts3 red809 320 40 = true := by decide +kernel
theorem odd3_360 : clean starts3 red809 360 40 = true := by decide +kernel
theorem odd3_400 : clean starts3 red809 400 4 = true := by decide +kernel
theorem odd29_0 : clean starts29 (((1 <<< 809) - 1) ^^^ red809) 0 28 = true := by decide +kernel

theorem oddWitness :
  clean starts3 red809 0 40 = true ∧
  clean starts3 red809 40 40 = true ∧
  clean starts3 red809 80 40 = true ∧
  clean starts3 red809 120 40 = true ∧
  clean starts3 red809 160 40 = true ∧
  clean starts3 red809 200 40 = true ∧
  clean starts3 red809 240 40 = true ∧
  clean starts3 red809 280 40 = true ∧
  clean starts3 red809 320 40 = true ∧
  clean starts3 red809 360 40 = true ∧
  clean starts3 red809 400 4 = true ∧
  clean starts29 (((1 <<< 809) - 1) ^^^ red809) 0 28 = true :=
  ⟨odd3_0, odd3_40, odd3_80, odd3_120, odd3_160, odd3_200, odd3_240, odd3_280, odd3_320, odd3_360, odd3_400, odd29_0⟩
#print axioms oddWitness

theorem even3_0 : clean starts3 red820 0 40 = true := by decide +kernel
theorem even3_40 : clean starts3 red820 40 40 = true := by decide +kernel
theorem even3_80 : clean starts3 red820 80 40 = true := by decide +kernel
theorem even3_120 : clean starts3 red820 120 40 = true := by decide +kernel
theorem even3_160 : clean starts3 red820 160 40 = true := by decide +kernel
theorem even3_200 : clean starts3 red820 200 40 = true := by decide +kernel
theorem even3_240 : clean starts3 red820 240 40 = true := by decide +kernel
theorem even3_280 : clean starts3 red820 280 40 = true := by decide +kernel
theorem even3_320 : clean starts3 red820 320 40 = true := by decide +kernel
theorem even3_360 : clean starts3 red820 360 40 = true := by decide +kernel
theorem even3_400 : clean starts3 red820 400 9 = true := by decide +kernel
theorem even29_0 : clean starts29 (((1 <<< 820) - 1) ^^^ red820) 0 29 = true := by decide +kernel

theorem evenWitness :
  clean starts3 red820 0 40 = true ∧
  clean starts3 red820 40 40 = true ∧
  clean starts3 red820 80 40 = true ∧
  clean starts3 red820 120 40 = true ∧
  clean starts3 red820 160 40 = true ∧
  clean starts3 red820 200 40 = true ∧
  clean starts3 red820 240 40 = true ∧
  clean starts3 red820 280 40 = true ∧
  clean starts3 red820 320 40 = true ∧
  clean starts3 red820 360 40 = true ∧
  clean starts3 red820 400 9 = true ∧
  clean starts29 (((1 <<< 820) - 1) ^^^ red820) 0 29 = true :=
  ⟨even3_0, even3_40, even3_80, even3_120, even3_160, even3_200, even3_240, even3_280, even3_320, even3_360, even3_400, even29_0⟩
#print axioms evenWitness

