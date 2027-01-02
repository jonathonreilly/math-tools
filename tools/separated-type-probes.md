---
name: Producing a missing symmetry type with separated probes
does: Combines spatial screening with temporal alignment to certify a nonzero transfer sector and an upper bound on its mass.
use_when: A single local variable omits irreducibles that do occur in its tensor powers.
kind: comparison
field: Reflection-positive spin systems
status: proved
checked: CHECKED by the reader for the conditional product and direction of the mass inequality.
source: https://github.com/david44hello/paper_one_loop_mass_gap_2d_principal_chiral_models/blob/963aec77aed55fe6f1dec7e6d8babb24d2b82cf4/one_loop_mass_gap_2d_principal_chiral_models_v3.pdf §§5.3–5.4, Lemma 5.2 and (23) pp. 19–20
found: 2026-12-26
---

## Statement

PROVED (transfer step). Let $G$ be compact Lie, $H=(G\times G)/\operatorname{diag}Z(G)$ acting by left and right multiplication. Fix an irreducible type $\sigma$ and a smooth function $f$ of that type on $G^k$ with Haar $L^2$ norm one and Lipschitz constant $C$ in the product metric. Use $k$ blocks in each of two time slabs with outputs $X,Y$ in $G^k$. Assume their disjoint block kernels are equivariant and conditionally independent given the microscopic field, $E|f(X)|^2\ge3/4$ and $C\sqrt{E\,d(X,Y)^2}\le1/4$. Suppose reflection and translation commute with $H$, and the reflected slab representation expresses the product of the conditional probes as a matrix element of $T^s$ between vectors of norm at most $\|f\|_\infty$, $T$ a positive self-adjoint contraction, $s>0$ integral. Then
\[
0\le-\log\|T|_{\sigma}\|\le s^{-1}\log(2\|f\|_\infty^2).
\]

## Why it works

CHECKED. Put $a=\|f(X)\|_2\ge\sqrt3/2$. The real part of the correlation is at least $a^2-a/4>1/2$. Conditional independence factors the two probes exactly. Norm comparison gives the conclusion. A faithful finite-dimensional representation of $G$ supplies matrix entries and their conjugates, faithful together for the effective two-sided action. Stone–Weierstrass and Schur orthogonality give every type in some tensor power. Realize each factor on a separate block. To approach product Haar one may subtract a single-site Haar mean at a time using screening against bounded distant products.

## Limits

This bounds mass from above. Constants can depend on the type. I did not verify the required alignment estimates in all Gibbs states or the quantitative screening input.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested for detection of additional gauge-invariant fields. Check whether projected block functions remain nonconstant after local Gauss averaging. A pure gauge charge disappears and even a successful probe would not exclude softer invisible sectors.
