---
name: Exact confidence envelope from population escape
does: Find the best worst-case coverage and the least radius needed on every bounded sample set.
use_when: Rare unseen observations can move a parameter far while most of the population stays fixed.
kind: bound
field: Mathematical statistics
status: proved
checked: Codex checked both probability inequalities including atoms and the endpoint caveat
source: https://arxiv.org/pdf/2612.40279v1 §3 Theorem 2 p. 7
found: 2026-12-26
---

## Statement

PROVED · Let \(n\ge1\) observations be i.i.d. from a nonempty family \(\mathcal F\) of probability laws on \(\mathbb R^d\), and \(T:\mathcal F\to\mathbb R^k\). Write \(B_M\) for a closed origin ball. Define \(\epsilon\) as the supremum of \(\lambda\in[0,1)\) such that for each finite \(M\), \(T\) is bounded on \(\{F:F(B_M)\ge1-\lambda\}\), zero if none. A region is locally bounded if all its values for samples in \(B_M^n\) lie in one finite ball for each \(M\). Over such measurable regions,
\[
 \sup_C\inf_{F\in\mathcal F}\Pr_F(T(F)\in C)=1-(1-\epsilon)^n.
\]
For \(0<\alpha<1\) set \(h(M)=\sup_{F(B_M)>\alpha^{1/n}}\|T(F)\|\) with empty supremum zero. Uniform coverage \(\ge1-\alpha\) is attainable iff \(h(M)\) is finite for every finite \(M\). Then \(B_{h(\max_i\|X_i\|)}\) works, and every valid region needs an enclosing radius at least \(h(M)\) on \(B_M^n\).

## Why it works

CHECKED · If all observations fall in \(B_M\) with probability greater than the failure budget, the outputs there cannot all exclude \(T(F)\). This forces the radius. Conversely failure of the stated ball implies \(G(\max_i\|X_i\|)\le\alpha^{1/n}\), where \(G\) is the radial CDF. Even with atoms \(\Pr(G(\|X\|)\le u)\le u\), so independence gives at most \(\alpha\). The definition of breakdown places the transition at \(1-\epsilon\) for the radial mass threshold.

## Limits

The strict inequality in the envelope handles boundary attainment. The supremum need not be achieved. The objective concerns local radii around a fixed origin and permits procedures that are not translation equivariant. I did not check all restricted-family moment computations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Worked as a limit on data-only tests. For unconstrained nonnegative importance weights take \(F=(1-p)\delta_1+p\delta_L\). At any \(p>0\) the log mean is unbounded as \(L\to\infty\), giving zero breakdown. To use sampled partition ratios require a proved tail envelope uniform in cutoff first. Actual compact fixed-volume weights need separate bounds. This example does not decide the Wilson estimate.
