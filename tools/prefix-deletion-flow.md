---
name: Prefix domination by fractional edge orientation
does: Replace an upset family by vertex capacities and realize the resulting coupling on a prefix tree.
use_when: Objects are sorted factor words and deleting one of the last two symbols leaves a prefix.
kind: comparison
field: Probabilistic number theory
status: proved
checked: CHECKED by Codex on the prefix probabilities, loop convention, restricted loads and tree conservation.
source: https://hexagonmath.org/pdf/2612.08170v1 pp. 7–8, Theorem 3.1 and §4, pp. 24–26 Propositions 10.3–10.4
found: 2026-12-26
---

## Statement

PROVED reduction. Fix \(n\ge1\). Draw \(N\) uniformly on \([n]\) and seek a coupling with \(M=\prod_{p\le n}p^{Z_p}\) where the exponents are independent and \(P(Z_p\ge k)=p^{-k}\) for \(k\ge0\). Words list primes in nondecreasing order. Let \(J\) be the longest prefix of \(M\) of product at most \(n\). Set \(\alpha_p=\prod_{q<p}(1-1/q)\) over primes and let \(C_p(y)\) count integers \(\le y\) with at least two factors including multiplicities and none smaller than \(p\).

For each integer \(1\le x\le n\), place a unit edge on every prime pair \(p\le q,\ pq\le x\). Assume a nonnegative split into endpoint loads totaling at most \(x\alpha_p/p-C_p(x/p)\) at each prime \(p\le x\), counting a loop once. For \(N=rpq\) with these last two primes, retain \(r\) and the endpoint sampled by the split at \(x=\lfloor n/r\rfloor\) (use the capacity comparison at \(n/r\)). For \(N=1\) or prime retain 1. The residual \(R\) can be coupled as a prefix of \(J\), hence divides \(M\). The paper supplies the cutoff-independent split giving the larger distinct endpoint \(q\) fraction \(\alpha_q\log p/(11/10)\).

## Why it works

Fix a nonempty prefix \(a=rp\le n\). CHECKED. The smaller prime multiplicities are exact and the last is a tail, so \(P(a\preceq J)=\alpha_p/a\). Inputs beginning with \(a\) and having at least two extra symbols contribute \(C_p(n/a)\) units to \(nP(a\preceq R)\). All other contributions are the load at \(p\) restricted to edges with both primes at least the largest factor of \(r\). Positivity bounds this by the full capacity. Real cutoffs between integers only increase capacity, with graph and counts unchanged.

Send the difference \(P(a\preceq J)-P(a\preceq R)\) up the tree edge deleting the last factor. Partition into child subtrees to see conservation. Decompose the acyclic flow into paths and restore \(N,M\) conditionally at the two ends.

## Limits

Sufficiency needs only the capacities. Checking the explicit split for all sizes uses rough-number estimates, a Buchstab recursion and finite certificates in §§5–9. I did not replay those or the author's Lean project. The logarithmic split need not be rational. A separate integral flow can choose a different deletion law.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Plaquette surfaces do not come with a sorted prefix order respecting both gluing and probability mass.
