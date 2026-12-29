---
name: A reserved binomial count recovers a lattice slope
does: Turn two mesoscopic probability ratios for a rare event into a first-order ratio at one lattice step.
use_when: A branch can be classified without inspecting a sparse independent sublattice.
kind: local-to-global
field: Large deviations
status: proved
checked: CHECKED by Codex from successive binomial ratios and the strict minimum of cosh.
source: https://doi.org/10.5281/zenodo.25650536 §§10.3–10.5, pp. 19–20
found: 2026-12-26
---

## Statement

**PROVED** in the Ising argument. **CHECKED** isolated formulation. Let $N\to\infty$, $M>0$ fixed and $P_j$ be positive masses on consecutive lattice sites. Assume for $|j|\le (M+1)N$ they have the same mixture
$$
P_j=\int b_{m,q}(k+j)\,d\nu+o(P_0/N)
$$
uniformly, where $\nu$ is nonnegative, $b_{m,q}$ is binomial mass, $m\asymp N^4$, $q,1-q\ge c>0$ and $|k-mq|\le C N^3$ on its support. If $P_{\pm\lfloor MN\rfloor}/P_0\to e^{\mp r}$ then
$$
P_1/P_0=1-r/(MN)+o(N^{-1}).
$$

## Why it works

**PROVED.** Classify the branch without a spaced sublattice. Conditioning on its complement leaves independent spins. Group by neighbor sum, keep a largest group, and expose the others. This makes the classifier measurable before the last binomial count is sampled.

**CHECKED.** Let $h=\log(k(1-q)/((m-k)q))=O(N^{-1})$. The log ratio at offset $\ell$ is $-h+O((1+|\ell|)/m)$, giving $-jh+O(N^{-2})$ over the window. Reweight by $b_{m,q}(k)$ and normalize. The two limits yield $\mathbb E\cosh(MNh-r)\to1$, hence convergence in mean square of $MNh$ to $r$. Expand at $j=1$.

## Limits

A single ratio determines only one exponential moment. Small absolute errors may swamp a rare branch. The uniform mixture error must be small relative to $P_0/N$ for the slope. I did not verify the Ising classification error or its saddle-point estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A spaced link set is conditionally independent, but its staple parameters vary continuously and there is no macroscopic common binomial group. Test the number of equal conditional success probabilities before importing the slope argument.
