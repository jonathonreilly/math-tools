"""Generate a kernel calculation for a factor-list certificate. Run with python3 -I."""
from pathlib import Path
import json,hashlib
base = Path("work")
raw=(base/"relation"/"witness.json").read_bytes()
assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()=="7b9b04ac86d1301228c1c871af84d5cbb093f7c2"
data=json.loads(raw)['relation']
assert len(data)==849
d=3**11
def factors(x):
    out=[]
    i=2
    while i*i<=x:
        while x%i==0:
            out.append(i)
            x//=i
        i+=1
    if x>1:out.append(x)
    return out
items=[]
for row in data:
    b=row['b']
    e=int(row['e'])
    assert 0<2*b<d and b%3 and e!=0
    items.append((b,e,[factors(x) for x in (d-b,b,2*d+b,2*d-b,3*d-b,d+b)]))
atoms=sorted({a for b,e,fs in items for f in fs for a in f})
assert len(atoms)<1024 and max(atoms)<65536
table=sum(x<<(16*i) for i,x in enumerate(atoms))
def pack(f):
    r=0
    for p in f:r=1024*r+atoms.index(p)+1
    return r
def leaves(items):
    if isinstance(items[0],str) and len(items)==1:return items[0]
    if len(items)==1:
        b,e,fs=items[0]
        return '(.leaf %s %d %d %s)' % ('true' if e>0 else 'false', b,abs(e),' '.join(map(str,map(pack,fs))))
    m=len(items)//2
    return '(.node\n'+leaves(items[:m])+'\n'+leaves(items[m:])+')'
lean="""-- A factor digit j in base 1024 denotes entry j-1 of the 16-bit dictionary.
-- Each radix 2^512 place in the weights counts one such digit.
set_option Elab.async false
set_option shiftLeft.threshold 300000
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Balance
def dict : Nat := DICTIONARY
def decode (n : Nat) : Nat := ((dict >>> (16 * (n%1024-1))) % 65536)
def product : Nat → Nat → Nat
  | 0, n => if n == 0 then 1 else 0
  | k+1, n => if n == 0 then 1 else
      if n%1024 == 0 then 0 else decode n * product k (n/1024)
def code : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, n => if n == 0 then 0 else
      (1 <<< (512*(n%1024-1))) + code k (n/1024)
inductive Tree
  | leaf (positive : Bool) (b weight a t u v w z : Nat)
  | node (l r : Tree)
def valid : Tree → Bool
  | .node l r => valid l && valid r
  | .leaf _ b _ a t u v w z =>
    let d := 3^11
    0 < b && 2*b < d && b%3 != 0 &&
    product 20 a == d-b && product 20 t == b &&
    product 20 u == 2*d+b && product 20 v == 2*d-b &&
    product 20 w == 3*d-b && product 20 z == d+b
def total (side : Bool) : Tree → Nat
  | .node l r => total side l + total side r
  | .leaf pos _ e _ _ _ _ _ _ => if side == pos then e else 0
def mass (second side : Bool) : Tree → Nat
  | .node l r => mass second side l + mass second side r
  | .leaf pos _ e a t u v w z =>
    e * (if second then
      if side == pos then code 20 u + code 20 v else code 20 w + code 20 z
    else if side == pos then code 20 a else code 20 t)
CHUNKS
def sample : Tree :=
TREE
theorem join {l r : Tree} (a : valid l = true) (b : valid r = true) : valid (.node l r) = true := by
  rw [valid, a, b]
  rfl
VALID
theorem factorizations : valid sample = true := JOIN
theorem positive : total false sample < total true sample := by decide +kernel
theorem width : 40 * (total false sample + total true sample) < 2^512 := by decide +kernel
theorem addMass {s t : Bool} {l r : Tree} {x y : Nat} (a : mass s t l = x) (b : mass s t r = y) :
    mass s t (.node l r) = x+y := by rw [mass, a, b]
MASSES
#print axioms factorizations
#print axioms positive
#print axioms width
#print axioms first
#print axioms second
end Balance
"""
blocks={f"part{i}":leaves(items[i:i+12]) for i in range(0,len(items),12)}
chunks="\n".join(f"def {k} : Tree := {v}" for k,v in blocks.items())
proofs="\n".join(f"theorem v{k} : valid {k} = true := by decide +kernel" for k in blocks)
def grouped(seq):
    return leaves([leaves(seq[i:i+8]) for i in range(0,len(seq),8)])
lean=lean.replace("VALID",proofs).replace("JOIN",grouped(["v"+k for k in blocks]).replace(".node","join"))
result=[]
for family,switch in enumerate(["false","true"]):
    sums=[]
    for way,side in enumerate(["false","true"]):
        names=[]
        proofnames=[]
        for i in range(0,len(items),96):
            name=leaves(list(blocks)[i//12:i//12+8])
            counts={}
            for b,e,fs in items[i:i+96]:
                pos=(e>0)==bool(way)
                for idx in (([2,3] if pos else [4,5]) if family else ([0] if pos else [1])):
                    for prime in fs[idx]:
                        j=atoms.index(prime)
                        counts[j]=counts.get(j,0)+abs(e)
            digits=hex(sum(b<<(512*a) for a,b in counts.items()))
            key=f"m{family}{way}x{i}"
            result.append(f'def {key} : Nat := {digits}')
            result.append(f'theorem h{key} : mass {switch} {side} {name} = {key} := by decide +kernel')
            names.append(key)
            proofnames.append('h'+key)
        total=f'sum{family}{way}'
        result.append(f'def {total} : Nat := '+leaves(names).replace('.node','Nat.add'))
        result.append(f'theorem h{total} : mass {switch} {side} sample = {total} := '+leaves(proofnames).replace('.node','addMass'))
        sums.append(total)
    x,y=sums
    key=["first","second"][family]
    result.append(f'theorem {key} : mass {switch} false sample = mass {switch} true sample := Eq.trans h{x} (Eq.trans (show {x} = {y} by decide +kernel) h{y}.symm)')
lean=lean.replace("MASSES","\n".join(result))
(base/"Balance.lean").write_text(lean.replace("DICTIONARY",str(table)).replace("CHUNKS",chunks).replace("TREE",grouped(list(blocks))))
