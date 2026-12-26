---
name: Grouping errors in a tagged tensor power
does: Replace a quadratic list of mismatches by a linear list retaining the entire shorter tagged tensor.
use_when: A single exceptional factor and the test location have independent tags.
kind: bound
field: Diophantine approximation
status: proved
checked: Codex checked the row identities and the sum penalty with both sets of tags.
source: "[Two position tags](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L4735-L4753) · [Ideal match and grouped errors](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L4796-L4875)"
found: 2026-12-26
---

## Statement

PROVED. Let $U,C$ have one common tensor format, $A$ be a linear test on one copy with output of a fixed new format, and $B$ the ideal output for $C$. For $m\ge2$ put
$$X_m=\sum_{k=1}^m e_k\otimes U^{\otimes(k-1)}\otimes C\otimes U^{\otimes(m-k)}.$$
In $Y$ sum the tests of $X_m$ at positions $j$, retaining $k$ and displaying a separate tag $j$ at the testing sites. In $Y_*$ keep only $j=k$, replacing $A(C)$ by $B$. For each $j$, up to local reordering and insertion of fixed tags, the error consists of
$$U^{\otimes(m-1)}\otimes(A(C)-B),\qquad X_{m-1}\otimes A(U).$$
Consequently an additive log price $H$ nonincreasing under local maps, with $H(0)=-\infty$ and sum penalty $w\log s$ on $s$ terms, gives
$$H(Y-Y_*)\le w\log(2m)+\max\{(m-1)H(U)+H(A(C)-B),H(X_{m-1})+H(A(U))\}.$$

## Why it works

CHECKED. Match the first term by setting the old tag to $j$. For all mismatches delete slot $j$ and relabel the remaining ordered list by the unique increasing bijection onto $[m]\setminus\{j\}$. This keeps their superposition. The old tag sees a different relabeling for each summand in the estimate. No physical transmission of the test tag to the old site is assumed.

## Limits

This needs an estimate for the shorter tagged object. Expanding it destroys the saving. A lower bound for the ideal tensor uses additional direct-sum structure at all sites. The library's planted-slot handles probability mixtures, where an unknown position may still be detectable. I did not check the full Witt transport construction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth testing on two replicas with one marked seam. Keep the unmarked gluing identical and compare the off-position term to the shorter tagged gluing. Reject if taking the physical contraction destroys the tag, or if the bound still pays per plaquette. An identical factor calculation for photons has no gap content by itself.
- Effective abc estimates (2026-12-26) · CITED use to make the error charge smaller than the gain from matching.
