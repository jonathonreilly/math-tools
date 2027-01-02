---
name: Irrational crossing obstruction for quadratic phase mixtures
does: Exclude a bounded phase norm along an interpolation that changes a clopen proportion in vanishing steps.
use_when: The statistic has a fixed compact countable range and uniform control by quadratic phases on growing boxes.
kind: rigidity
field: Harmonic analysis
status: proved
checked: CHECKED by hand the finite quotient mass calculation and the crossing argument.
source: https://arxiv.org/pdf/2612.36759v1 §2.3 pp. 11–18 Proposition 2.4, §§2.6 and 2.9 pp. 26–27 and 35–36
found: 2026-12-29
---

## Statement

PROVED. Fix countable compact $R\subset[0,1]$ and a relatively open and closed subset $E$. For all integers $k\ge3,L\ge1$ let $f_{k,L}:[-L,L]^k\cap\mathbb Z^k\to R$ be finite sums $\sum a_j e^{2\pi i Q_j(t)}$ for real polynomials of total degree at most two, with $\sum|a_j|\le C$ independent of both sizes. If the uniform proportion $p_{k,L}$ landing in $E$ satisfies
$$\lim_{k\to\infty}\limsup_{L\to\infty}|p_{k,L}-\theta|=0,$$
then $\theta$ is rational.

## Why it works

PROVED route. Capture a convex phase mixture by successive phase choices with mean-square error $O(C^2/m)$ after $m$ choices. In a joint limit, continuity of weak phase limits gives a continuous representative. First let $L$ grow. Nonzero limiting Fourier moments force rational quadratic parts with a common denominator on a finite projection, plus rescaled continuous deviations. Connected continuous factors cannot change a clopen label. This leaves finite abelian groups with a uniformly bounded phase approximation. Now let $k$ grow. A quadratic phase on a finite group with nonzero mean is constant on cosets of a subgroup of index the inverse squared mean modulus (average the character-valued differences). Thus finitely many nonvanishing limiting characters generating the moment lattice need only a bounded common index.

CHECKED last step. A finite coordinate projection separates the two compact parts. Its limiting law has moments equal to those of an equal mixture of $m$ translates of Haar measure on the moment lattice's annihilator. Each translate has the same finite number $h$ of components by Smith normal form. Counting whole components gives a multiple of $1/(mh)$. Rationality at each finite size alone would be insufficient.

## Limits

ARGUED. For any proposed chain of such functions running from proportions zero to one with maximal change tending to zero in the stated order, take the first crossing of $1/\sqrt2$. Its overshoot is bounded by the largest step, contradicting the theorem. In the paper the passage from weighted circulant traces to box functions is substantial. I did not verify the inverse estimates, sampling lemma or that whole passage.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no immediate use. Continuously varying transfer eigenvalues do not supply a fixed clopen partition. Test this before seeking a phase bound.
