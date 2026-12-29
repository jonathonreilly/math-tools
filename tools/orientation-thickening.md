---
name: Oriented thickening for nonorientable state sums
does: Reduces a nonorientable three-manifold state sum to an oriented invariant by using the disk bundle of the orientation line.
use_when: A handle gluing reverses the equator and ordinary oriented doubling misses the boundary contribution.
kind: construction
field: Quantum topology
status: proved
checked: CHECKED by Codex orientation, parity count and puncture factors. Fusion, reflection of projectors and surgery normalization taken from the paper and its cited bracket theory.
source: https://arxiv.org/pdf/2612.41433 Theorem 1.1 p. 3, §§2–4 pp. 4–8, especially Lemmas 2.1, 3.1–3.2
found: 2026-12-26
---

## Statement

PROVED. Let \(M\) be a compact connected nonorientable three-manifold. Put \(X=\partial D(o_M)\) with corners rounded and the boundary orientation of the canonically oriented disk bundle of its orientation line. For odd \(r\ge3\) take \(A=e^{\pi i/r},\ q=A^2,\ \eta=2\sin(2\pi/r)/\sqrt r\). With the even-label Kauffman bracket Reshetikhin–Turaev invariant \(Z_r\) at weight zero, \(Z_r(S^3)=\eta,\ Z_r(S^2\times S^1)=1\),
\[
 TV_r(M;q)=2^{\dim_{\mathbb F_2} H_2(M;\mathbb F_2)-\mathbf1_{\partial M=\varnothing}}
 \eta^{-\chi(M)}Z_r(X).
\]
Here the state sum cones boundary components to ideal vertices (also for spheres). With \(v\) ordinary vertices, multiply by \((\eta^2/2)^v\). Sum labels \(0,\ldots,r-2\) satisfying face triangles, even sum at most \(2(r-2)\). Multiply edge factors \((-1)^i\sin(2\pi(i+1)/r)/\sin(2\pi/r)\) and planar tetrahedral bracket evaluations, dividing by the theta bracket for each face, using unnormalized trivalent vertices.

## Why it works

CHECKED. The orientation line reverses along exactly the orientation-reversing loops, canceling the base orientation defect. For an ideal triangulation the odd edges give a mod-two cycle of dual two-cells. There are no dual three-cells. Complementing labels \(i\mapsto r-2-i\) on such a cycle toggles parity and preserves weights by the cited local reflection identity. Hence the even sum has fraction \(2^{-b_2}\) of the full weight.

PROVED. Thicken the dual handles. Surgery on the two-handle cores supplies one \(\eta\) each. A projector loop on each belt sphere fuses three strands into caps and a reciprocal theta factor. At a reflected foot the normal reverses too, leaving the planar contraction unchanged. Cutting and rejoining the spheres gives \(\eta\) per zero-handle and \(\eta^{-1}\) per one-handle. The net factor is \(\eta^\chi\).

CHECKED. Removing \(v\) balls to make all vertices ideal increases \(\chi\) by \(v\) and \(b_2\) by \(v-\mathbf1_{\partial M=\varnothing}\), by the mod-two pair sequence. The connected orientation cover acquires a tube per puncture, multiplying \(Z_r\) by \(\eta^{-v}\). Restoring ordinary vertex normalization gives the stated power of two.

## Limits

Only for closed \(M\) is \(X\) just the orientation cover. With boundary glue the vertical interval bundle over the boundary to that cover. Even levels do not have the parity toggle used here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. The finite fusion projector and topological gluing do not supply a uniform estimate on a scale-dependent four-dimensional Wilson weight.
- Turaev–Viro volume conjecture (2026-12-26) — ARGUED open for further nonorientable examples. Test the boundary pairing for cancellations among maximal exponential terms before taking absolute values.
