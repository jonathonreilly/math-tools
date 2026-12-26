import Init
set_option maxRecDepth 6000
set_option maxHeartbeats 1200000

-- Choose one letter, then recurse only on letters to its right.
def pickAfter (ok : Nat → List Nat → Bool) : List Nat → Bool
  | [] => false
  | x :: xs => ok x xs || pickAfter ok xs

-- In position order a,b,c,d,e,f, the rank word 325614 means e<b<a<f<c<d.
def has325614 : List Nat → Bool :=
  pickAfter fun a r => pickAfter (fun b s => b < a &&
    pickAfter (fun c t => a < c &&
      pickAfter (fun d u => c < d &&
        pickAfter (fun e v => e < b &&
          v.any (fun f => a < f && f < c)) u) t) s) r

def baseWord : List Nat := [5,2,9,7,4,1,11,3,12,6,14,15,8,13]
def insertTen (k : Nat) := baseWord.take k ++ [10] ++ baseWord.drop k

theorem blocked : has325614 baseWord = false ∧
    ((List.range 15).all fun k => has325614 (insertTen k)) = true := by
  decide +kernel

#print axioms blocked
