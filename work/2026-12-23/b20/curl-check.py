"""Build normal equations by adding the individual face contributions."""
from fractions import Fraction as F
from itertools import product

def solve(A,b):
    M=[[F(x) for x in row+[z]] for row,z in zip(A,b)]
    for j in range(len(M)):
        pivot=M[j][j]
        assert pivot>0
        M[j]=[x/pivot for x in M[j]]
        for i in range(len(M)):
            if i!=j:
                M[i]=[x-M[i][j]*y for x,y in zip(M[i],M[j])]
    return [r[-1] for r in M]

def trial(paired):
    faces=[]
    unit=lambda i: [int(j==i) for j in range(8)]
    for off in (0,4):
        faces.append([int(off<=i<off+4) for i in range(8)])
        for i in range(off,off+4):
            # three other spatial faces, one outward temporal face
            faces.extend([unit(i)]*4)
    for i in range(4):
        if paired:
            faces.append([x-y for x,y in zip(unit(i),unit(4+i))])
        else:
            faces.extend([unit(i),unit(4+i)])
    A=[[sum(row[i]*row[j] for row in faces) for j in range(8)] for i in range(8)]
    g=solve(A,[1]*4+[0]*4)
    var=sum(g[:4])
    assert var==(F(9,20) if paired else F(4,9))
    assert sum(g[4:])==(F(1,20) if paired else 0)
    for sheet in (0,4):
        for j in range(4):
            assert g[sheet+j]==g[sheet+(j+1)%4]
    mean_max=sum(map(abs,g))*F(11,2500)
    assert mean_max<=F(1,400)
    print("coupled" if paired else "separate",len(faces),"faces per two squares; variance",var,"cross",sum(g[4:]),"mean bound",mean_max)

def cycles():
    K=lambda x,y: 11 if x==y else 8
    states=list(product(range(3),repeat=2))
    def step(x,y):
        f=K(x[0],y[0])*K(x[1],y[1])
        g=K(x[0],y[1])*K(x[1],y[0])
        return (f-g,abs(f-g),f+g)
    weights={(x,y):step(x,y) for x in states for y in states}
    sums=[0]*3
    for i,j,k,l in product(states,repeat=4):
        for q in range(3):
            sums[q]+=weights[i,j][q]*weights[j,k][q]*weights[k,l][q]*weights[l,i][q]
    a,b,c=[F(x,16) for x in sums]
    assert 3001*a<c and 2999*b>c
    print("Ordered pair cycles, signed / absolute / symmetric",a,b,c)
    print("Signed and entrywise-absolute ratios",a/c,b/c)
trial(True)
trial(False)
cycles()
