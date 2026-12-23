---
name: Outermost-spin subtraction for finite-range eigenoperators
does: Eliminate coefficients of a proposed conserved local sum by varying a uniquely reached exterior spin.
use_when: Operator terms can be grouped by a common flip pattern and maximal width.
kind: rigidity
field: Mathematical physics
status: proved
checked: none
source: 2612.32158 [Z. C. Tu, Theorem 1 and Lemmas 3–6](https://arxiv.org/pdf/2612.32158#page=6) [2026-12-22 L388–393](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L388-L393)
found: 2026-12-22
---

## Statement

For the zero-field cubic Ising model take $0<K_x,K_y,K_z<\infty$. On a periodic square layer of side $L$ use $T=e^{B/2}e^{h\sum_iX_i}e^{B/2}$, $h=\operatorname{artanh}(e^{-2K_z})$, $B=\sum_i\sum_{j\in\{x,y\}} K_j Z_i Z_{i+e_j}$ where $i$ runs over sites and $X,Z$ are Pauli matrices. For $L>2(r+4)$, if $Q\ne0$ is a linear combination of positioned Pauli strings each lifting to coordinate spans at most $r$, $TQT^{-1}=\lambda Q$ forces scalar $Q$ and $\lambda=1$. Within one independent flip sector, if dependence on a new exterior sign $\sigma$ has the form $A+B e^{c\sigma}$ with $A,B$ independent of it and real $c\ne0$, equality to a sign-independent target forces $B=0$.

## Why it works

Choose a maximal diagonal span in the Pauli expansion. A spin just beyond its extreme has a unique predecessor in the extreme layer. Subtracting the two sign choices isolates $2B\sinh c$. The one-ended terms need their own extremal step.

## Limits

Global reversal is outside the class. Unique geometric incidence must also isolate a coefficient in the chosen representation.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Vary one outer link and project onto an irreducible character. A second term with the same character can cancel it. Fixed-range rigidity would miss approximate modes on growing supports.
