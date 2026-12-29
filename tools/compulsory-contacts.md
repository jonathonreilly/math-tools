---
name: Compulsory samples from a positive dependence of active gradients
does: Prove every exact finite design must include the union of contacts of competing worst cases.
use_when: Several configurations attain the same continuous optimum but touch the tolerance at different sites.
kind: bound
field: Optimal sampling
status: proved
checked: Deletion argument, finite-grid caveat and perturbation quantifiers by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/03_MS03_V55/MS03.pdf pp. 4–6, Theorem 3.1 and Proposition 4.1
found: 2026-12-26
---

## Statement

PROVED local argument, abstracted from the switch proof. Suppose an optimum $D$ on a compact observation interval is attained at $x_*\in\mathbb R^m$. Locally encode the parameter domain by finitely many smooth nonnegative slacks, the observations by $|R(x,t)|\le\tau$ with $\tau>0$, and strict improvement by making a specified list of length slacks positive. Assume $R$ is continuously differentiable in $x$ near $x_*$ at each fixed site and that all slacks used in the perturbation are smooth. Assume these length slacks vanish at $x_*$ and that there are only finitely many contacts. Include all active domain slacks, one signed slack $\tau-\operatorname{sign}(R(x_*,t))R(x,t)$ per contact, and those length slacks. If their $m+1$ gradients have rank $m$ and a strictly positive linear dependence, every finite grid with the same optimum contains every contact. Take the union over all such optimizers.

## Why it works

CHECKED. The left kernel is a line with no zero coordinate. Removing any one contact leaves an invertible square matrix. Solve for a direction with derivative one in all remaining rows. A small displacement is admissible at every sampled site, since there are only finitely many strict slacks to preserve. It improves the objective. For bottleneck matching of two pairs choose one long edge in each matching. Increasing both suffices.

For a union of $k$ forced sites at a tie, each ordered $(k-1)$-tuple has a strict witness. If feasibility and the continuous optimum vary continuously in the error parameter and the domain is fixed, each witness persists in an open neighborhood. Compactness of the tuple space makes the lower bound uniform for nearby errors.

## Limits

This gives necessity. Sufficiency needs global exclusion. Locally, if the mean gradient matrix along each segment from the optimizer has full rank and a positive left null vector, nonnegative slack differences must all vanish. In the source two five-site sets share one endpoint. Their numerical isolation and all-error classification were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open for testing a proposed finite set of time probes on a specified family of transfer spectra. Find tied optimizers and delete one active reading. A strictly feasible improving direction disproves sufficiency. This requires a justified class of spectra and cannot certify the lattice estimate by fitting.
