---
name: Rectangular transfer comparison with an excess below the gap
does: Turns a gap and a strict excess free energy margin on a window of rectangular slices into an upper bound for a thermal trace ratio.
use_when: A lowest energy estimate is available but the number of states could spoil the trace.
kind: comparison
field: Statistical mechanics
status: conditional
checked: Checked the proof of Theorem 3 by hand and kept its geometric weights. No replay of the formalization or check of the model construction.
source: https://github.com/Jehu-Lara/yang-mills/blob/bc369e13dcd7b5aea698e1e9a864f3cc8e2bb0cb/YP23/paper/cube-gap-long-slices.pdf, Example 1.1 and §4.2
found: 2026-12-27
---

## Statement

CHECKED variant. Let finite positive periodic $Z$ on four-dimensional integer boxes be symmetric in the four sides and equal to $\operatorname{Tr}T_A^t$ in each direction, with $T_A$ positive semidefinite compact and nonzero on slice $A$. Let $f=\inf\log Z/V$ be finite, $\psi=\log Z-fV$, $E(A)=\log\lambda_0(T_A)-f|A|$. Fix positive integers $s,X$, even $2s\le N\le X$, $m>0$, $0<\delta\le1$. On all slice triples in $[s,X]$ assume $\lambda_1/\lambda_0\le e^{-m}$ and $E(A)\le S=(1-\delta)m$. Set $x=1-\delta/2$, $C=\psi(s,s,s,s)+4(\log2+ms)+m(s+1)$. Then
$$
2\log Z(N/2,N,N,N)-\log Z(N,N,N,N)
\le2\left[\frac{2N^2S}{X-1}+\frac{x e^{C-\delta m N/2}}{1-x^2}+e^{C-\delta m N}\right].
$$

## Why it works

PROVED in the paper with a larger price. The excited sum at time $y\ge s$ is at most $e^{-m(y-s)+\psi(s,A)}$. Reducing the largest side to $s$ at most four times gives $\psi(n)\le S\max n+C-m(s+1)$. Compare the two time choices in $(N/2,N,t,t')$ with $t'=\lceil t/x\rceil$. This gives $t'E(N/2,N,t)\le t E(N/2,N,t')+e^{C-\delta mt/2}$. CHECKED improvement. Start at $t=N$, divide by $tt'$, telescope to the last allowed side and retain the weights $N^2/(tt')\le x^{2j+1}$ at step $j$. This costs $x/(1-x^2)$ independently of $m$. Bound the last excited sum at time $N$ directly.

## Limits

At equality $E=m$ the model $Z(n)=\sum_i k^{n_i}$ has $m=\log k$, integer $k\ge2$, but an unbounded log ratio. The window must cover all indicated shapes. A bulk upper bound on the starting excess can be far too large.

## Tried on

- Yang–Mills (2026-12-27), ARGUED. For $m$ proportional to spacing, bounded $\psi(s^4)$ at fixed physical $s$ and fixed margin, first take $mN$ large, then $X/N$ large. This would give a cold box with fixed physical lengths. Open. Reject for an excess reaching the claimed gap or a collapsing margin.

