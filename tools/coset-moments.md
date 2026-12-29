---
name: Exact coset cancellation with prescribed moments
does: Construct a finite rational signed measure with prescribed second moment invisible in several lattice quotients.
use_when: Each quotient kills the desired tensor but a product of difference operators would kill too many low moments.
kind: algebraic
field: Euclidean Ramsey theory
status: proved
checked: Codex checked exact ideal membership, the moment factors and a higher-order version by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-classification-of-finite-Euclidean-Ramsey-configurations-September-23-2026/paper.pdf (§3, finite lattice identity) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-classification-of-finite-Euclidean-Ramsey-configurations-September-23-2026/build/sections/03-stencil.tex#L48-L156
found: 2026-12-28
---

## Statement

PROVED. Let \(\Gamma=\mathbb Z^k\), \(k\ge1\), and let \(\Lambda_i\) be a finite nonempty family of subgroups with rational spans \(V_i\). For a symmetric rational \(k\times k\) matrix \(C\), require its image as a tensor in \((\mathbb Q^k/V_i)^{\otimes2}\) to be zero for every \(i\). Then there is a finitely supported \(\nu:\Gamma\to\mathbb Q\) summing to zero on each coset of each \(\Lambda_i\), with zero total mass, zero first moment and \(\sum_x\nu(x)xx^\top=C\). The tensor condition is necessary by pushing the moment forward.

## Why it works

In \(R=\mathbb Q[X_1^{\pm1},\ldots,X_k^{\pm1}]\), coset cancellation is membership in \(J_i=(X^h-1:h\in\Lambda_i)\). Complete at \(X=1\). In formal coordinates \(X_j=e^{Y_j}\) each generator is \(h\cdot Y\) times a unit. Thus \(Y^\top C Y/2\) belongs to every completed ideal. CITED flatness of Noetherian completion preserves the injection \(R/\bigcap J_i\to\bigoplus R/J_i\). Hence the quadratic is a finite sum of elements of the actual intersection times power series.

CHECKED. Truncate only the multiplying series in \(X-1\) to degree two. The result still belongs to every ideal and has the same two-jet in \(Y\). Its Laurent coefficients are the desired measure because the Hessian of \(e^{x\cdot Y}\) at zero is \(xx^\top\). The same argument realizes a symmetric order-\(r\) tensor killed in each quotient, with all lower moments zero, using the homogeneous polynomial divided by \(r!\).

## Limits

No support size control. Truncating the entire formal solution can lose exact cancellation. Over positive characteristic the formal logarithm argument cannot be used unchanged. For reducing the negative part see [covariance smoothing](signed-smoothing.md).

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open as a falsifier. Model candidate finite torus-charge probes by integer quotients. Look for a second moment invisible in every probe but visible to a proposed response. Kill this construction if the joint map on symmetric tensors is injective. Even a successful stencil needs a positive Wilson realization and a nonabelian step.
- Discrete tomography (2026-12-28) — ARGUED, test for indistinguishable projections with a prescribed inertia change. Clear denominators and split signs to obtain multisets. Binary images would also require bounded multiplicities.
