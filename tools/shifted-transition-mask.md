---
name: Checking a labeled transition by one shifted mask
does: Encode a finite directed graph in one integer array so that a permissible shift verifies an edge and writes the next state.
use_when: A device can translate a fixed pattern and test whether the resulting symbols are binary.
kind: construction
field: Matrix semigroups and automata
status: proved
checked: Codex checked the difference coding, label truth conditions and shift range
source: https://hexagonmath.org/pdf/2612.08015v1 §4.2, pp. 10–11, block (4.2)
found: 2026-12-26
---

## Statement

PROVED (field part of the block rule). On a finite nonempty loopless digraph label each vertex \(j\) by \(\ell_j\in\{-1,0,1\}\) and assign distinct powers of two \(v_j\le J\). Given current vertex \(i\) and input \(e\in\{-1,0,1\}\), form the following disjoint integer arrays indexed from \(-J\) to \(2J\), zero unless specified. For each array add the indicated mask shifted by **one common** \(k\in[0,J]\cap\mathbb Z\), without carries.

| Array | Initial values | Mask |
|---|---|---|
| State | 1 at \(v_i\) | 1 at each \(v_a-v_b\) with \(a\to b\) absent, once per difference |
| Choice | −1 at 0 | 1 at every \(-v_b\) |
| First label | \(e\) at 0 and background below | \(-\ell_b\) at \(-v_b\) |
| Second label | \(e+1\) at 0 and same background | same |
| Next state | empty | 1 at 0 |

The background is one at each nonzero \(v_a-v_b\) with \(\ell_b=1\). All outputs are bits iff \(k=v_j,\ i\to j,\ e=\ell_j\). Then the last field records \(v_j\).

## Why it works

CHECKED. The negative choice forces a vertex. Each nonzero difference recovers its smaller power of two by taking the largest power of two dividing its magnitude. The sign fixes the order. Thus only the forbidden incoming pair doubles the state mark, and each noncentral negative label write finds exactly the reserved background bit. At zero both \(e-\ell_j\) and \(e+1-\ell_j\) must lie in \(\{0,1\}\), forcing equality. All mask supports stay in range.

## Limits

Exponential width with these coordinates. Split incoming labels and alternate duplicate vertices for loops. The abstract rule presumes exactly one write and separate fields. PROVED in the paper via extra guards and simultaneous real and modular prefix tests for its encoding. I did not replay its finite parser, division certificate or undecidability reduction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. This is an exact discrete rejection test with no quantitative stability.
- Three-generator planar matrix mortality (2026-12-26) · ARGUED untested. To save a generator one would need a single word family implementing the separate projective reflection as well as the two affine readers. Affine compositions alone preserve infinity.
