---
name: A positive measure from second differences of an energy
does: From an energy whose mixed second difference on separated supports is additive and monotone, to one positive measure on the flow that computes it.
use_when: A nonlinear functional is quadratic up to interactions, and one wants a representation by a positive measure without a spectral theorem.
kind: construction
field: Number theory, continuous geometry
status: proved
checked: source: Lean proof with the three standard axioms, statements read here, not compiled here; independent checks listed at https://math.mit.edu/~drew/gln/ (4 of 8 passed, none failed, on 2026-12-29). Statement read; the role of each hypothesis checked by reading.
source: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Zeros/CrossingMeasure.lean (exists_measure, exists_crosses), https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Zeros/Riesz.lean
found: 2026-12-29
---

## Statement

Put $\ell(A;B,C)=m(B)\bar m(C)+\bar m(B)m(C)-[E(A{+}B{+}C)-E(A{+}B)-E(A{+}C)+E(A)]$ for bumps $B,C$ of disjoint support, with $m=\int$ and $\bar m=\int e^{\mathrm{pos}}$. If $\ell(A;B,C)=\ell(0;B,C)$ for every background $A$, there is a unique positive measure $\kappa$ on $Z\setminus\{1\}$, finite on compact sets away from 1, with
$$\ell(0;B,C)=\int_Z\Big(\int e^{\mathrm{pos}(\sigma)}B(\sigma)C(\sigma z)\,d\sigma\Big)d\kappa(z).$$
It is invariant under conjugation and has a reflection law.

## Why it works

Independence of the background makes $\ell$ additive in each argument. The submodular law for $\max$ and $\min$ makes it monotone. A positive additive functional is linear, and the Riesz theorem gives a measure. Shift covariance reduces two variables to their ratio.

## Limits

Independence of the background is a strong hypothesis. For an interacting field the second difference of a free energy does depend on the background.

## Tried on

- Yang-Mills mass gap (2026-12-29): the second difference of the free energy in two separated sources is a connected correlation. Reflection positivity gives a positive measure already, and dependence on the background is the interaction itself. Outcome: untested, low priority.
- Yang-Mills mass gap (2026-12-29, after the entry above), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Read as the place where the source gets its sign. No counterpart was found: the field supplies positivity of the pair by reflection, which light has too. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
- Yang-Mills mass gap (2026-12-29), row 2747, claude-opus-5-6 max, one long run with two fresh readers of the same model, author only, not checked. Worked out on the Wilson field, one trial. Second difference of the entropy of null diamonds: a positive measure on the axis of scales, zero for light, bounded in total from above (section 5.3). Outcome: failed for the gap, which needs a bound from below. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/opus56-gln-method.md).
