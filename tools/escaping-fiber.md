---
name: Persistence of a normal fiber under weak escape
does: Prevent loss of an intersection at a noncompact end by pairing one moving normal with a compact image.
use_when: A linking argument uses variable scales that can collapse even though the initial family is compact.
kind: local-to-global
field: Variational PDE
status: proved
checked: CHECKED by the reader, the weak escape test, localization and degree count.
source: https://arxiv.org/pdf/2612.40187 §2, Proposition 2.1, pp. 8–10, and §6, pp. 33–34
found: 2026-12-26
---

## Statement

**PROVED** (a sufficient abstract version). Let $A$ be relatively compact open in a finite-dimensional smooth manifold, $Y$ a boundaryless smooth manifold, $\dim A+\dim Y=N$. Let $H$ be a real Hilbert space, $h:[0,1]\times\bar A\to H$ continuous and fixed on $\partial A$, $W:Y\to H$, $Q:Y\to\mathcal L(\mathbb R^N,H)$ smooth, with $Q$ injective pointwise. Set $w=h_t(a)-W(y)$, $F_t=Q(y)^*w$. Assume for some $r>0$

- $F_0=0$ with $\|w\|\le r$ has a single solution in $\bar A\times Y$, interior, with $F_0$ continuously differentiable near it and invertible derivative there.
- No $F_t=0$ occurs with $\|w\|=r$.
- For each sequence escaping all compacts of $Y$, a subsequence has $P_j\in\operatorname{ran}Q(y_j)$ with $P_j\rightharpoonup0$ and $\langle W(y_j),P_j\rangle\ge c>0$.

Then each $h_t(A)$ meets $\{W(y)+w:Q(y)^*w=0,\ \|w\|<r\}$.

## Why it works

**CHECKED** At a zero $\langle h_t(a),P_j\rangle=\langle W(y_j),P_j\rangle$. The left side tends to zero uniformly on the compact image of $h$ by a finite net and boundedness of the weakly null sequence. Thus the relevant zeros form a compact set away from all boundaries. Localize to an open neighborhood with compact closure inside the strict tube. **CITED** Mod-two degree is unchanged under this compact homotopy of zeros. Equivalently, smooth and perturb away from the initial regular zero. A finite sum of normal ranges suffices by compactness and surjectivity of $Q^*$ on its own normal range. A compact transverse one-manifold cannot have just one endpoint.

**PROVED** The collapsing projected bubble itself supplies $P_j$, using its self-pairing and positive cross-pairings. A high energy on the radius boundary prevents escape there.

## Limits

The scale lower bound can depend on the compact family. Uniformity across a growing sequence of families requires another estimate. I did not audit the paper's PDE uniqueness of the initial intersection.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — For classical bubbling one could test a normalized curvature profile against a compact family. Sign cancellations between profiles would kill the positive pairing. This supplies no control of the Wilson measure or its pressure.
