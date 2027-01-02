"""Independent expansion of Appendix B. Inputs to Lean are integer orbit sums, not proofs of expansion."""
from collections import defaultdict
from pathlib import Path
from itertools import combinations_with_replacement
class P(dict):
    def __add__(self,t):
        r=P(self)
        for x,a in t.items():r[x]=r.get(x,0)+a
        return r
    def __sub__(self,t):return self+t*(-1)
    def __mul__(self,t):
        if isinstance(t,int):return P({x:a*t for x,a in self.items()})
        r=defaultdict(int)
        for x,a in self.items():
            if a:
                for y,b in t.items():r[x+y]+=a*b
        return P(r)
    __rmul__=__mul__
    def __pow__(self,n):
        z=P({0:1})
        for _ in range(n):z=z*self
        return z
e,r,t,s,u,v=[P({16**k:1}) for k in range(6)]
def triple(x,y,z):
    f=x+y+z
    g=x*y+y*z+x*z
    a=f**2-3*g
    p=2*f**3-9*f*g+27*x*y*z
    return a,p,p**2-2*a**3
a,p,L=triple(e,r,t)
b,q,H=triple(s,u,v)
X=e+r+t+s+u+v
Y=e+r+t-s-u-v
D=a-b
O=P()
for m,U,h,k in [(0,1,46320,1022336),(2,a+b,556192,14728896),(4,a**2+4*a*b+b**2,4132128,62462400),(5,p*(a+4*b)-q*(b+4*a),6506500,76636560)]:
    O=O+Y**(6-m)*(h*X*Y+k*D)*U
O=Y**7*(O+Y**3*(755664*Y**2*(p+q)+26970944*D*(p-q))+25309284*Y**2*(L-H)+40401504*(L*(a+7*b)-H*(b+7*a)))
X=4*e-r-t+4*s-u-v
Y=2*e+r+t-2*s-u-v
A=r+t+u+v
B=t-r+u-v
C=r-t+u-v
D=u+v-r-t
T=243*A**10*(49868*Y**3*(A*D+11*B*C)+36361*Y*A**2*(A*D-B*C)+5509*Y**2*A**3+2010*X*A**4)
def collect(poly):
    out=defaultdict(int)
    for code,f in poly.items():
        z=tuple((code//16**i)%16 for i in range(6))
        assert sum(z)==15
        group=tuple(sorted((tuple(sorted(z[:3])),tuple(sorted(z[3:])))))
        out[group]+=f
    return out
o,t=map(collect,(O,T))
keys=sorted(set(o)|set(t))
rows=[]
for k in keys:
    (a,b,z),(c,d,w)=k
    rows.append((15-z-w,min(w+a+b,15-w-a-b),o[k],t[k]))
print('orbits, nonzero unknowns, uncancelled',len(keys),sum(i>7 and x!=0 for i,j,x,y in rows),sum(i>7 and x+y!=0 for i,j,x,y in rows))
print('individual constants',*[sum(z[l]*3**(15-z[0]-z[1]) for z in rows if z[0]<=7) for l in [2,3]])
C=sum((x+y)*3**(15-i-j) for i,j,x,y in rows if i<=7)
A=sum(abs(x+y)*3**15 for i,j,x,y in rows if 0<i<=7)
B=sum(abs(x+y)*3**(15-i) for i,j,x,y in rows if i<=7)
print('constant linear quadratic',C,A,B,'threshold',-C/(A+B))
Path("work/orbits.tsv").write_text('\n'.join(' '.join(map(str,k[0]+k[1]+(o[k],t[k]))) for k in keys)+'\n')
