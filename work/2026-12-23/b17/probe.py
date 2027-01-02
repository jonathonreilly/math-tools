"""Independent rational check, summing microscopic trajectories directly."""
from fractions import Fraction as F
from itertools import product
import resource
resource.setrlimit(resource.RLIMIT_CPU, (60, 65))
left = {F(1,2):F(7,15), F(5,16):F(8,15)}
right = {F(7,16):F(56,75), F(1,4):F(7,30), F(3,4):F(1,50)}
states = list(product(left, right, (-1,1)))
pi = [left[x]*right[y]/2 for x,y,s in states]
assert sum(pi) == 1
ids = range(len(states))
def experiment(axis):
    a = [v[axis] for v in states]
    rate = sum(p*(1-t) for p,t in zip(pi,a))
    def trans(i,j,refresh):
        if refresh:
            return (1-a[i])*(1-a[j])*pi[j]/rate
        return a[i] if i==j else F(0)
    T = [[trans(i,j,False)+trans(i,j,True) for j in ids] for i in ids]
    assert all(sum(row)==1 and min(row)>0 for row in T)
    assert all(pi[i]*T[i][j]==pi[j]*T[j][i] for i in ids for j in ids)
    top = max(a)
    f = [s[-1]*int(t==top) for s,t in zip(states,a)]
    assert all(sum(T[i][j]*f[j] for j in ids)==top*f[i] for i in ids)
    def emit(word,resets):
        dist=[p*int(v[-1]==word[0]) for p,v in zip(pi,states)]
        for letter,reset in zip(word[1:],resets):
            dist=[sum(dist[i]*trans(i,j,reset) for i in ids)
                  if states[j][-1]==letter else F(0) for j in ids]
        return sum(dist)
    obs={(word,resets):emit(word,resets)
         for word in product((-1,1),repeat=4) for resets in product((0,1),repeat=3)}
    assert sum(obs.values())==1
    u=[v[-1] for v in states]
    for _ in range(4):
        u=[sum(row[j]*u[j] for j in ids) for row in T]
    lag4=sum(p*s[-1]*v for p,s,v in zip(pi,states,u))
    print("states",len(a),"top odd eigenvalue",top,"overlap",sum(p*y*y for p,y in zip(pi,f)),"lag4",lag4)
    return obs,lag4
p,v=experiment(0)
q,w=experiment(1)
assert p==q and v!=w
print("all",len(p),"sign and refresh histories agree exactly, lag4 difference",w-v)
