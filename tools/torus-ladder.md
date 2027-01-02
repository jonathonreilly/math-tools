---
name: Removing aspect ratios by a ladder of periodic boxes
does: Convert an excited trace bound valid only at long times to a shape-independent periodic local limit.
use_when: Any axis can be time but only if it is comparable to the longest side.
kind: local-to-global
field: Statistical mechanics
status: proved
checked: Codex checked the ladder, rounding and dimension-dependent prefactor by hand
source: https://github.com/altair-veyr/su2-3d-lattice-gap/blob/5c88519c8559e01e7922325afd29680813f8ca6d/paper-new-2026-v3/paper.pdf §4, pp. 12–13, Lemmas 4.1–4.2 and Theorem 4.3
found: 2026-12-26
---

## Statement

PROVED for $d=3$, CHECKED for $d\ge2$. For each axis of a periodic $d$-box let the fixed transverse section $S$ have positive trace-class transfer $T$ with simple largest eigenvalue $\lambda>0$ and $R_t=\operatorname{Tr}(T/\lambda)^t-1\le e^{-\mu t}$ for integer $t\ge\lceil\max(S)/2\rceil$ when $\min(S)\ge b$, $\mu>0$. Suppose the same local observable of norm $M$ has expectation $\operatorname{Tr}(T^{y-h}K)/\operatorname{Tr} T^y$ at length $y>h$, with $0\le h\le\tau$ integral, $K$ independent of $y$, $\|K\|\le M\lambda^h$ in each direction. Assume support embeds throughout. If every side is at least $a\ge\max(b,6,6\tau)$ the expectations have a common large-box limit and their distance to it is at most
\[
 2d(d+1)M e^{-\mu(a-\tau)}/(1-e^{-\mu a/6}).
\]

## Why it works

CHECKED. Separate the top projector. The numerator tail and the denominator correction each cost at most $M R_{y-h}$. Changing one side between lengths $\ge x$ therefore costs $4M e^{-\mu(x-\tau)}$ if all other sides are in $[b,4x/3]$. Reduce the longest side to the second longest in one move. Reduce the tied pair to the third longest, and so on, reversing ladders $x\mapsto\min(z,\lfloor4x/3\rfloor)$ built from the smaller endpoint. Finally grow a cube to infinity. The starting values of consecutive rungs are separated by at least $a/6$, even with a truncated last step. The cube comparison proves Cauchy convergence. Summing $1+\cdots+d$ geometric bounds proves the claim.

## Limits

A bound on just the second eigenvalue does not control $R_t$. No uniqueness among arbitrary boundary conditions follows. A uniform error for physical observables needs uniform insertion norms as well as a physical rate.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED for bounded observables conditional on the rectangle-tail hypotheses, with factor 40 in four dimensions. First try a renormalized smeared energy insertion. If its normalized operator norm diverges as the mesh shrinks, this estimate alone fails for that field.
