---
name: Nilpotence from a preserved two-letter prefix
does: Control powers of a recursive operator error without assuming that its local summands commute.
use_when: A local defect maps into a prefix subspace which it annihilates and the shorter operator preserves the first letter constraint.
kind: algebraic
field: Spin chains and quasi-Hopf algebras
status: proved
checked: Codex checked induction on the prefix spaces and a spectral counterexample.
source: https://arxiv.org/pdf/2612.37571v1 §6, pp. 51–53, (6.76)–(6.89)
found: 2026-12-31
---

## Statement

PROVED in the paper's composable tensor spaces. The same argument works on ordinary tensor powers of a vector space $W$ with $X\subset W$. Put $D_2=0$ and for $L\ge3$
$$D_L=I\otimes D_{L-1}+\delta_L,\qquad
\mathrm{im}\,\delta_L\subset F_L=X\otimes X\otimes W^{\otimes(L-2)}\subset\ker\delta_L.$$
Then $D_L^{2^{L-2}}=0$. In composable word spaces take the indicated subspaces spanned by allowed words and assume the tail operator is well-defined there and respects composability.

## Why it works

PROVED source mechanism. Reassociating the twisted first bond gives conjugation by $I+N$ with $N^2=0$ and bond $e$ satisfying $eN=0$. The new defect is $Ne$ with image in the double-prefix space annihilated by $e$.

CHECKED. $D_j$ preserves the subspace starting in $X$, directly from the recurrence. Hence $I\otimes D_{L-1}$ preserves $F_L$. Both on $F_L$ and modulo it, $D_L$ acts by this tail operator. If the tail dies in $m$ steps, the first $m$ steps land inside $F_L$ and the next $m$ kill it.

## Limits

A nilpotent difference need not preserve spectra. CHECKED adding the upper off-diagonal matrix unit to the lower one changes a nilpotent matrix into the swap with eigenvalues $\pm1$. I did not check all twist identities. The exponent is only an upper bound.

## Tried on

- Yang–Mills (2026-12-31). CHECKED obstruction. A bounded self-adjoint nilpotent is zero by the spectral theorem. This cannot absorb a nonzero difference between two self-adjoint transfers in the same inner product.
