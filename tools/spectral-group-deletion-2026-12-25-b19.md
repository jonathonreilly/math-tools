---
name: Deleting comparable high modes without importing zeros
does: Preserve a shortage of zeros by removing a frequency group or, for Hermite sums, by literal deletion on a slightly smaller disk.
use_when: A sparse polynomial has complex coefficients in a real differential eigenbasis and upper frequencies may almost coincide after rescaling.
kind: rigidity
field: Complex analysis and orthogonal polynomials
status: proved
checked: CHECKED projector symmetry, limiting symbol, oscillator comparison and both contour arguments (assistant)
source: https://mathpreprints.org/RNDMK.BTBCT/v2.pdf Theorem 1.1, Lemma 2.1 and §2.2, pp. 3–9, §3 Lemmas 3.1–3.3 and Theorem 1.4, pp. 9–13 · Prior library source at https://hexagonmath.org/2612.08014v1 §2 Lemma 2.1 pp. 4–8 and Theorem 1.1 with proof §2.2 pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. Let real polynomials $e_j$ of degree $j$ diagonalize $T=A(z)\partial_z^2+B(z)\partial_z$ with eigenvalues $-\lambda_j$, where $A,B$ are real polynomials, $A>0$ on some open real interval, $0\le\lambda_0<\lambda_1<\cdots$ with a uniform positive gap. Consider sums $f_m$ of a fixed number $M$ of distinct modes with nonzero complex coefficients, including a fixed index $r\ge1$. Suppose their largest $\Lambda_m$ tends to infinity, and every fixed disk centered at zero eventually contains at most $r-1$ zeros with multiplicity. Along a subsequence let the ordered frequency ratios $\lambda_{m,j}/\Lambda_m$ tend to $\gamma_j$, where $\lambda_{m,j}$ denotes the corresponding positive-sign spectral parameter. Apply
$$S_m=\prod_{\gamma_j>0}(I+T/\lambda_{m,j}).$$
This removes exactly those modes, keeps index $r$ for large $m$, and preserves the eventual shortage on every fixed disk.

PROVED application. Fix this basis, integers $D\ge1,s\ge0$ and $B\ge0$. There is a common open disk about zero containing at least $r$ zeros counted with multiplicity of
$$p+\sum_{j=1}^t c_j e_{n_j}$$
for every monic polynomial $p$ of degree $1\le r\le D$ with roots of modulus at most $B$, every $0\le t\le s$, $r<n_1<\cdots<n_t$ and arbitrary complex $c_j$.

**Local Hermite result.** PROVED. For a disk $G=B(x,R)$ with $x\in\mathbb R$, let nonzero sums of at most $M$ Hermite modes have largest active degree $m\to\infty$ and at most $q$ zeros in $G$ counting multiplicities. For any $0<R'<R$, on a subsequence literal subtraction of the highest mode leaves at most $q$ zeros in $B(x,R')$ eventually. Thus for fixed $D,s,x,0<R_0<R_1$, any nonzero polynomial of degree at most $D$ with at least $j\ge1$ zeros in the closed inner disk retains at least $j$ in the open outer disk after addition of at most $s$ Hermite modes of sufficiently high degrees with arbitrary complex coefficients. The threshold is uniform in the initial polynomial.

## Why it works

Work on a larger conjugation-symmetric disk meeting $A>0$. Put $K=\sqrt{\Lambda_m}$. The product of the $M$ eigen-equations annihilates the sum. The source normalizes a scaled jet at a regular point, propagates an $e^{O(K)}$ growth bound around the finitely many singularities, removes the bounded number of zeros, and extracts a harmonic limit $u$ of $K^{-1}\log|f_m|$ off their limiting locations.

CHECKED. Lagrange projectors in $T$ isolate each summand with polynomial cost in $\Lambda_m$ by the gap and Cauchy bounds on slightly larger disks. Since each individual modulus is reflection symmetric, compare $|f_m(\bar z)|$ to the local supremum around $z$ and shrink the radius after taking limits. This gives symmetric $u$ even for complex coefficients. Logarithmic differentiation and Cauchy estimates give $f_m^{(j)}/(K^jf_m)\to H^j$, $H=2\partial_z u$. The leading equation is $\prod_j(AH^2+\gamma_j)=0$. On the real interval with $A>0$ the value $H$ is real, hence zero. Analyticity gives $H=0$ throughout. Thus $S_m f_m/f_m\to1$ on an enclosing circle avoiding limiting zeros. Rouché preserves the count there.

For the application suppose the shortage persists on disks of increasing radius. Fix $r$ and the support size by subselection. Delete diverging groups until only a fixed bounded block remains. Each filter multiplier on that block tends to one. Normalize the surviving original coefficients by their maximum modulus and take a convergent subsequence. The degree-$r$ coefficient in this basis is fixed and nonzero before normalization and the lower ones are uniformly bounded by the root bound. If the maximum diverges, a higher mode survives. Otherwise $r$ survives. Either limit has degree at least $r$, contradicting the shortage by Rouché.

**Local Hermite argument.** CHECKED. Scale each physicists' Hermite mode $\phi_l$ so $y=e^{-z^2/2}\phi_l$ has $y(0)^2+y'(0)^2/k^2=1$, $k=\sqrt{2l+1}$. From $y''+k^2y=z^2y$, variation of constants along the segment from zero and Grönwall give $y=\cos(kz-\theta_l)+O(k^{-1}e^{k|\Im z|})$ on compact sets. The exponential weights multiply exactly along that segment. Thus the supremum on any fixed nontrivial real interval is bounded below uniformly, and $k^{-1}\log|\phi_l(z)|\to\Im z$ above the axis.

Normalize the largest coefficient to modulus one and let $K=\sqrt{2m+1}$. Divide out the at most $q$ zeros. Take their limits in the **closed** disk, avoiding the finite limit set in all interior circles used for bounds. The scaled logarithm has local upper bounds by the oscillator estimate and maximum principle. Harnack compactness gives a harmonic limit or escape to minus infinity. The projectors above cost only a power of $m$, so a uniformly exponentially small sum near any real interval contradicts the normalized coefficient. The limit must exist along a subsequence and vanish on the real diameter. Projector symmetry makes it even across the diameter, while harmonic reflection makes it odd. Hence it is zero.

Choose $R'<\rho<r_1<R$ with the $\rho$ circle avoiding limiting zeros. Isolate the top mode at $x+ir_1$ to bound its coefficient by $e^{-Kr_1+o(K)}$. Its modulus on the circle costs at most $e^{K\rho+o(K)}$ before the coefficient. The full sum there is at least $e^{-o(K)}$. Rouché allows exact deletion. Use a fresh smaller circle per added term to reach the localization assertion.

## Limits

The ODE growth and compactness details were not independently rederived. One needs fixed sparsity and bounded filter coefficients after scaling. This is a subsequence argument with no explicit localization radius. A nonreal center loses the reflection argument. The Hermite conclusion uses a strictly smaller disk at each deletion.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. There is no known fixed-sparsity expansion of the finite-volume Wilson trace in such a differential eigenbasis.
