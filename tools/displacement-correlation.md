---
name: Recursive displacement from pair correlations
does: One displaced Lipschitz recursion forces finitely many separated correlations to disagree.
use_when: Averaging might make all disjoint copies look alike but nested pairs cannot be controlled.
kind: rigidity
field: Geometric group theory
status: proved
checked: Codex recomputed the variance and counted every exceptional pair. Existence of the displacement map was taken as an input.
source: https://github.com/openai/math/blob/main/preprints/Thompsons-group-F-is-nonamenable-September-23-2026/build/sections/finite-proof.tex uniform boundary proposition via https://arxiv.org/html/2610.17090v1 §8.4.3
found: 2026-12-22
---

## Statement

**PROVED** in the finite-average proof, here in probabilistic form. Let $f$ map the unit ball of a real Hilbert space into itself, be $L$-Lipschitz for $L>0$, and move every point by at least $\delta>0$. Let $D\ge2$. Random vectors $X_i,Y_{ij}$ in that ball, $1\le i,j\le D$, satisfy
$X_i=f(D^{-1}\sum_j Y_{ij})$. Suppose the expected inner products of distinct parents, distinct siblings within any one family, and each $Y_{ij}$ with $X_k$ for $k\ne i$, all lie in $[\alpha-\eta,\alpha+\eta]$. Then
\[
 \eta\ \ge\ \frac{\delta^2/L^2-4/D}{4(1-1/D)} .
\]
No independence, sign on $\alpha$, or bound beyond the ball on child versus own parent is needed.

## Why it works

**CHECKED.** Set $m=D^{-1}\sum X_i$ and $z_i=D^{-1}\sum_jY_{ij}$. By Jensen,
$\delta^2\le\|m-f(m)\|^2\le L^2D^{-1}\sum_i\|z_i-m\|^2$.
Each expected squared norm is at most $D^{-1}+(1-D^{-1})(\alpha+\eta)$. The mixed expectation is at least $-D^{-1}+(1-D^{-1})(\alpha-\eta)$ since just $D$ of the $D^2$ pairs are nested. Subtraction cancels $\alpha$.

For a uniform finite set $A$ in a group, if each required pair correlation on $A$ is the translate by a fixed $h$ of a common globally bounded $[-1,1]$ function, its average differs from that function's average by at most $|hA\triangle A|/|A|$. Thus the inequality certifies a boundary using just those translations. The source builds the recursion on dyadic partitions and chooses the resolving mesh after fixing $A$.

## Limits

The translations must be fixed before testing $A$. Need $D>4L^2/\delta^2$. A continuous self-map of a finite-dimensional closed ball has a fixed point, so a finite-dimensional discretization cannot furnish this displacement on the whole ball.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, failed for a compact finite block.** A continuous self-map on a convex compact set of block densities has a fixed point. Moreover spatial translation preserves separation and cannot transport every pair into one reference pair. No direct gap bound.
- Amenability of groups acting on rooted partitions (2026-12-22) — **ARGUED, untested.** Check whether a finite set transports both generations of disjoint pairs while preserving the normalized restriction of partitions. An invariant of the pair separating two orbits blocks this implementation.
