"""Read only the Appendix A sign data. Build every row and compare all pairs using exact integer operations."""
from pathlib import Path
from itertools import product
from math import prod
import hashlib,re
text=Path('work/h12/txt').read_text().split('Appendix A. Defining data\n')[1]
a1,a2=text.split('Table A2. Blocks and frames of the bordered constructions.\n')
a2=a2.split('Table A3. Feasible supports')[0]
def decode(w,n):
    assert re.fullmatch('[0-9A-F]+',w) and len(w)==(n+3)//4
    bits=bin(int(w,16))[2:].zfill(4*len(w))
    assert '1' not in bits[n:]
    return [1-2*int(c) for c in bits[:n]]
def group(shape):
    return list(product(*(range(m) for m in shape)))
def array(shape,A):
    pts=group(shape)
    idx={x:j for j,x in enumerate(pts)}
    m=len(pts)
    for f,pat in enumerate(((1,2,3,4),(-2,1,4,-3),(-3,-4,1,2),(-4,3,-2,1))):
        for x in pts:
            diff=[]; plus=[]; neg=[]
            for y in pts:
                diff.append(idx[tuple((b-a)%k for a,b,k in zip(x,y,shape))])
                plus.append(idx[tuple((b+a)%k for a,b,k in zip(x,y,shape))])
                neg.append(idx[tuple((-b-a)%k for a,b,k in zip(x,y,shape))])
            row=[]
            for j,s in enumerate(pat):
                # On the diagonal y-x. First row/column -(x+y). Other entries x+y.
                indices=diff if f==j else neg if f*j==0 else plus
                a=A[abs(s)-1]
                row.extend(a[i] if s>0 else -a[i] for i in indices)
            assert len(row)==4*m
            yield row
def dot(a,b):
    assert len(a)==len(b)
    return sum(x*y for x,y in zip(a,b))
checked=[]
def check(shape,A,border,Qshape=None,dc=None,er=None):
    m=prod(shape); n=4*m+border
    assert all(len(row)==m and set(row)<={1,-1} for row in A)
    E=[];C=[];D=[[] for _ in range(4*m)]
    if border==4:
        assert [sum(a) for a in A]==[2,0,0,0]
        D0=[[1,1,1,-1],[-1,-1,1,-1],[-1,1,-1,-1],[1,-1,-1,-1]]
        E0=[[1 if i+j==3 else -1 for j in range(4)] for i in range(4)]
        C=[[-1,1,1,-1],[1,-1,1,-1],[1,1,-1,-1],[-1,-1,-1,-1]]
        D=[D0[i//m] for i in range(4*m)]
        E=[[r[i//m] for i in range(4*m)] for r in E0]
    elif border:
        q=prod(Qshape)
        assert len(dc)==len(er)==border==4*(q-1)
        idx={v:i for i,v in enumerate(group(Qshape))}
        pi=[idx[tuple(t%l for t,l in zip(x,Qshape))] for x in group(shape)]
        lift=[f*q+c for f in range(4) for c in pi]
        D=[[col[c] for col in dc] for c in lift]
        E=[[row[c] for c in lift] for row in er]
        beta=[[sum(x for x,j in zip(a,pi) if j==c) for c in range(q)] for a in A]
        core=list(array(Qshape,beta))
        for row in er:
            # Row times K_beta transposed. Exact divisibility required.
            mid=[dot(row,r) for r in core]
            nums=[-dot(mid,col) for col in dc]
            assert set(map(abs,nums))=={4*q}
            C.append([v//(4*q) for v in nums])
    rows=[]
    def encode(row):
        assert len(row)==n and set(row)<={1,-1}
        return int(''.join('1' if v<0 else '0' for v in row),2)
    rows.extend(encode(c+e) for c,e in zip(C,E))
    rows.extend(encode(d+r) for d,r in zip(D,array(shape,A)))
    assert len(rows)==n
    count=0
    for i,y in enumerate(rows):
        for x in rows[:i]:
            assert (x^y).bit_count()*2==n, (n,border,i)
            count+=1
    assert count==n*(n-1)//2
    dig=hashlib.sha256(b''.join(x.to_bytes((n+7)//8,'big') for x in rows)).hexdigest()
    checked.append((n,border,count))
    print(n,'border',border,'row pairs',count,'block sums',list(map(sum,A)),'row SHA256',dig,flush=True)
for v,t,g in [(223,3,3),(283,3,3),(311,5,17),(487,9,3),(491,7,2)]:
    bins=(v-1)//t
    section=a1.split('\n'+str(4*v)+'\n')[1]
    words=re.findall(r'(?m)^a[1-4]\n([+-] [+-]+)$',section)[:4]
    assert len(words)==4
    A=[]
    for w in words:
        entries=[1 if x=='+' else -1 for x in w.replace(' ','')]
        assert len(entries)==bins+1
        row=[0]*v
        row[0]=entries[0]
        for i in range(v-1):
            row[pow(g,i,v)]=entries[1+i%bins]
        A.append(row)
    check((v,),A,0)
shapes=[((166,),()),((178,),()),((418,),()),((442,),()),((2,2,41),(2,2)),((2,2,119),(2,2)),((6,57),(6,)),((2,2,8,11),(2,2,2))]
sections=re.split(r'(?m)^n = ',a2)[1:]
assert len(sections)==len(shapes)
for piece,(shape,Q) in zip(sections,shapes):
    n=int(piece.split(':')[0])
    b=n-4*prod(shape)
    assert 'b = '+str(b)+' ' in piece.splitlines()[0]
    A=[decode(w,prod(shape)) for w in re.findall(r'(?m)^a[1-4]\n([0-9A-F]+)$',piece)]
    assert len(A)==4
    if Q:
        words=piece.split('\nD\n')[1].split('\nE\n')
        dc,er=([decode(w,4*prod(Q)) for w in z.split()] for z in words)
        check(shape,A,b,Q,dc,er)
    else:
        check(shape,A,b)
assert len(checked)==13 and len({n for n,_,_ in checked})==12
print('PASS',len(checked),'matrices',sum(x[2] for x in checked),'row pairs')
