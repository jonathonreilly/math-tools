---
name: Swap affinity under approximate reconstruction
does: Bounds the loss of thermal purity by an affinity of two sparse records and a total-variation error.
use_when: Two observed slices can be simulated separately given cheaper records, while converting errors to relative entropy costs volume.
kind: comparison
field: Probability and lattice gauge theory
status: conditional
checked: CHECKED by hand the channel argument, constants and shared-bit obstruction. The four-dimensional premise remains open.
source: https://doi.org/10.5281/zenodo.25552433 Thms. 2–3 and Cor. 5 for the three-dimensional input. https://github.com/arivero/ym-gap/blob/76f14297cc0a089842701e1cfdf0850ea1cd31e2/notes/stopped-purity.md §1. Scan §§2 and 8 for the combination and unequal cuts.
found: 2026-12-24
---

## Statement

**CHECKED.** For joint probability $`J`$ on standard Borel spaces let $`A(J)`$ be the Hellinger affinity between $`J^{\otimes2}`$ and its image swapping the two second coordinates. If applying independent Markov channels to the two records of law $`R`$ gives $`J_0`$ with $`\mathrm{TV}(J_0,J)\le\delta`$ in supremum convention, then $`\sqrt{1-A(J)}\le\sqrt{1-A(R)}+2\sqrt{2\delta}`$. For opposite slices of an even periodic chain of length $`t`$ with symmetric nonnegative transfer kernel $`T`$, finite positive traces $`Z_t,Z_{2t}`$, $`A(J)=Z_{2t}/Z_t^2`$.

**CHECKED.** More generally take a symmetric nonnegative transfer kernel on a finite reference measure space with bounded kernel, periodic path law, positive partition functions and any two distinct slices on a period $`t\ge2`$. For their law $`J_g`$ conditional on any event of probability $`p>0`$,

```math
p^2 A(J_g)\le A(J)\le Z_{2t}/Z_t^2 .
```

## Why it works

**CHECKED.** Product channels commute with the swap, hence increase affinity. Triangle inequality on normalized square roots costs two distances at most $`\sqrt{2\delta}`$ each. The square root of the joint density is $`T^{t/2}(x,y)/\sqrt{Z_t}`$. Integrating four copies around a square gives the trace. Two conditional product approximations of error $`\epsilon`$ about the two ends give $`\delta\le2\epsilon`$ by successively replacing the two conditional laws.

**CHECKED.** At time separation $`j`$ the joint density is the product of the kernels $`T^j,T^{t-j}`$ divided by $`Z_t`$. Put these two alternately around the square and repeat with the other coloring. Cauchy–Schwarz bounds the integral of the geometric mean by $`Z_{2t}`$. For restriction use $`J\ge pJ_g`$ in each of four square roots. The event need not factor across the slices.

## Limits

**CHECKED.** Shared fair-bit records give affinity $`1/2`$ even for exact reconstruction. The three-dimensional input costs $`4q\exp(-c\lfloor L/K^6\rfloor)`$ for $`q`$ square cells at mesh $`K`$ and thickness $`L`$, under the source hypotheses. Lines do not bound three-dimensional cells.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Try separating spatial walls in four dimensions. An unconditioned plaquette shared by distinct interiors breaks cell factorization. Even after that check, the record affinity must approach one. Open.
