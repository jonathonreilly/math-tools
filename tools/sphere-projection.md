---
name: Sphere layers and a two-base collinearity map
does: Encode a colored arithmetic progression as uncolored planar collinearity with no spurious lines.
use_when: A linear projection must preserve all triples of a bounded integer grid deterministically.
kind: construction
field: Computational geometry
status: proved
checked: CHECKED by hand, elimination and slope separation
source: https://arxiv.org/pdf/2612.35694v1 Lemmas 4.2–4.4, pp. 12–16
found: 2026-12-26
---

## Statement

PROVED ([§§4.3–4.4](https://arxiv.org/pdf/2612.35694v1#page=13)). Given \(k\ge3,\ U>k,\ d\ge1\) integers and \(A_i\subseteq\{0,\ldots,U-1\}^d\) for \(1\le i\le k\), a progression \(x_i=x_1+(i-1)v\in A_i\) (zero step allowed) exists iff one of the following \((dU^2)^k\) planar sets has \(k\) distinct collinear points. Choose each \(r_i\) in \(\{0,\ldots,dU^2-1\}\). Retain \((x,i)\) for \(x\in A_i,\|x\|^2=r_i\). For \(B=8U^2\) send a retained vector \(p\) to
\[
 (\sum_{j=0}^{d}p_j B^j,\ \sum_{j=0}^{d}p_j B^{2j}).
\]
Each coordinate is at most \(2UB^{2d}\).

## Why it works

A horizontal line meets a layer in at most two points. A nonhorizontal line with \(k\) points must hit every layer, forcing equal spacing. For the projection alone, the first coordinate is injective. CHECKED any nonzero integral vector with entries of magnitude at most \(2U^2\) and last nonzero index \(h\) has image slope between \(B^h/2\) and \(2B^h\) by summing the geometric tails (relative error below \(1/3\)). If two independent differences \(u,v\) have the same last index, replace \(v\) by \(u_hv-v_hu\). It fits this bound and has smaller index, so the two slopes separate. Dependence is preserved by linearity.

## Limits

The projection works without sphere filtering for ordinary collinearity. For large scalar inputs Lemma 4.2 first allows redundant base digits up to \(k(B_0-1)\) so a progression can lift without carries, at most \(k^d\) choices per value in \(d\) digits. Arbitrary real vectors lack the slope separation. Randomized bounds in §5 unchecked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use seen. Preserving grid collinearity does not preserve the transfer spectrum.
