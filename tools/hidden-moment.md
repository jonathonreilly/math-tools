---
name: Finite-difference mixture invisible to short probes
does: Construct positive laws identical on every small set of sites but with different global dependence.
use_when: There is room for a shared parameter whose higher moments escape the retained observations.
kind: counterexample
field: Probability
status: proved
checked: Scan author checked positive gauge-invariant comparison and full chi-square
source: Hexagon 2612.04549v1 [Dave Goel, §2.2 and §3, especially (4)](https://hexagonmath.org/pdf/2612.04549v1#page=7) [2026-12-20 L446–461](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L446-L461)
found: 2026-12-20
---

## Statement

Let $n=K+1$, $p=j/(2n)$ for $j\sim\operatorname{Bin}(n,1/2)$ conditioned on even or odd parity. For iid centered coordinates $z_i$ bounded by one with second moment $v>0$, tilt two independent copies by $E_p\prod_{i=1}^n(1+pz_i(X)z_i(Y))$. Both laws are strictly positive with unchanged marginals and agree on any $K$ paired coordinates. Their chi-squares against the product are $\sum_{k=1}^n\binom nk(Ep^k)^2v^{2k}$ and differ.

## Why it works

The alternating sum is an $n$th finite difference. Orthogonal subset products isolate the unmatched top moment. In the source construction group Bernoulli sites by band and distinct strips, then condition on the common mosaic. The conductivity response $1/[1-(1-\kappa^{-1})p]$ for contrast $\kappa>1$ sees higher moments.

## Limits

Low-order observations include all translates. A model identity restricting the hidden parameter could defeat the example.

## Tried on

- Yang–Mills mass gap (2026-12-20): Worked as a falsifier for generic positive gauge laws using disjoint Haar plaquettes with half-traces and $v=1/4$. No Wilson realization is asserted.
