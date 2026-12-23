"""Check the transcribed rows against shortest paths, expanding palindromes from centres."""
from pathlib import Path
from collections import deque
import re
def distances(s):
    nxt=[[] for _ in range(len(s)+1)]
    for center in range(2*len(s)-1):
        left,right=center//2,(center+1)//2
        while left>=0 and right<len(s) and s[left]==s[right]:
            nxt[left].append(right+1)
            left,right=left-1,right+1
    dist=[0]+[None]*len(s)
    queue=deque([0])
    while queue:
        i=queue.popleft()
        for j in nxt[i]:
            if dist[j] is None:
                dist[j]=dist[i]+1
                queue.append(j)
    return dist
page=Path("work/34732/pages.txt").read_text().split("@@ 5\n")[1].split("3.3\n")[0]
parts=re.findall(r"\d+(?:, \d+){3,5}",page)
assert len(parts)==24
for index,w in enumerate(("010110","001101","100101","101100")):
    ds=[int(n) for row in parts[index::4] for n in row.split(", ")]
    assert distances((w*6)[:33])==ds and len(ds)==34
    print("PDF aligned by centre expansion and BFS",w,"0..33")
for n in range(1,17):
    if n<3:
        w=["0","0010011"][n-1]
        v=w if n==1 else w[1:]
    else:
        t="010110"*n
        a,b={3:("110100","00101"),4:("1001101001","011001011")}.get(n,(t[:3*n-2][::-1],t[3*n-2:6*n-5]))
        v=a[::-1]+b
        w=a+v
    costs=distances(w)
    wc=max(costs)
    vc=distances(v)[-1]
    fc=max(max(distances(w[i:])) for i in range(len(w)))
    assert (wc,vc,fc)==(n,2*n-1,2*n-1)
    print("n, prefix, witness factor, all factors",n,wc,vc,fc)
