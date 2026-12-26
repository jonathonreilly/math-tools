"""Fresh integer diagnostic for family 189, section 9. Run with Python -I."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from functools import lru_cache
import resource
import time

resource.setrlimit(resource.RLIMIT_CPU, (155, 160))

# Partition by numbers of clique vertices first, including singleton parts.
def sizes(total, lo=1):
    if not total:
        yield ()
    for m in range(lo, total+1):
        for tail in sizes(total-m, m):
            yield (m,)+tail


@lru_cache(None)
def words(size, cap):
    if size == 1:
        return [()]
    answer = []
    for mass in range(size-1, cap+1):
        for cuts in combinations(range(1, mass), size-2):
            w = tuple(b-a for a,b in zip((0,)+cuts, cuts+(mass,)))
            if w <= w[::-1]:
                answer.append(w)
    return answer


def patterns(t, cap):
    for parts in sizes(t):
        if t-len(parts) > cap:
            continue
        slack = cap-t+len(parts)
        pools = [combinations_with_replacement(words(s, s-1+slack), n)
                 for s,n in Counter(parts).items()]
        for blocks in product(*pools):
            pattern = sum(blocks, ())
            if sum(map(sum, pattern)) <= cap:
                yield pattern


def initial(k, pattern):
    # Each subset of kept chains' edges contributes all its legal extensions.
    clique, edges, tips = [], [], []
    for word in pattern:
        a = len(tips)
        clique.append(a)
        tips.append((a,))
        for mass in word:
            b = a+mass+1
            clique.append(b)
            tips.extend([(a,b)]*mass)
            tips.append((b,))
            edges.append((a,b))
            a = b
    n = len(tips)
    L = n-len(clique)
    required = set(combinations(clique,2))
    for a,b in edges:
        required.update((v,v+1) for v in range(a,b))
    matrix = [[0]*n for _ in range(n)]
    for count in range(len(edges)+1):
        for kept in combinations(edges,count):
            degree = Counter(v for edge in kept for v in edge)
            used = {v for a,b in kept for v in range(a+1,b)}
            available = [x for x in range(n) if x not in used]
            # Old edges form a forest. Merge whole component sets.
            roots = {v:v for v in clique}
            for a,b in kept:
                p,q = roots[a], roots[b]
                roots = {v:(p if r==q else r) for v,r in roots.items()}
            need = L + int(count+1 >= len(edges)) - len(used)
            room = k+1-len(degree)-len(used)
            for x,y in combinations(available,2):
                for z in tips[x]:
                    if degree[z] >= 2:
                        continue
                    for w in tips[y]:
                        if w <= z or degree[w] >= 2 or roots[z] == roots[w]:
                            continue
                        cost = abs(x-z) + abs(y-w)
                        lower = max(1,need-cost)
                        upper = room - (z not in degree) - (w not in degree) - cost
                        if lower <= upper:
                            matrix[x][y] |= (2 << upper) - (1 << lower)
    for i,j in combinations(range(n),2):
        matrix[j][i] = matrix[i][j]
    return matrix,required


def path_closure(k, matrix, required):
    # Simple path states keyed by visited set, with all possible ends in a bitset.
    n = len(matrix)
    adj = [0]*n
    for a,b in required:
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    for start in range(n-1):
        layer = {1 << start: 1 << start}
        for length in range(1,k+1):
            nxt = {}
            hit = 0
            for mask,ends in layer.items():
                reach = 0
                while ends:
                    low = ends & -ends
                    reach |= adj[low.bit_length()-1]
                    ends ^= low
                reach &= ~mask
                hit |= reach
                while reach:
                    bit = reach & -reach
                    reach ^= bit
                    key = mask | bit
                    nxt[key] = nxt.get(key,0) | bit
            layer = nxt
            if not layer:
                break
            for v in range(start+1,n):
                if hit >> v & 1:
                    matrix[start][v] |= 1 << (k-length)
                    matrix[v][start] = matrix[start][v]


def packing(k,t,matrix):
    n = len(matrix)
    options = []
    for i,row in enumerate(matrix):
        options.append((i,-1,1))
        b = k+1-n+sum(z&1 for z in row)
        if b <= 0:
            continue
        u = 1+int(b>=t)
        options.append((i,0,u))
        for r in (1,2):
            mask = (2 << r)-2
            h = k+1-n+sum((z&mask)==mask for z in row)
            old,b = b,max(b, h+k*(u-1))
            inc = 1+(b>t)+(b>max(k,2*t))
            if old == b == t and h >= t:
                inc = max(inc,2)
            if inc > u:
                u = inc
                options.append((i,r,u))
    # A clique uses at most one option per base. Process bases as groups.
    # For each remaining base, intersect the options allowed so far.
    groups = [[] for _ in matrix]
    for i,r,u in options:
        groups[i].append((i,r,u))
    def search(groups, goal):
        if goal <= 0:
            return ()
        if sum(g[-1][2] for g in groups) < goal:
            return None
        g = max(groups, key=lambda g:(g[-1][2], -len(g)))
        rest = [h for h in groups if h is not g]
        for i,r,u in reversed(g):
            viable = []
            for h in rest:
                z = matrix[i][h[0][0]]
                selected = []
                for j,s,v in h:
                    mask = 1 if r+s==-2 else (2 << (2+r+s))-2
                    if (z & mask) == mask:
                        selected.append((j,s,v))
                if selected:
                    viable.append(selected)
            witness = search(viable, goal-u)
            if witness is not None:
                return ((i,r,u),) + witness
        return search(rest,goal)
    return search(groups,k+1)


def conflict(k,t,matrix,required):
    for a,b in required:
        if matrix[a][b]&1:
            return ('edge',a,b)
    return packing(k,t,matrix)


def solve(k,t,pattern):
    matrix,required = initial(k,pattern)
    n = len(matrix)
    witness = packing(k,t,matrix)
    if witness:
        return 'first',witness
    path_closure(k,matrix,required)
    witness = conflict(k,t,matrix,required)
    if witness:
        return 'paths',witness
    reasons = []
    while True:
        old = len(reasons)
        # Sequential strengthening. Each trial uses only prior exclusions.
        for d in (1,0):
            for i,j in combinations(range(n),2):
                if (matrix[i][j] >> d)&1 or (not d and (i,j) in required):
                    continue
                trial = [row[:] + [0]*d for row in matrix]
                if d:
                    trial.append([0]*(n+1))
                    edges = required | {(i,n),(j,n)}
                else:
                    edges = required | {(i,j)}
                path_closure(k,trial,edges)
                reason = conflict(k,t,trial,edges)
                if reason:
                    matrix[i][j] |= 1 << d
                    matrix[j][i] = matrix[i][j]
                    reasons.append((i,j,d,reason))
                    witness = conflict(k,t,matrix,required)
                    if witness:
                        return 'trial',(reasons,witness)
        if len(reasons)==old:
            return 'open',reasons


def check():
    table = [(4,3),(8,6),(21,5),(30,4),(57,6),(71,4),(134,8),(161,3),
             (305,6),(315,0),(597,4),(468,0),(878,1)]
    total = Counter()
    pairs = 0
    start = time.process_time()
    with open("work/forest-witnesses.log","w") as out:
        for k,(first,other) in enumerate(table,5):
            counts = Counter()
            by_size = []
            for t in range(max(3,k//2),min(k,8)+1):
                pairs += 1
                seen = set()
                for pat in patterns(t,k-t):
                    assert pat not in seen
                    seen.add(pat)
                    mode,proof = solve(k,t,pat)
                    counts[mode] += 1
                    print(k,t,pat,mode,proof,file=out)
                by_size.append(len(seen))
            total.update(counts)
            print(k,by_size,dict(counts),round(time.process_time()-start,2),flush=True)
            assert counts["first"]==first and counts["paths"]+counts["trial"]==other
            assert not counts["open"]
    print("pairs",pairs,"patterns",sum(total.values()),dict(total))
    print("peak RSS in system units",resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)


if __name__ == '__main__':
    check()
