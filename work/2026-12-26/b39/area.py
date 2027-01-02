"""Independently convert the printed ansatz to scaled integer Bernstein arrays.
No upstream code. Output is input data to a separate checker, not a proof."""
from math import comb, lcm
from pathlib import Path
from sympy import QQ, Poly, symbols, cancel, diff, expand
t,v=symbols('t v')
w=1-t
z=1-v
s=t/w
r=v/(w*z)
q=1+s**2
scale=10**6
def tensor(rows):
    return expand(sum(comb(2,i)*comb(2,j)*t**i*w**(2-i)*v**j*z**(2-j)*a
        for i,row in enumerate(rows) for j,a in enumerate(row))/scale)
F=tensor([[118164,32537,3324],[-101940,-42450,-14303],[80893,36823,22389]])
H=tensor([[21629,-20144,54],[-70559,-24231,3647],[104679,55469,41007]])
W=tensor([[-1845060,-1971983,-1688218],[-1252527,-1142356,-1151109],[-612929,-715535,-703357]])
B=862478*QQ.to_sympy(QQ(1,scale))+t*W
S=B/w**2
f=t*z*(z*F+QQ.to_sympy(QQ(2088,scale)))
h=r**2*f+s*H/w
delta=QQ.to_sympy(QQ(10257,2000000))
def du(p):return t*w*diff(p,t)-t*v*z*diff(p,v)
def dr(p):return w*z**2*diff(p,v)
# Use directional derivative along gradient in the frame with Hessian deviation zero.
def g(p):return cancel(r*du(p)-q*dr(p))
a=cancel(2*f+r*dr(f))
b=cancel(r*(g(f)+dr(h)))
c=cancel(r*g(h)-2*q*h-r**2*(1+3*s**2)*f+(1-s**2)*(1-S)-delta*q)
l=g(S)
k=cancel(dr(S))
# determinant rank-one update, avoiding products of two gradient penalties
A=cancel((8*B*a-w**2*k**2)/(t*z))
D=cancel(w**4*z/t*(8*B*(a*c-b**2/4)-w**2*(a*l**2-b*l*k+c*k**2)))
def coeffs(poly,name):
    p=Poly(poly,t,v,domain=QQ)
    m,n=p.degree_list()
    assert (m,n)=={'A':(5,6),'B':(3,2),'D':(12,13)}[name]
    # Homogenize the two power bases by independent binomial convolution.
    grid=[[0]*(n+1) for _ in range(m+1)]
    for (i,j),coef in p.terms():
        for u in range(i,m+1):
            for y in range(j,n+1):
                grid[u][y]+=coef*comb(m-i,u-i)*comb(n-j,y-j)
    for u,row in enumerate(grid):
        for y in range(n+1):
            row[y]=row[y]/(comb(m,u)*comb(n,y))
    den=lcm(*(int(c.q) for row in grid for c in row))
    data=[[int(a*den) for a in row] for row in grid]
    print(name,m,n,den,'max bits',max(abs(a).bit_length() for row in data for a in row),flush=True)
    Path('work/net'+name+'.txt').write_text(str(den)+'\n'+'\n'.join(' '.join(map(str,row)) for row in data)+'\n')
for name,poly in [('B',B),('A',A),('D',D)]:coeffs(poly,name)
