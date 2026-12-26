---
name: Summable changes of inverse systems in adapted metrics
does: Construct an explicit homeomorphism of inverse limits without levelwise conjugacy.
use_when: Two towers share level spaces and mismatches remain summable under all backward projections.
kind: multiscale
field: Topology of mapping spaces
status: proved
checked: Codex by hand, Cauchy tails, both inverse identities and metric compatibility
source: https://arxiv.org/pdf/2612.40720v1, Lemma 3.4, proof of Thm. 3.1, pp. 8–10
found: 2026-12-26
---

## Statement

PROVED for dyadic errors. CHECKED summable version. Let (X_k,d_k) be complete metric spaces for k≥0. For two systems of nonexpanding maps u_k,v_k from X_{k+1} to X_k assume sup_x d_k(u_k x,v_k x)≤ε_k and Σ ε_k finite. Write u_{j,k} for composition down to j, identity for k=j. On the v-compatible sequences in the product topology define
$$P(x)_j=\lim_{k\to\infty}u_{j,k}(x_k).$$
This is a homeomorphism onto the u-compatible sequences with inverse obtained by interchanging u,v. Its displacement at j is bounded by Σ_{k≥j} ε_k.

## Why it works

CHECKED. Successive approximants differ by at most ε_k, so convergence is uniform at each level, giving continuity and compatibility. Project P(x)_k down by v to j. Its distance from x_j is at most the tail starting at k, which vanishes. Reverse the argument for the other composition.

PROVED. When constructing maps inductively, take the maximum of an original complete metric at k+1 and the two pullback pseudometrics from level k. This preserves topology by continuity and completeness by convergence first in the original metric. It makes both projections nonexpanding.

## Limits

The smallness must hold in the adapted earlier metrics. The new metric can amplify later errors. No differentiability or measure transport is automatic. I did not reprove the Hilbert-manifold recognition or holomorphic extension results used for the full mapping-space theorem.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. For comparisons of lattice constructions ask for a summable error on all projected coarse observables in common metrics. Agreement of leading coupling slopes gives no such tail, and a homeomorphism need not preserve a transfer spectrum.
