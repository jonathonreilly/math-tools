-- Arithmetic subclaims only. Nats suffice, with geometric factors cleared.
def vs : List Nat := [18,22,28,30,36,40,42,46,52,58,60,66,70,72,78,82]
def asizes : List Nat := [1,2,6,12,12,16,24,32,72,96,144,192,192,384,1152,2304]
def cover (s slack : Nat) : List Nat → Bool
 | [] => true
 | w::ws => (w+1 ≤ s+slack) && cover (s+w-1) slack ws
def ordinary (s : Nat) : List Nat → Bool
 | [] => true
 | p::ps => (p ≤ s) && ordinary (s*p) ps
def ratios : List Nat → Bool
 | x::y::xs => (3*y < 4*x && x < y && y ≤ x+6) && ratios (y::xs)
 | _ => true
def bstart := [1,4,10] ++ vs ++ [40] ++ vs.map (4*·) ++ vs.map (10*·) ++ vs.map (40*·)
theorem ordered_blocks :
    cover 0 8 asizes ∧ cover 17 0 (asizes.drop 4) ∧
    cover 0 8 bstart ∧ cover 29 0 (bstart.drop 4) ∧
    vs.sum = 800 ∧ ratios vs ∧
    15 * (vs.map (·+1)).prod > 22 * vs.prod := by decide +kernel
theorem start_products :
    (16*7*13*547*1093*398581*797161 : Nat)*8^2 =
      2*(9^3-1)*(9^7-1)*(9^13-1) ∧
    (20*29*73*16493*53*4795973261 : Nat)*10^2 =
      2*(9^3+1)*(9^7+1)*(9^13+1) ∧
    (12*11*11*23*3851*1597*363889 : Nat)*2^2 =
      6*(3^5-1)*(3^11-1)*(3^19-1) ∧
    (24*61*67*661*2851*101917 : Nat)*4^2 =
      6*(3^5+1)*(3^11+1)*(3^19+1) ∧
    ordinary 16 [7,13,547,1093,398581,797161] ∧
    ordinary (20*29) [73,16493,53,4795973261] ∧
    ordinary 12 [11,11,23,3851,1597,363889] ∧
    ordinary (24*61) [67,661,2851,101917] ∧
    29 ≤ (1+2+4+5+10+20 : Nat)+1 ∧ 61 ≤ (1+2+3+4+6+8+12+24 : Nat)+1 := by decide +kernel
#print axioms ordered_blocks
#print axioms start_products
