---
name: Spectral averaging from adjacent returns and jump ranks
does: Turn a lower sampling slope on only part of the phase circle into a volume-normalized density bound.
use_when: Eigenfunctions may vanish at one site, and many eigenvalue branches restart at phase cuts.
kind: bound
field: Spectral theory
status: proved
checked: CHECKED here, pair observability, crossing count and distant-block slope comparison
source: https://arxiv.org/pdf/2612.36474 Prop 2.4 pp. 8–10 and Lemma 5.2 pp. 18–19
found: 2026-12-27
---

## Statement

PROVED. On a finite integer interval $B$ with Dirichlet ends take hopping $t>0$ to each nearest neighbor and diagonal $f(\{x+c_j\})$. Assume $f:[0,1]\to\mathbb R$ nondecreasing, Lipschitz with constant $M$, with slope at least $a>0$ on an open interval $I\subset(0,1)$ in the secant sense. Suppose for every phase $x$ every $K+1$ consecutive sites in $B$ contain two adjacent phases in $I$, $K\ge2$, $|B|\ge K+1$. Set
$$U=4+(f(1)-f(0))/t,\qquad d=a/((2K+1)U^{2K+2}).$$
For any interval $J$, $\int_0^1\operatorname{Tr}1_J(H_B(x))\,dx\le |B||J|/d$. The paper uses $c_j=jy+j^2\alpha$.

## Why it works

CHECKED. For a normalized eigenvector, propagate its two consecutive values in either direction by a determinant-one transfer. Its norm and inverse norm are at most $U$ by the spectral range. Each coordinate is within $K$ steps of a good pair and each good site is charged at most $2K+1$ times. Thus $a\sum_{\rm good}|\psi_j|^2\ge d$. Between cuts, simplicity and Hellmann–Feynman give derivative at least $d$ almost everywhere. At a wrap, the downward perturbation has rank equal to the number of wrapping sites. The total upward crossings of almost every level equal the downward count, at most $|B|$ by interlacing. Integrate crossing multiplicity divided by $d$.

PROVED second use. At fixed $\theta$, phases $\theta+j^2\alpha$ on $[-N,N]$ and its translate by $m$, $N=\lfloor|m|/D\rfloor$, have derivative weights $j^2$. On a frequency arc with the same adjacent-return property for both blocks, $D>2+\sqrt{M/d}$ gives a far-minus-near eigenvalue derivative at least $(d(D-1)^2-M)N^2$. There are $O_D(N^3)$ continuity intervals and $(2N+1)^2$ pairs. Thus a spectral approach within $2s$ occupies length $O_{D,d,M}(N^3s)$, summable over $m$ for $s=e^{-N^b}$, $b>0$.

## Limits

A single good site can be a node. The cost is exponential in the return gap. I checked the estimates assuming returns, not the full discrepancy argument or localization theorem.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. Test whether a twist in a transfer slice moves every low mode in the same direction. Neutral modes can be stationary.
- Anderson localization for analytic skew-shift sampling (2026-12-27) — ARGUED, open. Smooth periodic samplers must also turn down, destroying the one-sign slope test.
