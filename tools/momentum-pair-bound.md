---
name: Projection bounds at fixed momentum transfer
does: Reduce a uniform texture-energy estimate to scalar pair integrals by optimizing a Hilbert space trial map.
use_when: The occupied projection lies below a multiplication projection and the energy includes a discount for turning the local frame.
kind: bound
field: Spectral inequalities for fermions
status: proved
checked: Codex completed both pair squares and checked the unequal-energy comparison
source: https://hexagonmath.org/pdf/2612.07704v1 §5, Theorem 5.3 and Remark 5.4, pp. 13–15 and https://hexagonmath.org/pdf/2612.07696v1 §5, Lemma 5.1 and Theorem 5.3, pp. 14–16
found: 2026-12-26
---

## Statement

PROVED. Use \(X=\mathbb R^d\) or \(\mathbb Z^d\), dual momentum space \(M=\mathbb R^d\) or \((-\pi,\pi]^d\) with measure \(dp/(2\pi)^d\) throughout. Take a continuous Hilbert-valued map \(q(0)=0\) with \(\|q(p)-q(p')\|^2=w(p-p')\), \(w(p)\le C(1+|p|^2)\). Fix \(0\le\theta<1,\ \mu>0,\ e=w-\mu,\ e_-=\max(-e,0)\) integrable for the negative part. Let \(P(x)\) be a measurable rank-at-most-one orthogonal projection in \(\mathbb C^m\), \(v=\int_X\operatorname{tr}P<\infty\). Let \(\Gamma\le P\) be a finite-rank orthogonal projection with rapidly decreasing Fourier transforms in its range. Dots are real Hilbert–Schmidt products of momentum kernels at \((p,p')\), primes denote evaluation at \(p'\). Choose a measurable Hilbert-valued \(\Phi\) of at most linear growth.

**General version (3D paper).** Put \(V=e+e'-\theta w(p-p')\), \(U=|e|+|e'|-\|\Phi-\Phi'\|^2\ge0\) everywhere. Then
\[
\tfrac12\iint V\,\Gamma\cdot P+v\int e_-
\ge \int |\widehat P(K)|^2\,\tfrac12\int
\left[e_-+e'_- -\frac{(U-V)^2}{4U}\right]_{p'=p+K}\,dp\,dK.
\]
At \(U=0\) take the fraction zero for \(V=0\), infinite otherwise. Zero Fourier weight contributes zero.

**Spin pair (2D paper).** For \(m=2\) put \(\Omega=\{P\ne0\}\), \(n=2P-1_\Omega I\), \(\Theta=i\sigma_y\) times position-space conjugation, \(S=\Gamma-\Theta\Gamma\Theta^{-1}\). Set
\[
F=(e_-+e'_-)/2,\ B=\theta w(p-p')/8,\ G=\|\Phi-\Phi'\|^2/2,\quad
D=(|e|+|e'|)/2-\|\Phi\|^2-\|\Phi'\|^2+\Re\langle\Phi,\Phi'\rangle .
\]
Require \(D>0\) a.e. in \(p\) for every \(K\ne0,\ p'=p+K\). Then
\[
\operatorname{Tr}e\Gamma-\iint B\,S\cdot n+v\int e_-
\ge\int |\widehat n(K)|^2\int
\left[\tfrac F2-\frac{(2F+2B-G)^2}{8D}\right]_{p'=p+K}dp\,dK .
\]

## Why it works

PROVED. In the first bound add \(U(|\Gamma|^2-\Gamma\cdot P)\) inside the half integral. Its one-variable pieces integrate to zero by \(\Gamma^2=\Gamma P\), and the Gram term is nonpositive by \(\operatorname{Tr} f\Gamma f(P-\Gamma)\ge0\) for real trial coordinates \(f\). Minimize the resulting square in \(\Gamma\). In the second, time reversal pairs each occupied and empty spin line with its orthogonal complement. Then \(T=n-S\) satisfies \(ST=0,\ \|T\|\le1,\ |S|_{\rm op}=S^2\) (operator absolute value). Thus \(|\operatorname{Tr} fSfT|\le\operatorname{Tr} fS^2f\). Subtract half the resulting nonnegative bound and use the zero one-variable cross terms. The pair quadratic is \(D|S|^2/2-(F+B-G/2)S\cdot n+F|n|^2/2\). Complete the square **before** grouping by \(K\).

CHECKED. The optimizing matrices are \((U-V)P/(2U)\) and \((F+B-G/2)n/D\). With \(\Phi=0,\theta=0\) and opposite energies \(-a,b\) for \(a,b>0\), the second coefficient is \(ab/[4(a+b)]\), strictly above \(\min(a,b)/8\) if \(a\ne b\) in the comparison of Remark 5.4.

## Limits

Keeping only a nonnegative integrated coefficient at each transfer is enough. Zero trial maps can give divergent negative tails when \(\theta>0\). The papers' interval certificates, lattice passage and asserted numerical thresholds were not replayed. For \(w=|p|^2,\ P=\chi\chi^*\) on a domain, both energies on compactly supported smooth orbitals \(\chi f\) with smooth unit \(\chi\) discount the transverse cost \(\int |f|^2|(1-P)\nabla\chi|^2\) by the fraction \(\theta\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Open as a test for a covariant projection on a blocked SU(2) face. Quaternionic conjugation gives an orthogonal partner on a fundamental doublet. First check that both partners occur in the physical trace and their signed sum is multiplication by a local field. Projection onto singlets can remove the doublet. The general inequality alone also holds in abelian examples.
- Magnetic Berezin–Li–Yau inequality (2026-12-26) · ARGUED untested. At full discount test positivity of the pair coefficient at small transfer first. General vector potentials also require a usable texture representation.
