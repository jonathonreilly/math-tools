---
name: Color interpolation for rough products
does: Cancel two unwanted factor counts using three low-rank convolution estimates.
use_when: A linear discrepancy estimate handles grouped factors better than individual prime patterns.
kind: comparison
field: Analytic number theory
status: proved
checked: Codex checked the coloring identity, interpolation and cutoff inequalities. The analytic distribution inputs were not independently proved.
source: https://hexagonmath.org/2612.05763v1 §1 first theorem and §5 counting by the number of prime factors
found: 2026-12-22
---

## Statement

PROVED using CITED distribution estimates. Fix a nonzero integer $a$ and $0<\varepsilon<\delta\le1/106$. On $x<n\le y\le2x$ let $Q_k$ indicate an unordered product of $k$ distinct primes all $>x^{1/7}$. Choose any three indices $S\subset\{2,3,4,5,6\}$. Interpolate $f(k)=c_1+c_2 2^k+c_3 3^k$ with $f(1)=1$ and zeros at the two omitted indices. Put $F=Q_1+\sum_{k\in S} f(k)Q_k$. Uniformly in the common endpoint $y$, for every $A>0$,
$$\sum_{\substack{q\le x^{1/2+\delta-\varepsilon}\\(q,a)=1}}\left|\sum_{x<n\le y}F(n)\left(1_{n\equiv a\bmod q}-\frac{1_{(n,q)=1}}{\varphi(q)}\right)\right|\ll_{a,\delta,\varepsilon,A} x(\log x)^{-A}.$$

## Why it works

First use cutoff exponent $\alpha=1/6-4\delta/3>1/7$. There are at most six factors for large $x$. Color each independently in $m=1,2,3$ colors. The multiplicity $m^k$ is precisely the ordered $m$-fold convolution of the rough-number indicator including 1 on squarefree inputs. The paper's sieve estimates annihilate these three sums up to negligible square errors. Interpolate before lowering the cutoff. CHECKED by Rolle, the derivative of a nonconstant combination has at most one zero. Omitting 2 and 3 gives $3-3\cdot2^k/2+3^k/3$ and weights $6,36,150$. For a newly admitted smallest prime of exponent $\nu\in[1/7,\alpha]$, both $(1+\nu)/2$ and $5/8-3\nu/4$ are at least $1/2+\delta$, leaving room for the cited Fouvry estimate.

## Limits

Cancellation precedes absolute values. At the lower cutoff seven factors can occur, so do not color there. The separate necessity argument uses a model of block tests. It is not a converse for actual prime discrepancies. I did not rederive the sieve estimates or the model's full rigidity theorem.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. One could mark disconnected components in a surface expansion by colors before taking absolute values. First check that the colored sums admit uniform bounds without undoing cancellation on connected winding surfaces. Coloring alone also works for abelian weights.
- ARGUED — relevant to increasing the level of distribution of primes beyond one half. Fixed residue and the limited modulus range fall short of Elliott–Halberstam.
