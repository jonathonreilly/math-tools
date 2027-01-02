"""Row 17, (1) and sections 3-4. Sparse polynomial arithmetic over Z.
Truncate to the first jet for the full Jacobian. For the 3-parameter
extension retain every term and check that degree > 2 cancels."""
from pathlib import Path
from fractions import Fraction
from math import comb
from hashlib import sha256

class P(dict):
    order = None
    def __init__(self, x=0):
        super().__init__(({():x} if x else {}) if isinstance(x,int) else {k:v for k,v in x.items() if v})
    def __add__(self, other):
        ans=P(self)
        for k,v in P(other).items():
            ans[k]=ans.get(k,0)+v
        return P(ans)
    __radd__=__add__
    def __neg__(self):
        return P({k:-v for k,v in self.items()})
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return (-self)+b
    def __mul__(self,b):
        out={}
        for k,x in self.items():
            for j,y in P(b).items():
                if self.order is not None and len(k)+len(j)>self.order:continue
                i=tuple(sorted(k+j))
                out[i]=out.get(i,0)+x*y
        return P(out)
    __rmul__=__mul__
    def c(self,*k):return self.get(tuple(k),0)

def construct(extension=False):
    P.order=None if extension else 1
    base_d = [71,187,27,160]
    base_e = [55,191,28]
    a,b=[137,124,104,115],[33,25,83]
    left,right=[0,8,140,23],[60,6,192,0]
    def var(i):
        return P({(i,):1}) if not extension or i<3 else P()
    d=[x+var(3*i) for i,x in enumerate(base_d)]
    e=[x+var(3*i+2)-var(3*i)-var(3*i+3) for i,x in enumerate(base_e)]
    # Assemble H by its matrix entries, with bit i as site i+1.
    def entry(row,col):
        changed=row^col
        occ=[(col>>i)&1 for i in range(4)]
        if not changed:
            return sum(occ[i]*d[i] for i in range(4))+sum(occ[i]*occ[i+1]*e[i] for i in range(3))
        if changed in (3,6,12):return P(b[(3,6,12).index(changed)])
        if changed.bit_count()!=1:return P()
        target=changed.bit_length()-1
        amp=P(a[target])
        if target>0:
            i=target-1
            amp+=occ[i]*(right[i]-b[i]*var(3*i+1))
        if target<3:
            i=target+1
            amp+=occ[i]*(left[i]+b[i-1]*var(3*i+1))
        return amp
    H=[[entry(r,c) for c in range(16)] for r in range(16)]
    assert H==list(map(list,zip(*H)))
    def act(vector):
        return [sum((h*x for h,x in zip(row,vector) if h and x),P()) for row in H]
    powers=[[P(int(i==0)) for i in range(16)]]
    for step in range(4):
        powers.append(act(powers[-1]))
    q={}; twins={}
    for mask in range(1,16):
        m=1 if mask in (1,2,4,8,3,6,12) else 2
        known=powers[m][mask]
        assert len(known)==1 and known.c()
        q[mask]=(m+2)*powers[m+1][mask]*powers[m+1][mask]-2*(m+1)*known*powers[m+2][mask]
        twins[mask]=[-2*(m+1)*known.c()*comb(m+2,3)*powers[m-1][mask^endpoint].c() for endpoint in (1,8)]
    return q,twins

def determinant(A):
    # Fraction-free elimination on the integers.
    M=[r[:] for r in A]
    sign=1
    previous=1
    for i in range(len(M)-1):
        if not M[i][i]:
            alt=next((k for k in range(i+1,len(M)) if M[k][i]),None)
            if alt is None:return 0
            sign=-sign; M[alt],M[i]=M[i],M[alt]
        for r in range(i+1,len(M)):
            for c in range(i+1,len(M)):
                num=M[i][i]*M[r][c]-M[r][i]*M[i][c]
                M[r][c],rem=divmod(num,previous)
                assert not rem
        previous=M[i][i]
    return sign*M[-1][-1]

def check():
    paper=Path('work/17-raw/source')
    print('PDF SHA256',sha256(paper.read_bytes()).hexdigest())
    q,v=construct()
    A=[[q[k].c(j) for j in range(11)]+v[k] for k in range(1,14)]
    det=determinant(A)
    print('13 by 13',det, 'residue',det%1009)
    s,both=construct(True)
    assert both==v
    assert all(max(map(len,p))<=2 for p in s.values())
    assert max(map(len,s[2]))==1
    coeff=[s[2].c(i) for i in range(3)]
    print('eliminating row',coeff)
    # Homogeneous integer change x = l3 X, u = l3 U, z = -l1 X-l2 U.
    subs=[P({(0,):coeff[2]}),P({(1,):coeff[2]}),P({(0,):-coeff[0],(1,):-coeff[1]})]
    def change(row):
        out=P()
        for key,val in row.items():
            p=P(val)
            for index in key:p*=subs[index]
            out+=p
        return out
    B=[]
    for i in (1,3,5,7,9,11,8):
        p=change(s[i])
        B.append([p.c(0),p.c(1),p.c(0,0),p.c(1,1),p.c(0,1)]+v[i])
    # Remove the l3^8 column scaling to compare to the reported minor.
    second=Fraction(determinant(B),coeff[2]**8)
    residue=second.numerator*pow(second.denominator,-1,1009)%1009
    print('7 by 7',second,'residue',residue)
    assert det%1009==937 and coeff==[-2242416,342975072,-2373360] and residue==971
    for j in range(5):
        scale=pow(coeff[2],-1 if j<2 else -2,1009)
        for row in B: row[j]=row[j]*scale%1009
    out=[]
    for name,mat in [('jacobian',A),('extension',B)]:
        out.append('def '+name+' : List (List Nat) :=\n  [\n    '+',\n    '.join(str([z%1009 for z in row]) for row in mat)+'\n  ]')
    Path('work/IXZ-matrices.txt').write_text('\n\n'.join(out)+'\n')
if __name__=='__main__': check()
