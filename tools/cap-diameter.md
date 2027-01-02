---
name: Strict diameter covers from projective caps
does: Turns a measurable independence bound into a strict covering lower bound and propagates it to higher dimensions.
use_when: Diameter pairs correspond to a closed forbidden relation on a connected homogeneous space.
kind: bound
field: Discrete geometry
status: proved
checked: CHECKED by the reader through traceless projections instead of harmonic averaging and by recomputing the new sphere.
source: https://arxiv.org/pdf/2612.36563 §2, Corollaries 1–2, Lemma 1 and Theorem 1 pp. 2–4
found: 2026-12-26
---

## Statement

PROVED given the CITED cap bounds. For $\mathbb F=\mathbb C,\mathbb H$, $n\ge3$, let $\alpha$ bound the uniform measure of all measurable orthogonality-free sets of right lines in $\mathbb F^n$. Write $b(d)$ for the worst minimum number of strictly smaller diameter pieces covering a bounded set of positive diameter in $\mathbb R^d$. For $k\ge0$ integral and $h=(n-1)(n\dim_\mathbb R\mathbb F+2)/2$,
\[
 b(h+k)\ge \lfloor1/\alpha\rfloor+1+k .
\]
The paper imports $\alpha=2^{1-n}$ and $n4^{1-n}$ respectively.

## Why it works

CHECKED. Use $(xx^*-I/n)/\sqrt{1-1/n}$ for unit $x$ in the real Hilbert space of traceless Hermitian matrices. Counting diagonal and independent off-diagonal coordinates gives $h$. Real trace cyclicity gives squared distance $2n(1-|x^*y|^2)/(n-1)$, also over quaternions. Close each piece before pulling it back. Compactness leaves a positive orthogonality margin. A slight thickening retains it and gains open mass by connectedness and full support. Each preimage thus costs strictly less than $\alpha$.

For a unit spherical set of diameter $D>\sqrt2$, add a point on a fresh axis at height $z=\sqrt{D^2-1}$. It needs its own piece. The new sphere has centre height $(z^2-1)/(2z)$ and radius $(z^2+1)/(2z)$. Rescaling gives squared diameter $4(1-D^{-2})>2$, permitting iteration.

## Limits

The cap extremal theorem is not checked. The strict gain can disappear on a finite sampling, and the construction is infinite.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. It controls a worst-case cover and supplies no lower probability for a Wilson configuration.
- Equality of finite and unrestricted Borsuk numbers (2026-12-26) — ARGUED, open. Test whether the pulled-back margins survive finite discretization uniformly in the cover.
