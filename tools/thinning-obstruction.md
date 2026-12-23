---
name: Two-site obstruction to all-field thinning
does: Reject a uniform thinning-gap claim using a pinned two-variable polynomial.
use_when: One seeks a gap after arbitrary positive external fields.
kind: counterexample
field: Negative dependence
status: proved
checked: Dec 18 scan derived the raw SU(2) obstruction conditional on cited Haar and concentration inputs
source: Hexagon 2612.03701v1 [Eren Ercan, Theorem 20.1](https://hexagonmath.org/pdf/2612.03701v1#page=84) [2026-12-18 L310–331](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L310-L331)
found: 2026-12-18
---

## Statement

For a random subset of a finite set, independently retain occupied sites with probability $t\in(0,1)$ and resample the subset from its posterior. Gap at least $1-t$ for every positive external-field tilt at this fixed $t$ is equivalent to log-concavity of its generating polynomial on the positive orthant. Any two-site restriction $a+bz+cw+dzw$, $a>0$, must satisfy $ad\le2bc$.

## Why it works

The source homogenizes with dummy particles and averages a survivor-count contraction. The log Hessian determinant at zero is $[b^2c^2-(ad-bc)^2]/a^4$. Strict violation persists at positive fields.

## Limits

The obstruction concerns the occupied law. It need not preclude contraction at one physical field.

## Tried on

- Yang–Mills mass gap (2026-12-18): Failed for raw SU(2) balls on a nonwrapping plaquette. Pin two hits at radius $\delta$, Haar mass $q$. Three Haar edges and small holonomy imply $d\ge q(\delta/4)^3p_\beta/q^2$ where $q(r)$ is ball mass and $p_\beta$ the small-holonomy probability. Since $q(\delta/4)/q\to1/64$ and $p_\beta\to1$, $ad$ is order $q$ while $2bc\le2q^2$. Gauge-invariant or smoothed encodings remain open.
