---
name: First-letter rigidity by polar extraction
does: Force two left multipliers to agree from identities on signed words with no repeated labels.
use_when: Martingale endpoints control independent blocks, but taking powers reuses a block.
kind: rigidity
field: Operator algebras
status: proved
checked: Codex checked the reduced-word collision count and a direct trace-integral alternative for the final step.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vanishing-of-higher-bounded-Hochschild-cohomology-September-23-2026/paper.pdf §§3–4, ordered blocks, polar extraction and spectral conclusion
found: 2026-12-22
---

## Statement

PROVED. Let $(N,\tau)$ be a finite von Neumann algebra with faithful normal tracial state. Let $R:N\to N$ be bounded complex linear, continuous at zero in $L^2$ on every operator norm ball. Let $g_j$ be countably many unitaries whose nonidentity reduced words have trace zero. If $R(w)=aw$ or $bw$ according as the first letter is positive or negative for every nonempty signed word with pairwise distinct **unsigned** indices, then $a=b\in N$. No freeness from $a,b$ is needed.

## Why it works

Form $s_r=r^{-1/2}\sum_{j\le r}g_j$. In products of blocks $s_r(s_r^*s_r)^d$, each block reduces internally to an odd alternating word starting and ending positive. No cross-block cancellation occurs. CHECKED. At fixed original degree $L$ each length-$q$ reduced word has coefficient $\le3^L r^{-q/2}$ by marking canceled pairs with opening/closing positions and the survivors with a third mark. There are $O_L(r^{q-1})$ surviving words repeating an index. Their $L^2$ cost is $O_L(r^{-1/2})$, and the free length-$q$ norm inequality costs a factor $q+1$. Discard only repetitions surviving reduction.

In a tracial ultrapower $s=[s_r]$ has $\|s\|\le2$. The law of $s^*s$ has Catalan moments by noncrossing pairs and no atom at zero (density $\sqrt{(4-x)/x}/(2\pi)$). Approximate $s(s^*s+\epsilon)^{-1/2}$ by blocks then let $\epsilon\downarrow0$ in $L^2$. The polar unitary $V$ now has multiplier $a$ on every positive power, $b$ on every negative one.

PROVED. For $H_m(z)=\sum_{k=1}^m z^k/k$ the imaginary part on the circle is bounded by $1+\pi$ by splitting at $1/|\arg z|$ and Abel summation. Apply the map to $H_m(\lambda V)-H_m(\lambda V)^*$ to bound $(a-b)\Re H_m(\lambda V)$ uniformly in unit $\lambda,m$. The real part is at least $\cos(1)\sum_{k\le m}1/k$ on a rotated arc of length $1/m$. Multiply on the right by the local inverse. CHECKED alternative. Instead of partitioning, integrate $\|(a-b)1_I(V)\|_2^2$ over all rotations of one such arc. Both the upper bound squared and $\|a-b\|_2^2$ acquire exactly its normalized length by traciality, so the latter vanishes.

## Limits

Operator-norm boundedness is essential to the harmonic polynomial test. Continuity on balls is needed to reach the polar powers. No independent verification of the entire Hochschild reduction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The rigid identity supplies equality, with no quantitative strict contraction. Reversing a Wilson path also reuses its unsigned labels.
