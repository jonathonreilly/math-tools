---
name: Entropy maximizers factor across a chain separator
does: Forces conditional independence at a separator even with a quadratic penalty coupling both sides.
use_when: Monotone binary labels obey a lattice inequality and exact global balance destroys it.
kind: local-to-global
field: Comparison complexity
status: proved
checked: CHECKED by Codex by comparing the two conditional laws and their mutual information
source: https://arxiv.org/pdf/2612.41261#page=9 (Lemma 2.2(iii), pp. 9–10, specialized to fixed side marginals)
found: 2026-12-26
---

## Statement

**PROVED (separator step).** On a finite poset let $A,U,B$ partition the vertices, with $U$ a chain and no cover relation directly between $A$ and $B$. Let $\mu$ be a law on isotone bit assignments extended by zero to the cube, satisfying $\mu(x)\mu(y)\le\mu(x\wedge y)\mu(x\vee y)$. Fix its $AU$ and $BU$ marginals. Among such laws, for any fixed $c\in\mathbb R$, $w_i\ge0$, $\gamma\ge0$, the unique maximizer of
$$H(\mu)-\gamma\,\mathbb E_\mu(\textstyle\sum_i w_iX_i-c)^2$$
is the product of the two conditional laws given $U$, mixed by the common marginal. Additional terms depending only on the fixed marginals do not affect this conclusion.

## Why it works

**CHECKED.** Marginalization preserves log-supermodularity (Lemma 2.2(i)). Multiply the two side densities and divide once by the separator density on its positive support. For two positive assignments the separator words are comparable, so the denominator cancels exactly in the lattice inequality. Legality holds edge by edge. Conditional positive association (Lemma 2.2(ii)) makes the cross covariance of the two weighted side sums nonnegative. Removing it cannot raise the squared penalty. Entropy increases by the conditional mutual information, strictly unless already independent.

## Limits

An antichain separator need not cancel. A hard weight constraint can forbid the product. The source's large arithmetic case analysis for comparison counts is outside this check.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for raw links. Even a centre-valued plaquette with two signs fixed can prefer opposite signs for the other two, violating the required lattice inequality. No chain of separator states is supplied by gauge invariance.
