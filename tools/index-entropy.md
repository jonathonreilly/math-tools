---
name: Complete entropy contraction from a finite-index gap
does: Turn an amplified bimodule gap into a relative entropy rate with logarithmic index loss.
use_when: A semigroup fixes a nontrivial subfactor and ancillary systems matter.
kind: decay-and-gaps
field: Operator algebras
status: proved
checked: none
source: [arXiv 2612.15001](https://arxiv.org/abs/2612.15001) Thm 3.5, [2026-12-10 L19–26](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-10-luna.md#L19-L26)
found: 2026-12-10
---

## Statement

Let $N\subset M$ be finite factors, $N'\cap M=\mathbb C$, $1<I=[M:N]<\infty$. For a continuous $N$-bimodular quantum Markov semigroup $e^{-tL}$ with fixed algebra $N$, let $\lambda$ be the bottom of the symmetric part of $L$ on $L^2(M)\ominus L^2(N)$. Then $\lambda>0$. For every finite tracial ancillary algebra, normal state density $\rho$, amplified predual evolution $\rho_t$ and amplified trace expectation $E$ onto $N$, $D(\rho_t\|E\rho)\le e^{-2t\lambda/(\log I+2.382)}D(\rho\|E\rho)$.

## Why it works

Finite index bounds a density relative to its conditional expectation after amplification. Compare entropy production to the gap using that domination.

## Limits

Index growth degrades the rate. Reducible inclusions need separate hypotheses.

## Tried on

- Yang–Mills mass gap (2026-12-10): Open. Test irreducibility and bounded index before looking for a Wilson semigroup. Those structural inputs are missing.
