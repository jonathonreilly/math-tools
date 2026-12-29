---
name: Radial scaling for cyclic kernel inequalities
does: Reduce a sign test on triangle triples to a quadratic number of two-variable shell faces.
use_when: Angles are scale invariant and a common radial multiplier has monotone logarithmic slope.
kind: computation-to-proof
field: Sphere packing
status: proved
checked: Codex rederived the ratio monotonicity, sign cases and rectangle count by hand. No numerical certificate or Lean archive replay.
source: https://doi.org/10.5281/zenodo.25654836 §§3–4 pp. 3–4, Theorem 3 and §8 p. 9
found: 2026-12-26
---

## Statement

PROVED. Use normalized sides at least one and shells $[b_i,b_{i+1})$, $1=b_0<\cdots<b_k=L<\sqrt2$. A vertex with adjacent lengths $x,y$ in shells $i,j$ and included cosine $c$ contributes $W_{ij}(c)/(R(x)R(y))$, zero if an adjacent side is at least $L$. Assume $W_{ij}=W_{ji}$ and $R>0$ is $C^1$ on $[1,L]$ with $rR'(r)/R(r)$ nondecreasing. Put $\tau=1-1/(2L^2)$. Require

* $W_{0j}\le0$ on $[-1,1/2]$ and nondecreasing on $[1/2,\tau]$.
* For $i,j\ge1$, $W_{ij}\le0$ on $[-1,(b_{i+1}^2+b_{j+1}^2-b_1^2)/(2b_{i+1}b_{j+1})]$.

For each sorted label triple $0,i,j$ let lengths be $s,r,v$ and let $t,u,w$ be the cosines opposite $v,r,s$. Fix one side at its shell's left endpoint, once per distinct label using its first occurrence. Let the other two range independently over their closed shells with labels held fixed. Test
$$W_{0i}(t)R(v)+W_{0j}(u)R(r)+W_{ij}(w)R(s)\le0.$$
For $i>0$ also test without the last term. These $3k(k-1)+1$ rectangle inequalities imply nonpositive total contribution for every triangle.

## Why it works

CHECKED. For sides in $[1,L]$ a cosine increases with each adjacent length since $2-L^2>0$. Thus all-positive labels are covered. If a side is outside, only a term opposite a longest side can remain, with cosine at most $1/2$. Otherwise sort $s\le r\le v$. Shrink all by $\lambda$ to $\lambda_0=\max(1/s,b_i/r,b_j/v)$, keeping cosines fixed. Write the coefficients as $A,C,T$ in order. Then $A\le0$. If $i=0,T\le0$, also $C\le0$ by angular ordering. Otherwise the tests permit replacing $T$ by $T_+$ on the face. After normalizing by $R(\lambda v)$ use the upper bound
$$A+\frac{R(\lambda r)}{R(\lambda v)}
\left[C+T_+\frac{R(\lambda s)}{R(\lambda r)}\right]_+.$$
It is still nonpositive at $\lambda_0$ and both ratios decrease weakly up to one. Count one test for 000, six per positive label for 00j and 0jj together, and six for each pair $0<i<j$.

## Limits

The extra two-term test protects against cancellation by a negative term that might fade faster. The kernel's positive semidefiniteness, pair inequality, Fourier positivity and all coefficient checks remain separate. For instance one can take $W_{ij}=\sum_m(M_m)_{ij}G_m$ for normalized zonal harmonics and positive semidefinite shell matrices, using tensor products of Gram vectors and harmonic features.

## Tried on

- Sphere packing in higher dimensions (2026-12-26) — PROVED reduction to 19 tests for three shells. The paper reports certificates for dimensions 49–128 with an additional component at 51. Their values were not audited.
- Yang–Mills (2026-12-26) — ARGUED, exploratory. Try this on a signed three-term bound for radial class kernels only if angular factors stay fixed on dilation. First test the $SU(2)$ product angle, whose cosine is $\cos a\cos b-(u\cdot v)\sin a\sin b$ for axes $u,v$. It changes with common angle scaling. The literal Euclidean reduction fails.
