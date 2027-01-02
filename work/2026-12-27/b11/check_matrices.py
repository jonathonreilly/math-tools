"""Independent small tests by integer matrix multiplication. No eigensolver."""
from collections import Counter

def square(T):
    return [[sum(x*y for x, y in zip(row,col)) for col in T] for row in T]  # symmetric

def trace(T):
    return sum(row[i] for i,row in enumerate(T))

def projected(T):
    # Twice-translation average on C3 acting on the three pairs of sites.
    s = sum(T[i][(i+2*j)%6] for i in range(6) for j in range(3))
    assert s % 3 == 0
    return s // 3

def radical_ge(u, v, w, n):
    # u + v sqrt(w) >= n, for u,v,w nonnegative integers
    assert min(u,v,w) >= 0
    return n <= u or v*v*w >= (n-u)**2

def block(a,b):
    return [[a,b],[b,a]]

def transfer(N,x,y,z):
    # Sectors have blocks 3X and 3Y twice. No commutation of X,Y required.
    X = block(N+x,N-x)
    Y = [[y,0],[0,z]]
    return [[X[i%2][j%2] + (2 if i//2==j//2 else -1)*Y[i%2][j%2]
             for j in range(6)] for i in range(6)]

def test(N,x,y,z,stats):
    T = transfer(N,x,y,z)
    assert min(map(min,T)) >= 0
    S = square(T)
    U = square(S)
    Z1, Z2, A1, A2 = trace(S), trace(U), projected(S), projected(U)
    # Coarsen to the three positions by forgetting the internal bit.
    d,e = [sum(T[i][j]**2 for i in (0,1) for j in (j0,j0+1)) for j0 in (0,2)]
    assert Z1 == 3*(d+2*e)
    # The coarse square-root table has row sum (sqrt(d)+2sqrt(e))/sqrt(Z1).
    u, v, w = d+4*e, 4, d*e
    f, g = u*u + v*v*w, 2*u*v
    assert radical_ge(u,v,w,A1)
    assert radical_ge(f,g,w,A2)
    fail_coarse = not (radical_ge(3*u,3*v,w,2*Z1) and radical_ge(27*f,27*g,w,8*Z1**2))
    passes = 3*A1 >= 2*Z1 and 3*A2 >= 2*A1**2
    full = 3*Z2 >= 2*Z1**2
    assert not full or passes
    assert not fail_coarse or not passes
    stats['tested'] += 1
    stats['pass'] += passes
    stats['pass with full purity below 2/3'] += passes and not full
    stats['coarse rejection'] += fail_coarse
    stats['inconclusive screen on a failed test'] += not fail_coarse and not passes
    if passes:
        V = square(square(U))
        zd, z2d = trace(V), trace(square(V))
        # Check the ratio before taking logarithms at D = 8t = 16.
        den, num = 400**8, 108**8 + 2*127**8
        assert zd**2 * den**2 <= z2d * (den+num)**2
    if (x,y,z)==(0,N,0):
        assert 2*Z2==Z1**2 and 3*A1==2*Z1 and A2==A1**2
        print('Witness at (x,y,z) = (0,N,0) has full purity 1/2, visible fraction 2/3, visible purity 1.')

N = 8
counts = Counter()
for x in range(N+1):
    for y in range(N+x+1):
        for z in range(N+x+1):
            test(N,x,y,z,counts)
for k,v in counts.items():
    print(k,v)
print('All exact comparisons passed.')
