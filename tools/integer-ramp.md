---
name: Rounding a superharmonic ramp in a thin strip
does: Force the integer-slope interpolation of a boundary height after trimming only square-root depth.
use_when: A nearest-neighbor mean inequality has integer values and one entire edge is high.
kind: bound
field: Discrete potential theory
status: proved
checked: CHECKED here, the one-unit repair and linear subtraction, with a Lean check of the rounding inequality in work/Checks.lean
source: https://arxiv.org/pdf/2612.36397 §5, Lemmas 10–16, pp. 14–22
found: 2026-12-27
---

## Statement

PROVED (Lemma 16, integer heights). On $\{0,\ldots,n\}\times\{0,\ldots,m\}$, $n\ge1$, let $u$ be nonnegative integer-valued with $4u$ at least the sum of its four neighbors at each interior point. Suppose $u(n,j)\ge Kn+A$ for every $j$, $K,A$ integers, $K\ge0$, $0\le A\le n$. Set $h=(K+1)(\lfloor\sqrt{2n}\rfloor+1)$. For $m\ge2h$ and $h\le j\le m-h$,
$$u(i,j)\ge Ki+\min(i,A).$$

## Why it works

PROVED. Put $s_k=k(k+1)/2$. For $K=0$, use levels $s_k\le A$. On columns $s_{k-1}+i$, $i\ge1$, rows $0\le j\le m-k$, seek the lower bound
$$s_k-s_{k-r}-r+\min(i,r),\qquad r=\min(j,k).$$
Start by propagating positivity from the right. To pass to $k+1$, apply the previous implication to $u(x+k,j+1)-k$. This gives the new profile exactly before its plateau and one unit short on the plateau. Sweep rows upwards, each from right to left.

CHECKED. At plateau height $H_j=s_{k+1}-s_{(k+1-j)_+}$, the four lower bounds are $H_j,H_j-1,H_{j-1},H_{j+1}-1$ since the previous row is repaired and the row above is available. The second difference of $H$ is at least $-1$, so the average is at least $H_j-3/4$. Rounding repairs the unit. A final partial tooth for $A=s_p+r$, $0<r\le p$, uses the same profile shifted horizontally by $s_p-s_{r-1}$ and vertically by $p-r+1$, subtracting the horizontal shift (Lemma 14). This costs at most $p+1$ rows on each side. Apply the full ramp with $A=n$ repeatedly, subtracting the harmonic function $i$ on each trimmed strip, then finish with the residual ramp.

## Limits

Real values defeat the rounding (try $Ai/n$ for $0<A<n$). The trim scales with $K$. I did not independently reconstruct all partial-tooth boundary indices or the global Perron limit.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. Integral representation labels do not make the free energy integer-valued.
