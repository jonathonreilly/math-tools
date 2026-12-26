---
name: Weak integral bounds for a compressed contraction resolvent
does: Pay two Hilbert–Schmidt norms for all matrix entries across a common random phase.
use_when: A nonnormal contraction is observed through two thin couplings or one trace.
kind: bound
field: Harmonic analysis and random operators
status: proved
checked: Checked the variation estimate, vector kernel cancellation and fractional moment integral (Codex, by hand)
source: OpenAI 261 [§3, weak resolvent bound and §10, mixture comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. For finite matrices, $\|B\|_{\rm op}\le1$, $R_z=(I-zB)^{-1}$, normalized Haar $z$ on the circle, define $\|X\|_{1,\infty}=\sup_{t>0}t\,\Pr(|X|>t)$. For all fixed compatible factors,

$$
 \big\|\|U R_z V\|_{\rm HS}\big\|_{1,\infty}\le C\|U\|_{\rm HS}\|V\|_{\rm HS},\qquad
 \|\operatorname{Tr}(D R_z)\|_{1,\infty}\le C\|D\|_1 .
$$

The rightmost norm is trace class. Either bound $A$ gives $\mathbb E|X|^p\le A^p/(1-p)$ for $0<p<1$. Ignore the finite pole set.

## Why it works

CHECKED. For $|z|<1$, $\Re(2R_z-I)=R_z^*(I-|z|^2B^*B)R_z\ge0$. On a circle of radius $r<1$ this real part times normalized angle measure is a positive matrix measure $M$ of mass $I$. For a partition with masses $M_j$,

$$
 \sum_j\|U M_j V\|_{\rm HS}
 \le\sum_j\|U\sqrt{M_j}\|_{\rm HS}\|\sqrt{M_j}V\|_{\rm HS}
 \le\|U\|_{\rm HS}\|V\|_{\rm HS}.
$$

For a trace, factor $D=VU$ by polar decomposition with $\|U\|_{\rm HS}\|V\|_{\rm HS}=\|D\|_1$ and use trace Cauchy–Schwarz term by term.

PROVED and CHECKED. The analytic function at radius $r\rho$ is recovered by Poisson and conjugate Poisson convolution, the imaginary constant at zero being zero. The first kernel is $L^1$-bounded. For a Hilbert-valued measure of variation $m$, split at maximal dyadic arcs with variation above $t$ times length for $t>2m$. Replace each by its mean. The result has squared $L^2$ norm at most $2tm$, and the conjugate multiplier has modulus at most one. Each remainder has zero mass. Outside the triple arc the difference kernel is bounded by $C|I|/\operatorname{dist}(\cdot,I)^2$, costing at most a constant times the variation. Triple arcs have total length at most $3m/t$. Chebyshev gives $Cm/t$, uniformly in $\rho$. Take radial limits and integrate $\min(1,A/t)$ against $pt^{p-1}$.

## Limits

CHECKED. A scalar $B=1$ rules out strong $L^1$. For a product of two such norms, Hölder gives moments below $1/2$ with no independence. I did not check all weighted products in the annulus proof.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. Check whether the two couplings through a reflected boundary have bounded Hilbert–Schmidt norms after vacuum removal. Independent unit channels give a cost linear in their number. The lemma alone supplies no cutoff control or conversion from an average over phases to one physical phase.
