---
name: Two-sided profile barriers for Morse index
does: Match a negative trial space to an upper count from trace data.
use_when: An operator depends monotonically on an unknown profile and an infinite tail remains.
kind: computation-to-proof
field: Spectral theory
status: conditional
checked: Dec 4–5 scans identify separate FLINT and partial Lean checks, no end-to-end verification
source: [arXiv 2612.04434](https://arxiv.org/abs/2612.04434) §3 and Apps B–J, [2026-12-04 L26–29](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-04-luna.md#L26-L29)
found: 2026-12-04
---

## Statement

In each orthogonal channel suppose $q_-\le q\le q_+$ on a common form core, with bounds extending to the form domain. If $q_+$ is strictly negative on an $m$-space and $q_-(u)\ge (Tu)^*M(Tu)$ for a finite linear trace map and Hermitian $M$ with exactly $m$ negative eigenvalues, the channel index equals $m$. Sum with multiplicities when all omitted channels have nonnegative form.

## Why it works

Use the upper profile for negative trials. Lower-profile cell inequalities collapse the upper count onto traces. Any larger negative space would meet the kernel of the negative trace projection.

## Limits

An enclosure crossing a zero pivot cannot certify its sign. The profile barriers, core and tail need analytic proofs independent of rational inertia.

## Tried on

- Yang–Mills mass gap (2026-12-04): Open. Test a finite Haar matrix against both bounds and a volume-uniform remainder. The vortex computations leave the analytic bridge conditional.
