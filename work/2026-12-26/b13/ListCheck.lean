-- Codex, source 2612.08021v1 section 4, computed from the typeset table.
-- No external packages. All costs and potentials scaled by 10000.
-- State: counts of opposing objects before each marker and item of a,
-- preference for a (1) or tie (0), then a's and b's bits.
structure Row where
  h1 : Nat
  h2 : Nat
  hx : Nat
  pref : Nat
  a : Nat
  b : Nat
  pot : Nat

def states : List Row := [
  ⟨0, 0, 0, 1, 0, 0, 3⟩,
  ⟨0, 0, 0, 1, 0, 1, 0⟩,
  ⟨0, 0, 0, 1, 1, 0, 3⟩,
  ⟨0, 0, 0, 1, 1, 1, 0⟩,
  ⟨0, 3, 3, 0, 0, 0, 22497⟩,
  ⟨0, 3, 3, 0, 0, 1, 22494⟩,
  ⟨0, 3, 3, 0, 1, 0, 21707⟩,
  ⟨0, 3, 3, 0, 1, 1, 21713⟩,
  ⟨0, 0, 3, 1, 0, 0, 21605⟩,
  ⟨0, 0, 3, 1, 0, 1, 21602⟩,
  ⟨0, 0, 3, 1, 1, 0, 20003⟩,
  ⟨0, 0, 3, 1, 1, 1, 20000⟩,
  ⟨0, 0, 3, 0, 0, 0, 21606⟩,
  ⟨0, 0, 3, 0, 0, 1, 21610⟩,
  ⟨0, 1, 1, 1, 0, 0, 19106⟩,
  ⟨0, 1, 1, 1, 0, 1, 21595⟩,
  ⟨0, 1, 1, 1, 1, 0, 19566⟩,
  ⟨0, 1, 1, 1, 1, 1, 22028⟩,
  ⟨0, 1, 1, 0, 0, 0, 37555⟩,
  ⟨0, 1, 1, 0, 0, 1, 38048⟩,
  ⟨0, 1, 1, 0, 1, 0, 39514⟩,
  ⟨0, 1, 1, 0, 1, 1, 40169⟩,
  ⟨0, 2, 2, 1, 0, 0, 21481⟩,
  ⟨0, 2, 2, 1, 1, 0, 21968⟩,
  ⟨0, 2, 2, 0, 0, 0, 38151⟩,
  ⟨0, 2, 2, 0, 0, 1, 50121⟩,
  ⟨0, 2, 2, 0, 1, 0, 40297⟩,
  ⟨0, 2, 2, 0, 1, 1, 44772⟩,
  ⟨0, 0, 1, 1, 0, 0, 19642⟩,
  ⟨0, 0, 1, 1, 0, 1, 22118⟩,
  ⟨0, 0, 1, 1, 1, 0, 31756⟩,
  ⟨0, 0, 1, 1, 1, 1, 33225⟩,
  ⟨0, 0, 1, 0, 0, 0, 39426⟩,
  ⟨0, 0, 1, 0, 0, 1, 40076⟩,
  ⟨0, 0, 2, 1, 0, 0, 22055⟩,
  ⟨0, 0, 2, 1, 0, 1, 28080⟩,
  ⟨0, 0, 2, 1, 1, 0, 37836⟩,
  ⟨0, 0, 2, 1, 1, 1, 55666⟩,
  ⟨0, 0, 2, 0, 0, 0, 40205⟩,
  ⟨0, 0, 2, 0, 0, 1, 41659⟩,
  ⟨0, 1, 3, 1, 1, 0, 22887⟩,
  ⟨0, 1, 3, 1, 1, 1, 23247⟩,
  ⟨0, 1, 3, 0, 1, 0, 22887⟩,
  ⟨0, 1, 3, 0, 1, 1, 23247⟩,
  ⟨0, 2, 3, 1, 1, 0, 23241⟩,
  ⟨0, 2, 3, 0, 1, 0, 23241⟩,
  ⟨0, 2, 3, 0, 1, 1, 26198⟩,
  ⟨0, 1, 2, 1, 1, 1, 26515⟩,
  ⟨0, 1, 2, 0, 1, 1, 55011⟩
]

def matchesRow (x y : Row) : Bool :=
  x.h1 == y.h1 && x.h2 == y.h2 && x.hx == y.hx &&
  x.pref == y.pref && x.a == y.a && x.b == y.b

def lookupPot (x : Row) : Option Nat :=
  (states.find? (matchesRow x)).map Row.pot

def beforeCount (r : Row) (j : Nat) : Nat :=
  (if r.h1 < j then 1 else 0) + (if r.h2 < j then 1 else 0) +
  (if r.hx < j then 1 else 0)

-- If b was requested, change viewpoint before moving its three objects.
-- An opponent preference becomes tied. All other cases now prefer the requester.
def checkRequest (r : Row) (askB : Bool) : Bool :=
  let h := if askB then beforeCount r 1 else r.h1
  let m := if askB then beforeCount r 2 else r.h2
  let x := if askB then beforeCount r 3 else r.hx
  let bit := if askB then r.b else r.a
  let other := if askB then r.a else r.b
  let inc := if askB then r.pref else 0
  let value := fun (newX newM newBit : Nat) =>
    let target : Row := ⟨0,newM,newX,1-inc,newBit,other,0⟩
    let units := if x == 3 then (if newX == 3 then 1 else 2) else 0
    (lookupPot target).map (fun p => 10000 * units + p)
  let triple := if bit == 0 then
      [(1602,value x h 1),(7506,value h h 0),(892,value m h 1)]
    else
      [(779,value h 0 0),(7753,value h h 0),(1468,value m 0 0)]
  triple.all (fun p => p.2.isSome) &&
    (triple.map Prod.fst).sum == 10000 &&
    (triple.map (fun p => p.1 * p.2.getD 0)).sum <= 10000 * (r.pot + 32297 * inc)

set_option maxRecDepth 4096
set_option maxHeartbeats 7000000
theorem initial : lookupPot ⟨0,0,0,1,1,1,0⟩ = some 0 := by decide +kernel
theorem count : states.length = 49 := by decide +kernel
theorem localCertificate :
    states.all (fun r => checkRequest r false && checkRequest r true) = true := by
  decide +kernel
#print axioms initial
#print axioms count
#print axioms localCertificate
