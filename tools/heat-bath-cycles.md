---
name: Cycle threshold for essential heat-bath spectrum
does: Determines exactly where the discrete low spectrum can end from edge redraw rates and the gauge quotient.
use_when: A finite system still has continuous link variables and one wants genuine low eigenvectors.
kind: decay-and-gaps
field: Probability and operator theory
status: proved
checked: Codex checked compactness of complete update words, the norm bound and the Weyl sequence.
source: https://doi.org/10.5281/zenodo.25551775 Theorem 1 and Corollaries 3–4
found: 2027-01-01
---

## Statement

PROVED. On a finite graph allowing loops and parallel edges use links in an infinite second-countable compact group, with density bounded above and away from zero relative to product Haar. Require gauge invariance at all vertices except a set $U$, and restrict to functions with this invariance. Each edge $e$ has positive redraw rate $c_e$. The bottom of essential spectrum of $\sum c_e(I-P_e)$ is the minimum total rate $g$ on either a simple cycle or a nonempty simple path between two distinct vertices of $U$. With no such set the space consists of constants. Below $g-\epsilon$ only finitely many spectral dimensions occur for every $\epsilon>0$.

## Why it works

CHECKED. Normalize by $C=\sum c_e$ and take powers of the random redraw operator $P=\sum c_eP_e/C$. A word whose untouched set is a forest with at most one exceptional vertex per component gives a compact operator on the invariant space. Redrawn final coordinates have bounded density given initial data by successive conditional densities. Average the final configuration by independent vertex rotations allowed by the symmetry. The untouched edges now have product Haar by peeling leaves toward the exceptional vertex or a chosen root. The other coordinates retain the density bound. Hence the invariant operator has a bounded kernel. The norm modulo compact operators of $P^n$ is at most the probability of missing a whole witness, at most the number of witnesses times $(1-g/C)^n$.

For the reverse bound take orthonormal characters of the product on a minimizing cycle or path, using distinct irreducibles. They remain weakly null under the equivalent density, with norms bounded below. Updating an edge outside the witness fixes each function. Updating one inside gives a term tending to zero in norm, since at fixed other coordinates the transported characters are orthonormal for Haar and the conditional density is bounded. Dominated convergence and normalization give a Weyl sequence at $g$.

## Limits

A small positive eigenvalue can be arbitrarily far below this threshold. The comparison uses density bounds separately on each finite graph, without volume uniformity. The group must supply infinitely many characters.

## Tried on

- Wilson heat bath (2027-01-01), CHECKED. For lengths at least four and unit rates the threshold is 4 on invariants and 1 on the whole space. A spectral witness at $R/V<4$ in the invariant sector therefore belongs to a finite sum of eigenspaces. The same holds for the circle.
