---
name: Counting winding cycles after random contraction
does: Convert failure on a randomly contracted torus into a weighted sum of disjoint path events.
use_when: Some edges are free to traverse and their clusters have an exponential radius tail.
kind: counting
field: Percolation and quantum error correction
status: proved
checked: CHECKED by Codex — verified lift independence, the half-error inequality and the exponential tilt.
source: https://hexagonmath.org/2612.05712v1 — §§3–5, Decomposition, Counting and proof for one error component
found: 2026-12-22
---

## Statement

PROVED. On the nearest-neighbor square torus of integer side $L\ge4$ erase edges $R$ independently at rate $e<1/2$. Given $R$, errors $E$ off $R$ are independent with probabilities at most $q\le1/2$, arbitrary on $R$. Work mod two. Choose any $C$ minimizing $|C\setminus R|$ with $\partial C=\partial E$. Write $\tau(x)=P_e(0\leftrightarrow x)$ on the infinite square lattice, $\chi_s=\sum_x e^{s|x|_1}\tau(x)$, $r=\lfloor L/2\rfloor-1$, and $\theta(r)$ for its sup-radius arm probability. For $s>0$ with $b=8\sqrt{q(1-q)}e^s\chi_s<1$,
$$P(E+C\text{ has nonzero homology})\le L^2\theta(r)+L^2 e^{-sL} b/(1-b).$$

## Why it works

Except for the first cost every erased component fits in a radius-$r$ chart about each member. Contract them. The residual even graph splits into simple cycles including loops and parallel pairs. Lifts differ only by erased cycles, all null. At least one lift is nontrivial. CHECKED. Toggling that lift cannot lower cost, so at most half its paid edges belong to $C$, hence at least half to $E$. Conditional binomial cost for length $m$ is at most $(2\sqrt{q(1-q)})^m$.

Code the cycle by start, unit steps and displacements $x_i$ within distinct components. Thus connections have disjoint witnesses. Apply BK (CITED) without conditioning on small components. Nonzero winding implies $m+\sum |x_i|_1\ge L$. Insert the exponential tilt to get $L^2e^{-sL}(4e^s\chi_s)^m$ before the error cost.

CHECKED extension by hand. On a rectangular grid of width $w$ and height $n$ in edges, observe binary vertex differences with iid erasures of rate $e$ and a random error set independent of the erasures satisfying $P(S\subseteq E)\le r^{|S|}$ for every fixed set. The vertex values on the bottom are given and the top values have one unknown common flip. Minimize retained inconsistencies over labels and this flip. A wrong flip forces a left-to-right dual path separating the two labelings. Toggling across it shows at least half its $m$ paid edges are errors, at cost at most $2^m r^{m/2}$. The simple path has $m+1$ disjoint erased runs, $n$ possible starts and displacement $w+1$ counting the two exterior half-cell offsets as part of the dual grid. The same sum gives failure probability at most $n\chi_s e^{-s(w+1)}/(1-8e^s\chi_s\sqrt r)$ for positive denominator.

## Limits

Subcritical exponential decay is CITED. Arbitrary dependent erasures need a substitute for BK. No check of the converse or general code extension.

## Tried on

- Yang–Mills (2026-12-22) · CHECKED by hand. The method worked as a falsifier. A [strip of plaquette comparisons](../work/2026-12-22/b04/strip.md) still decodes the matching of two Wilson histories below half independent erasure. Color the errors before using the disjoint erased runs. This avoids assuming independent plaquette defects. Giving the observer the strip therefore spoils a small upper bound on prediction variance. The unaugmented slice estimate stays open.
