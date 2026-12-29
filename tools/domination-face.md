---
name: A Borel face that fails barycentric closure
does: A diffuse mixture of distributions outside a domination face can have its mean inside it, reversing Jensen for a bounded concave function.
use_when: Concavity and measurability are being used to pass from finite mixtures to a continuum of phases.
kind: counterexample
field: Probability and convexity
status: proved
checked: CHECKED by Codex by direct integration and a countable-mixture exclusion
source: https://doi.org/10.5281/zenodo.25656421 §§2–4, pp. 3–6
found: 2026-12-26
---

## Statement

PROVED. Index the countable probability simplex by (n,j)∈N², starting at zero. Put w_n=2^{−n−1}, b_{nj}=w_n/(n+1), F={p : p≤Cb coordinatewise for some positive integer C}, and H=1 outside F, 0 on F. H is Borel, concave on the simplex and vanishes at every point mass. For uniform x∈[0,1) put
\[
P_{nj}(x)=w_n\,1_{\{j=\lfloor(n+1)x\rfloor\}}.
\]
Then H(E P)=0 and E H(P)=1.

## Why it works

CHECKED. F is a countable union of closed coordinate boxes. Domination of a strict convex combination of nonnegative distributions implies domination of each constituent after division by its weight. Thus any positive weight outside F forces H of the combination to be one. Every P sums to one and has occupied-coordinate ratios n+1. The mean equals b on j≤n and zero elsewhere. The same x drives every row, so no independence is needed.

## Limits

Every positive atom of a countably supported mixture is dominated by a multiple of its barycentre. Hence this example needs a diffuse mixing component. H is discontinuous, as finite truncations with the remaining mass put in one cell have value zero. The paper credits a related example to Remling. I did not replay its Lean proof.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Use to audit an interchange of a nonlinear bound and a diffuse phase decomposition. Kill this objection by proving upper semicontinuity for the relevant concave quantity in a topology supporting barycentric approximation, or by deriving the estimate from linear matrix elements. No flaw identified in the cited spectral argument.
