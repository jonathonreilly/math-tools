---
name: Rank bounds with a positive inertia budget
does: Recover the rank of a positive signal from two moments of a signed matrix and a bound on the positive index of the remainder.
use_when: Good terms are positive of low rank and bad terms come in pairs of opposite signature.
kind: bound
field: Analytic number theory
status: proved
checked: Codex gave a projection proof, checked the count conversion and tested equality without the arithmetic input.
source: https://arxiv.org/html/2608.13637v2 §§3–4 and 6, Lemma 3.2 and Proposition 4.1
found: 2026-12-22
---

## Statement

**PROVED.** For finite Hermitian $G=P+Q$, $P\ge0$, $\operatorname{rank}P\le r$, $n_+(Q)\le b$ (strictly positive eigenvalues with multiplicity),
\[
 r\ge 2\operatorname{tr}P+4\operatorname{tr}Q-4b-\|G\|_F^2.
\]
In particular if $\operatorname{tr}P+2b\le N$, then $\operatorname{rank}P\ge 4\operatorname{tr}G-2N-\|G\|_F^2$. If $P$ is a sum of $s$ positive rank-one terms of trace at most one, $Q$ a pullback of a form with $b$ positive directions, $s+2b\le N$, the same lower bound holds for $s$ and
$2(s+b)\ge4\operatorname{tr}G-N-\|G\|_F^2$.

## Why it works

**CHECKED** alternate proof with two adjustable costs. Split $Q=Q_+-Q_-$ spectrally and let $E$ project onto the range of $P$. For $0<a\le c$, drop $2\operatorname{tr}(PQ_+)\ge0$. Expand the two nonnegative squares
$\|P-Q_--aE\|_F^2$ and $\|Q_+-c\,\operatorname{supp}Q_+\|_F^2$.
Since $0\le\operatorname{tr}(EQ_-)\le\operatorname{tr}Q_-$, this gives
\[
 \|G\|_F^2\ge 2a\operatorname{tr}P+2c\operatorname{tr}Q-a^2 r-c^2 b .
\]
Take $a=1,c=2$. For the last count, $4\operatorname{tr}G-\|G\|_F^2\le3s+4b$. Subtract $N\ge s+2b$.

In the paper a conjugate pair contributes $vv^\top+\bar v\bar v^\top=2(xx^\top-yy^\top)$ for $v=x+iy$. Each such pair costs at most **one** positive direction, even after nonorthogonal superposition. A multiple real point also costs one. Charge both to $b$ and keep only simple real points in $P$.

## Limits

Equality is possible for $G=E+2F$ with orthogonal projections of ranks $r,b$ and orthogonal ranges. A large rank fraction says nothing about a single exceptional eigenvalue. Replacing transpose by adjoint in the pair destroys the inertia saving. No claim here about the prime-side estimates or about a zero-free region.

## Tried on

- **Yang–Mills (2026-12-22) — CHECKED, failed as a direct gap test.** Append a single eigenvalue $1-\epsilon$ to an arbitrarily large projection. Normalized first and second moments change by $O(1/d)$ in dimension $d$, yet the exceptional mode can approach the vacuum. A trace or rank fraction loses that mode. Positive transfer weights supply no opposite-sign pairs automatically.
- **Riemann hypothesis (2026-12-22) — ARGUED, open only as a counting aid.** To improve the proportion find a sharper second moment or an extra constraint excluding the equality model. Even density one would permit isolated exceptions.
