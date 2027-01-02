from itertools import permutations,product
from collections import Counter
n=5
for s in product(range(-2,3), repeat=5):
 if sum(s)<1: continue
 d=list(s)+[s[i]+s[(i+1)%n] for i in range(n)]
 if Counter(map(abs,d))!={0:2,1:4,2:4}:continue
 for u in permutations(range(2,5)):
  y=[0,1,*u]
  edges=[set(),set(),set()]
  for i,dx in enumerate(d):
   dy=(y[(i+i//n+1)%n]-y[i%n])%n
   edges[abs(dx)].add((dy if dx>0 else -dy%n if dx<0 else min(dy,n-dy)))
  if sum(map(len,edges))==10:
   print(s,y,edges)
