---
name: One Sobolev density from finite families of point tests
does: Produces one absolutely continuous weight working for every compactly supported test on a universal cover.
use_when: Each finite family has one good point, but the point moves with the family.
kind: local-to-global
field: Geometric analysis
status: proved
checked: Codex checked positive separation and how local duality eliminates singular measures
source: https://arxiv.org/pdf/2612.36922v1 §4.2, Lemma 4.1, pp. 23–26
found: 2026-12-28
---

## Statement

PROVED. On a closed connected Riemannian \(n\)-manifold \(M,\ n\ge2\), let \(\pi:\widetilde M\to M\) be the universal Riemannian cover. Put \(p=n/(n-1)\), \(\omega_n\) the Euclidean unit ball volume. Write \(\pi_*\) for summation over fibers and \(dv\) for volume on the relevant space. The following are equivalent.

1. For every finite family of nonnegative \(f_i\in C_c^1(\widetilde M),\ \psi_i\in C_c(\widetilde M)\), \(\int\psi_i^n dv\le\omega_n\) for each \(i\), the function \(\sum_i\pi_*(n f_i\psi_i-|\nabla f_i|)\) has minimum at most zero.
2. There exists \(\theta\ge0\) on \(M\) with \(\int\theta^p dv=1\) and
\[
 n\omega_n^{1/n}\|f(\theta\circ\pi)\|_{L^p(dv)}\le\int|\nabla f|(\theta\circ\pi)\,dv
\]
for every \(f\in C_c^1(\widetilde M)\).

## Why it works

CHECKED. The sums form a convex cone because positive scalars can be absorbed into the \(f_i\). Separate it from strictly positive functions on the compact base. Hahn–Banach and Riesz (CITED) give a nonzero positive measure \(\nu\) pairing nonpositively with the cone. Lift it by counting fibers. Testing with \(\psi=\omega_n^{1/n}|u|/\|u\|_n\) makes \(u\mapsto\int uf\,d\tilde\nu\) bounded in \(L^n(dv)\). Thus \(f\tilde\nu\) has an \(L^p\) density. Choosing cutoffs equal to one in injective charts yields a global \(L^p\) density by compactness. Normalize, use the same dual estimate, and approximate \(|f|\) by \(\sqrt{|f|^2+\epsilon^2}-\epsilon\). The reverse follows by integrating against \(\theta\,dv\) and Hölder.

## Limits

The quantifier is over finite sums, not a separate point per summand. The density is not asserted bounded below. I did not verify all lifts for noncomplete local isometries in §4.4.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Open as a certificate design. On a fixed compact boundary configuration space, ask for one measure satisfying all moment and decay inequalities and insert the exact Wilson consistency conditions. First seek a finite positive combination contradicting them. Without identification with the physical state a separated measure proves nothing about it.
