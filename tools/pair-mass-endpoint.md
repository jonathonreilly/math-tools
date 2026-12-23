---
name: Strong endpoint from disjoint pair masses
does: Upgrades competing shell bounds to a strong endpoint by retaining the actual energy on each pair shell.
use_when: A scale-invariant weak bound loses a logarithm after summing and the input pairs partition.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED a general two-exponent version and its specialization by a layer-cake calculation.
source: https://hexagonmath.org/2612.05755v1 §3.3, pair decomposition for a squared parabolic root
found: 2026-12-22
---

## Statement

PROVED at $(a,b)=(1/2,3)$, CHECKED general form. Let $a,b>0$ and $T=\sum_j T_j$ a finite sum on a measure space, with integer indices. Suppose
$$\|T_j\|_2\le A2^{aj}\sqrt{m_j},\quad \|T_j\|_\infty\le B2^{-bj},\quad m_j\ge0.$$
For $p=2+2a/b$,
$$\|T\|_p^p\le C_{a,b} A^2 B^{p-2}\sum_j m_j.$$
The bound extends to an almost everywhere limit of partial sums by Fatou.

## Why it works

CHECKED. For $B>0$ take levels $\lambda_l=B2^{-bl}$. Choose an integer $c$ with $\sum_{h>c}2^{-bh}\le1/2$. The tail past $l+c$ consumes at most half the level. Chebyshev on the head and summation of the distribution function cost at most
$$4\,2^{bp}A^2B^{p-2}\sum_l\Big(\sum_{j\le l+c}2^{a(j-l)}\sqrt{m_j}\Big)^2.$$
Young bounds this by the claimed expression with an additional factor $(2^{ac}/(1-2^{-a}))^2$. The case $B=0$ is immediate.

PROVED example. For the extension operator with $P=(y-u^2)^2+H$ on $|u|\le1,|y-u^2|\le1/2$ and sufficiently small $C^4$ perturbation on $(-3,3)\times(-10,10)$, square the extension of unit $L^2$ input. Partition pairs at scale $2^{-j}$ by $\max(|u-u'|,|P_y-P_y'|^{1/2}/\sqrt2)$. Integrate $|f(p)f(p')|^2$ there for $m_j$. The section area is $O(2^{-3j})$ and the sum-map density $O(2^j)$. Plancherel gives the first bound. Thus $p=7/3$ for the square and $14/3$ for the extension.

## Limits

ARGUED. Substituting the whole input mass at each scale reintroduces a scale count. I did not verify the complete perturbed weighted-density lemma.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. For a square of a seam kernel keep its true disjoint pair weights, then test a uniform section bound and a density bound on that same measure. A diagonal atom or cutoff-sized multiplicity invalidates the hoped-for decay. Controlling an $L^p$ norm still needs a trace identity.
