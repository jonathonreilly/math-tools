---
name: Reading isoperimetric deficit from re-turned polygon sides
does: Extract nonnegative frequency contributions to the planar deficit from rotated circumscribed polygons.
use_when: One knows the side lengths in cyclic order for every rotation of a fixed normal grid.
kind: comparison
field: Convex geometry
status: proved
checked: Codex rederived the Fourier multiplier, sign pairing and area normalization by hand.
source: https://arxiv.org/pdf/2612.36530v1 §4 pp. 16–17, Lemma 4.1 and Theorem 4.2, §5 pp. 22–24, Propositions 5.1–5.2 and Theorem 5.4
found: 2026-12-28
---

## Statement

PROVED. For a smooth strictly convex plane oval with positive curvature let \(h(s)=a_0+\sum_{n\ge1}(a_n\cos ns+b_n\sin ns)\) be its support function. For \(k\ge3\), let \(p_{[r]}\) retain exactly the modes \(n\ge2\) with \(n\equiv\pm r\bmod k\), counting a residue orbit just once. Write
\[
 A(p)=\tfrac12\int_0^{2\pi}(p^2-p'^2)\,ds,\qquad
 L^2-4\pi A_{\rm oval}=4\pi\sum_{[r]} |A(p_{[r]})|.
\]
With \(\theta=2\pi/k\) and \(\ell_j(s)\) the side lengths circumscribed at normals \(s+j\theta\), for \(2\le r\le\lfloor k/2\rfloor\)
\[
 p_{[r]}(s)=\frac{c_r\sin\theta}{2k(\cos(r\theta)-\cos\theta)}
 \Re\sum_{j=0}^{k-1}\ell_j(s)e^{irj\theta},
\]
where \(c_r=1\) for \(2r=k\), otherwise 2. This contribution vanishes iff the chain turning by \(r\theta\) closes at every rotation.

## Why it works

CHECKED intersect adjacent support lines to get \(\sin\theta\,\ell_j=h_{j-1}+h_{j+1}-2\cos\theta\,h_j\). The cyclic transform diagonalizes this difference. A shift by one normal rotates the displacement, so vanishing real part for every rotation forces closure, also in the real alternating case. Orthogonality gives \(-A(p)=\frac\pi2\sum(n^2-1)(a_n^2+b_n^2)\) on each retained class. The constant accounts for \(L^2\) and translations drop out.

## Limits

A single rotation can alias different harmonics. The \(r=1\) multiplier is zero. Opposite residues must be grouped before using the sign of area.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Fourier orthogonality does not diagonalize the interacting logarithm of a partition function.
