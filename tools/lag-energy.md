---
name: Energy control by distinct contact lags
does: Bound total squared signal by a count of positive interaction lags independent of history length.
use_when: Long separations have a sign only after subtraction and mixed short-range terms have no sign.
kind: bound
field: Complex dynamics and potential theory
status: proved
checked: Codex derived an explicit constant by splitting blocks into two parities. The rational-map rigidity proof was not independently verified.
source: https://hexagonmath.org/2612.05773v1 §13, energy lemma in A bound in terms of intersections
found: 2026-12-22
---

## Statement

CHECKED Hilbert-space version of the PROVED energy estimate. In a real Hilbert space index two families $a_i,b_i$ by a finite integer interval. Set $p_i=a_i-b_i$. Suppose $\|a_i\|^2,\|b_i\|^2\le B$, $v_i\ge0$, $\|g\|^2\le4\gamma$, $\langle p_i,g\rangle\ge v_i/2$. Fix integer $q\ge1$.

1. For $j-i\ge q$, require $\langle p_i,p_j\rangle\le0$.
2. For $0<j-i<q$, if either $\langle a_i,a_j\rangle>0$ or $\langle b_i,b_j\rangle>0$, require $j-i$ to belong to a fixed set of $P$ lags.

Then $\sum_i v_i^2\le128B\gamma(1+2P)$. No sign is needed on mixed pairs.

## Why it works

Partition into blocks of length $q$. Inside a block each index has at most $2P$ positive neighbors in either family. Expand the weighted squared norm and use $2v_iv_j\le v_i^2+v_j^2$. Each family costs at most $B(1+2P)\sum_{\rm block}v_i^2$, so their difference costs at most four times this. CHECKED nonadjacent blocks have nonpositive pairing. Sum each parity and then use the squared triangle bound with factor two. For $S=\sum v_i^2$, this gives $S^2/4\le4\gamma\|\sum v_i p_i\|^2\le32B\gamma(1+2P)S$.

The paper uses Dirichlet energy. Subtract the Green function of a common small disk from each of two nested-domain Green functions with the same pole. This bounds the individual energies. The difference is subharmonic where sufficiently late domains sit. Positive short pairings require mutual boundary contacts by the harmonic-measure charge formula. Pair against an ambient Green function clipped at $4\gamma$.

## Limits

Count distinct offsets, not pairs. Many contacts at one offset are cheap. A single positive pair at every offset destroys this saving. Uniform energy and the lower pairing are separate analytic tasks. I checked the algebra, without re-establishing the thick-domain estimates, limiting inverse branches or density of hyperbolicity.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth trying for **subtracted** seam responses with a common comparison state. CHECKED a failure of the simplest time-translate choice. For a positive self-adjoint contraction $T$ and $p_i=T^i v$, $\langle p_i,p_j\rangle=\|T^{(i+j)/2}v\|^2$, strictly positive if $Tv\ne0$. A fixed difference $v=(1-T)u$ has the same problem. Look for cancellations between scale-dependent subtractions before taking norms. Require bounded $B,\gamma,P$ as the mesh shrinks.
- ARGUED — relevant to recurrence obstructions in measurable rigidity of holomorphic dynamical systems. The paper itself claims the rational-map case.
