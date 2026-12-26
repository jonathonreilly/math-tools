---
name: Finite return expansion with a spread source
does: Reduce a long return tail to a single energy estimate on mass already diffused for many steps.
use_when: A periodic environment repeats, reversibility fails and summing the full Green function is unsafe.
kind: decay-and-gaps
field: Probability and statistical mechanics
status: proved
checked: CHECKED by hand here by completing the quadratic and counting powers for general K
source: [Family 271, §5, finite expansion and long-return bound](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Blochs-Law-for-Finite-Range-Heisenberg-Ferromagnets-in-Three-Dimensions-October-5-2026/bloch-law-heisenberg.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $U$ be a finite nonnegative matrix with row and column sums at most one, acting on columns, missing mass killed. Put $\eta=e_i$, $Q=(U+U^*)/2$, $A=I-Q$. Write $q$ for return to $i$ after at least one step before killing, starting at $i$, and $f$ for hitting probabilities including time zero. For integer $K\ge1$ let $y=f-\sum_{n=0}^{K-1}Q^n\eta$, $E_y=\langle y,Ay\rangle$. Then $\|y\|_\infty\le K+1$ and
\[
 q\le\sum_{n=1}^{2K-1}(Q^n)_{ii}+2\langle Q^K\eta,y\rangle-E_y.
\]
CHECKED corollary. If on this bounded test class $|\langle Q^K\eta,z\rangle|\le b\sqrt{\langle z,Az\rangle}+\epsilon$, the remainder costs at most $b^2+2\epsilon$. An inequality valid just on $y$ suffices.

## Why it works

CHECKED. $(I-U^*)f=(1-q)\eta$ so $1-q=\langle f,Af\rangle$. Put $s=f-y$. Then $As=\eta-Q^K\eta$ and $\langle f,\eta\rangle=1$. Expand $2\langle f,\eta\rangle-\langle f,Af\rangle$. The constant becomes $\langle s,\eta+Q^K\eta\rangle=\sum_{n=0}^{2K-1}(Q^n)_{ii}$. Cancel one. This even yields equality for this chain. Extra killing in the return test alone gives the upper bound.

PROVED application. Split the last period in both directions, pair propagated mass with the backward test on the same time slice and average over its middle third. If slice flow energy is at most $C(K\beta)^{-1/2}$ and integrated test energy at most $E_y$ per direction, Cauchy–Schwarz gives $b^2\le3C K^{-1/2}\beta^{-3/2}$ before discarded slices.

## Limits

Do not replace the finite sum by first-return probabilities. A closed constant mode can make a pure dual norm infinite. I did not reprove the paper's diffusion, sparse geometry or discarded-slice estimates. Its limit sends $\beta$ to infinity first at fixed $K$.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, open as an auxiliary estimate. Try the centered propagation of a two-copy odd seam observable after a fixed physical smoothing time. Kill the attempt if the spread source retains an invariant component or its dual cost grows with the cutoff. A single return estimate cannot control the spectral multiplicities by itself.
