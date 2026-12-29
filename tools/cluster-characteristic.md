---
name: Comparing characteristic functions by newly connected pairs
does: Controls smeared spin laws by two-point differences even when a comparison of full laws is too expensive.
use_when: A monotone coupling coarsens a random partition whose clusters carry independent fair signs.
kind: comparison
field: Ising models and random partitions
status: proved
checked: CHECKED by Codex by hand by charging each newly joined pair once. The near-critical scaling arguments were not verified.
source: https://doi.org/10.5281/zenodo.25643977 §3.7 Lemma 3.15 pp. 24–25
found: 2026-12-28
---

## Statement

**PROVED.** On a finite graph with zero external field let $0\le J_e\le J'_e$ be ferromagnetic Ising interactions. For real $f_x$ and $\Phi_J=E_J e^{i\sum_x f_x\sigma_x}$,
$$
|\Phi_{J'}-\Phi_J|\le
\sum_{\{x,y\},x\ne y}|f_x f_y|\big(E_{J'}\sigma_x\sigma_y-E_J\sigma_x\sigma_y\big)
$$
over unordered pairs.

## Why it works

**CHECKED.** Use the **CITED** monotone random-cluster coupling. Conditional on the partition the transform is $\prod_C\cos(\sum_{x\in C}f_x)$ and pair correlations are connection probabilities. Merge two blocks at a time. The absolute change is bounded by $|\sin a\,\sin b|\le |a||b|$ for the two block sums. Charge their cross pairs. Precisely the newly connected pairs pay once, irrespective of the merge order. The proof works for any coupled refinement with independent symmetric signs.

## Limits

**CHECKED.** External fields generally bias the signs. This bounds characteristic functions and gives no total variation estimate by itself.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** Try only if a surface representation has an actual refinement coupling and a product conditional transform. A negative representation weight or a nonfactorizing intertwiner kills the direct transfer. No such Wilson coupling was obtained.
