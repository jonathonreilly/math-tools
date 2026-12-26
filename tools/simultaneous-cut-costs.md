---
name: Simultaneous cut minima for periodic signed permutations
does: Compute every nonnegative weighted reflection cost from one cut vector attained by a single factorization.
use_when: Weighted word length pays for crossed cuts and a reversal about one endpoint is discounted.
kind: counting
field: Affine Coxeter groups
status: proved
checked: CHECKED the exceptional single-cut move and a short reversal. The general descent argument was read, not independently proved.
source: https://hexagonmath.org/2612.08269v1 §1 cut theorem and §§4–6
found: 2026-12-26
---

## Statement

PROVED. Put $n\ge2,M=n+1,N=2M$. Use odd bijections $w$ of $\mathbb Z$ with $w(i+N)=w(i)+N$. Mark each end $0,n$ long, short or even, at most one short. For an even end require an even number of integers $i>c$ with $w(i)<c$, for $c=0,M$ respectively. Centres $kM$ belong to end 0 for even $k$, end $n$ otherwise. Classes are residues modulo $N$ up to sign.

A move exchanges $x,y$ outside $M\mathbb Z$ and their simultaneous translates and negatives, fixing all other classes. Use distinct classes or a sign reversal $x+y=2kM$ at a non-even end. For cut $j=0,\ldots,n$ count images $\pm(j+1/2)+N\mathbb Z$ strictly between $x,y$. This is the move cost $\kappa_j$, halved for reversal at a short end.

Let $d_i$ count these images between $i,w(i)$ for $1\le i\le n$, $f=\sum d_i$ (even), $m=\max d_i$. Set $b=1$ if $f/2$ is odd and $w$ preserves setwise at least one of $[-j,j]$, $[j+1,N-j-1]$ belonging respectively to a non-short end. Otherwise $b=0$. The minimum total cost in cut $j$ is $f/2+b$ with one short end and $\max(f/2+b,m)$ otherwise. **One word achieves all cuts simultaneously**, so sum these minima with any nonnegative weights.

## Why it works

PROVED. Bound the drop under each move, checking parity only at equality in the displacement inequality. With one short end, pick a longest descending strand and maximize the image span of an admissible nested descent. A strand outside its classes violating the span inequalities makes a longer descent or beats maximum displacement. This controls parity changes on all cuts. The no-short proof also uses a CITED earlier descent result.

CHECKED exception. If only the reflected mate crosses back and this reversal is not discounted, flux isolates a cut with $f=2,b=1$. When the immediate predecessor is not a centre, swapping with it changes crossing counts $(2,0)$ to $(1,1)$ and destroys side preservation. The cost and potential drop are both one. At a long centre reflect across it to remove both crossings at cost two. A short-centre reversal of $1$ and $-1$ at 0 alone costs one there, matching $f/2$.

## Limits

The short end in the last example is 0. The formula does not treat two short ends or arbitrary swap restrictions. The claimed Lean development was not replayed here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A minimum reflection cost controls neither path multiplicities nor amplitudes of representation labels.
