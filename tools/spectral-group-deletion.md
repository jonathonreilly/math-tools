---
name: Deleting comparable high modes without importing zeros
does: Eliminate a whole cluster of diverging eigenvalues while preserving a hypothetical shortage of zeros in bounded disks.
use_when: A sparse polynomial has complex coefficients in a real differential eigenbasis and upper frequencies may almost coincide after rescaling.
kind: rigidity
field: Complex analysis and orthogonal polynomials
status: proved
checked: Projector symmetry, limiting symbol and contour argument (Codex, by hand)
source: https://hexagonmath.org/2612.08014v1 §2 Lemma 2.1 pp. 4–8 and Theorem 1.1 with proof §2.2 pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. Let real polynomials $e_j$ of degree $j$ diagonalize $T=A(z)\partial_z^2+B(z)\partial_z$ with eigenvalues $-\lambda_j$, where $A,B$ are real polynomials, $A>0$ on some open real interval, $0\le\lambda_0<\lambda_1<\cdots$ with a uniform positive gap. Consider sums $f_m$ of a fixed number $M$ of distinct modes with nonzero complex coefficients, including a fixed index $r\ge1$. Suppose their largest $\Lambda_m$ tends to infinity, and every fixed disk centered at zero eventually contains at most $r-1$ zeros with multiplicity. Along a subsequence let the ordered frequency ratios $\lambda_{m,j}/\Lambda_m$ tend to $\gamma_j$, where $\lambda_{m,j}$ denotes the corresponding positive-sign spectral parameter. Apply
$$S_m=\prod_{\gamma_j>0}(I+T/\lambda_{m,j}).$$
This removes exactly those modes, keeps index $r$ for large $m$, and preserves the eventual shortage on every fixed disk.

PROVED application. Fix this basis, integers $D\ge1,s\ge0$ and $B\ge0$. There is a common open disk about zero containing at least $r$ zeros counted with multiplicity of
$$p+\sum_{j=1}^t c_j e_{n_j}$$
for every monic polynomial $p$ of degree $1\le r\le D$ with roots of modulus at most $B$, every $0\le t\le s$, $r<n_1<\cdots<n_t$ and arbitrary complex $c_j$.

## Why it works

Work on a larger conjugation-symmetric disk meeting $A>0$. Put $K=\sqrt{\Lambda_m}$. The product of the $M$ eigen-equations annihilates the sum. The source normalizes a scaled jet at a regular point, propagates an $e^{O(K)}$ growth bound around the finitely many singularities, removes the bounded number of zeros, and extracts a harmonic limit $u$ of $K^{-1}\log|f_m|$ off their limiting locations.

CHECKED. Lagrange projectors in $T$ isolate each summand with polynomial cost in $\Lambda_m$ by the gap and Cauchy bounds on slightly larger disks. Since each individual modulus is reflection symmetric, compare $|f_m(\bar z)|$ to the local supremum around $z$ and shrink the radius after taking limits. This gives symmetric $u$ even for complex coefficients. Logarithmic differentiation and Cauchy estimates give $f_m^{(j)}/(K^jf_m)\to H^j$, $H=2\partial_z u$. The leading equation is $\prod_j(AH^2+\gamma_j)=0$. On the real interval with $A>0$ the value $H$ is real, hence zero. Analyticity gives $H=0$ throughout. Thus $S_m f_m/f_m\to1$ on an enclosing circle avoiding limiting zeros. Rouché preserves the count there.

For the application suppose the shortage persists on disks of increasing radius. Fix $r$ and the support size by subselection. Delete diverging groups until only a fixed bounded block remains. Each filter multiplier on that block tends to one. Normalize the surviving original coefficients by their maximum modulus and take a convergent subsequence. The degree-$r$ coefficient in this basis is fixed and nonzero before normalization and the lower ones are uniformly bounded by the root bound. If the maximum diverges, a higher mode survives. Otherwise $r$ survives. Either limit has degree at least $r$, contradicting the shortage by Rouché.

## Limits

The ODE growth and compactness details were not independently rederived. One needs fixed sparsity and bounded filter coefficients after scaling. This is a subsequence argument with no explicit localization radius.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. There is no known fixed-sparsity expansion of the finite-volume Wilson trace in such a differential eigenbasis.
