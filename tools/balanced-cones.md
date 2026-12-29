---
name: Equal-norm cone decomposition for a spectral gap
does: Exclude a low spectral window using one positive quadratic insertion and a uniform pairing estimate.
use_when: A positive transfer acts on an acute cone and the vacuum lies in the cone.
kind: decay-and-gaps
field: Spectral theory and critical Ising fields
status: proved
checked: Codex checked the decomposition, tail and pairing bounds by hand and derived the single-step variant below.
source: https://doi.org/10.5281/zenodo.25646488 §§26–28, pp. 29–31, Lemma 26.1 and Theorem 27.1
found: 2026-12-26
---

## Statement

PROVED. Let \(A\ge0\) be self-adjoint on a real Hilbert space, \(P_t=e^{-tA}\). A closed convex cone \(K\) satisfies \(K\subseteq K^*=\{y:\langle y,K\rangle\ge0\}\) and \(P_t K\subseteq K\) for all positive \(t\). Let \(e\) be a unit vector in \(K\cap\ker A\). Write \(E(x)=\|A^{1/2}x\|^2\). Every unit \(f\perp e\) of finite energy yields orthogonal unit vectors \(u\in K,w\in K^*\) with \(E(u)+E(w)\le2E(f)\).

Take \(d,J,M,\xi>0,\ 0<\tau\le1,\ Q=1_{[0,d]}(A)\). Let \(N\) contain the normalized projections \(Qx/\|Qx\|\) of every nonzero \(x\in K\cup K^*\) with \(\|(1-Q)x\|\le\tau\|Qx\|\). Assume bounded real operators \(L_i\) of norms at most \(M^2\) satisfy
\[
 \langle b,L_1a\rangle\ge\xi\quad(a,b\in N),\qquad
 (P_J-2zL_1+z^2 L_2)K\subseteq K,\quad z=\xi/(2M^2).
\]
Then on \(e^\perp\),
\[
 A\ge\min\{d\tau^2/8,\ d\xi^2/(2048 M^4),\ \xi^2/(16JM^2)\}.
\]

## Why it works

CITED Moreau projection. Split \(v=e\cos\theta+f\sin\theta=x-y\) into orthogonal cone and dual parts. At angles 0 and \(\pi\) the nonzero part switches sides. By continuity both norms equal \(1/\sqrt2\) somewhere. In the form of \(I-P_t\) the cross term is \(+2\langle y,P_tx\rangle\ge0\). Divide by \(t\), pass to zero, normalize.

CHECKED. If \(E(f)\le\Delta\), the displayed minimum, each tail is at most \(h=\sqrt{2\Delta/d}\le1/2\). Both the tail ratio and distance to the normalized projection are at most \(2h\). Hence \(\langle w,L_1u\rangle\ge\xi-4hM^2\ge7\xi/8\). Orthogonality and Cauchy for \(I-P_J\) bound \(\langle w,P_Ju\rangle\) by \(J\sqrt{E(u)E(w)}\le J\Delta\). The quadratic insertion pairs to at most \(J\Delta-5\xi^2/(8M^2)<0\), impossible.

CHECKED single-step variant. For any self-adjoint contraction \(B\) fixing \(e\) and preserving \(K\), take \(A=I-B\), replace \(P_J\) in the insertion by \(B\), set \(J=1\). Use the cross term directly for \(I-B\). Only pairs of normalized projections arising from **orthogonal** \(u,w\) as above need testing, in that order.

## Limits

The paper proves this implication abstractly. Its qualitative positivity at a single Ising level does not supply a uniform \(\xi\). An insertion of the form \(L_1=P_J\) would ask for substantial mixing already. No model-specific spectrum or external field construction checked.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, open. Try the single-step version on a ground-state normalized Wilson slab of fixed physical thickness, with the positive cone of gauge-invariant boundary functions. Integrating a path square \((1-zF)^2\) supplies the insertion for bounded real \(F\). Test two disjoint normalized low-energy packets first. If their slab transition tends to zero, then \(|\langle w,L_1u\rangle|\le\|F\|_\infty\langle w,Bu\rangle\) kills this bounded detector when projection errors vanish. Seek a signed two-copy cone if this happens. A constant must survive the continuum limit and fail for the photon. A gap alone gives no trace multiplicity bound.
