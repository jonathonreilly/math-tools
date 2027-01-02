"""Build right-inverse witnesses for the two residue matrices."""
from pathlib import Path
from ast import literal_eval
import re

def inverse_columns(A):
    n=len(A)
    M=[row+[int(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        k=next(k for k in range(i,n) if M[k][i])
        M[k],M[i]=M[i],M[k]
        r=pow(M[i][i],-1,1009)
        M[i]=[v*r%1009 for v in M[i]]
        for j in range(n):
            if i!=j:M[j]=[(x-M[j][i]*y)%1009 for x,y in zip(M[j],M[i])]
    return list(zip(*(row[n:] for row in M)))

data=Path("work/IXZ-matrices.txt").read_text()
source="""import Init

/- Row 17, section 4. Verify right inverses of two residue matrices.
   IXZ.py builds the matrices from the Hamiltonian. That step is outside Lean. -/
namespace IXZ
set_option maxRecDepth 4000
set_option maxHeartbeats 2000000

def dot : List Nat → List Nat → Nat
  | x::xs, y::ys => x*y + dot xs ys
  | _, _ => 0

def check (n : Nat) (rows cols : List (List Nat)) : Bool :=
  rows.length == n && cols.length == n &&
  rows.all (fun r => r.length == n) && cols.all (fun c => c.length == n) &&
  rows.zipIdx.all fun (r, i) =>
    cols.zipIdx.all fun (c, j) => dot r c % 1009 == (if i == j then 1 else 0)

"""+data
for name,M in re.findall(r'def (\w+) : List \(List Nat\) :=\n  (\[.*?\n  \])',data,flags=re.S):
    inverse=inverse_columns(literal_eval(M))
    source+='\ndef '+name+'Columns : List (List Nat) :=\n  [\n    '+',\n    '.join(str(list(col)) for col in inverse)+'\n  ]\n'
source+="""
theorem fullRank : check 13 jacobian jacobianColumns = true := by decide +kernel
theorem newSite : check 7 extension extensionColumns = true := by decide +kernel
theorem denominator : (2373360 * """+str(pow(2373360,-1,1009))+""") % 1009 = 1 := by decide +kernel
#print axioms fullRank
#print axioms newSite
#print axioms denominator
end IXZ
"""
Path("work/IXZ.lean").write_text(source)
