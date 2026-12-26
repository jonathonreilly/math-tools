---
name: Antipodal mixing of constrained projector decompositions
does: Forces a large diameter partition number despite loss of a few linear coordinates.
use_when: An odd choice of two disjoint spectral ranges is continuous but their pure-state decompositions and labels need not be.
kind: bound
field: Convex geometry and topology
status: proved
checked: CHECKED by Codex by a dimension count, norm estimate and independent sampling at the balanced point.
source: https://hexagonmath.org/2612.08201v2, Sections Every hyperplane projection of the real projector example, lower bound, and Projector sets and their constant-width completions, first proposition
found: 2026-12-26
---

## Statement

PROVED. For $\mathbb F=\mathbb R$ or $\mathbb C$, $k\ge2$, take the real Hilbert space $V$ of traceless self-adjoint $k$-square matrices, inner product $\mathrm{tr}(AB)$. Let $W\le V$ have codimension $c\le\dim_\mathbb R\mathbb F$, dimension $m$. For any linear contraction $T$ to Euclidean space isometric on $W$, the set $Y=\{T(qq^*-I/k):\|q\|=1\}$ has diameter $\sqrt2$ and cannot be covered by $m$ sets of strictly smaller diameter.

## Why it works

On $S(W)$ normalize the positive and negative parts of $A$ separately to trace one, obtaining $Q_\pm$. They swap under negation, have orthogonal ranges and the same projection $H$ onto $W^\perp$ with $H(I)=0$. Decompose each into pure states preserving $H$ term by term. CHECKED a support of rank at least two admits at least 3 real or 4 complex-case real parameters, exceeding $1+c$. A nonzero perturbation preserving the constraints reaches lower rank in both directions. Opposite rays attain the diameter.

Assume $m$ labels. Use finite antipodal nets, choosing decompositions only at nodes and swapping at antipodes. Mix their label distributions by a continuous equivariant partition of unity. The difference is odd in a zero-sum space of dimension $m-1$, so Borsuk–Ulam gives equality. Independent draws then agree with probability at least $1/m$. CHECKED $I-T^*T$ kills $W$, so the squared distance deficit from 2 is at most $2|q^*p|^2+\|H(qq^*-pp^*)\|^2$. Its expectation tends uniformly to zero by continuity of the heights and of $Q_\pm$, since expected overlap is the trace of the product of the two mixed densities. Same labels impose a uniform positive deficit, a contradiction.

## Limits

No measurability of a coloring is needed on a finite net. One more constraint can leave no perturbation in rank two. This only proves the lower bound. I did not check the explicit upper covers.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct gap implication. A finite list of observables could be tested for indistinguishable states, but coincidence of heights supplies no action or energy separation.
- Borsuk’s partition problem in small dimensions (2026-12-26) — PROVED this supplies dimension plus one for orthogonal projections. ARGUED exceeding that number needs another obstruction, since the odd-map dimension count ends there.
