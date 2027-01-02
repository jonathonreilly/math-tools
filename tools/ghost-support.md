---
name: Nilpotence from a homology support filtration
does: Kill a composite of maps on tensor homology after only the homological amplitude plus one steps.
use_when: Each map lands in an ideal annihilating the first factor's homology.
kind: algebraic
field: Homological algebra
status: proved
checked: Codex checked the cycle subtraction, terminal descent and composite kernel bound.
source: https://hexagonmath.org/2612.09433v1 §3 single-step support drop and nilpotence theorem, §4 cut-product inequality
found: 2026-12-29
---

## Statement

**PROVED.** Over a commutative ring let K be a cochain complex concentrated in [−e,0], with \(H^j(K)=0\) below −c for \(0\le c\le e\). Let an ideal I kill all its cohomology. Take c+1 successive cochain maps of degreewise flat complexes, each landing degreewise in I times its target. Tensor with K and totalize. The composite induces zero on every cohomology group.

## Why it works

**CHECKED.** For a representing cycle whose largest K-degree is k, its top component is a K-cycle. By flatness its class belongs to \(H^k(K)\otimes L^{n-k}\). After applying the next map it vanishes there. Subtract the total differential of a lift in K-degree k−1. The second differential only changes lower support. After c+1 maps continue the same reduction without maps since the remaining K-cohomology vanishes. At the bottom no boundary source is available, so the top component itself is zero.

## Limits

Flatness and bounded support justify the two reductions. For finite-length induced groups the source length is now bounded by the sum of individual kernel lengths, by mapping the kernel of each composite into the next kernel. Identifying those lengths with resolution-cut defects needs the additional split exact sequences of §4.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. A small norm on each quotient is not exact annihilation. Repeated off-diagonal terms may accumulate with filtration length.
