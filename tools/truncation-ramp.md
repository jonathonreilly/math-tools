---
name: Overlapping truncations for projected power-law data
does: Make the common critical energy grow as a high power of the ramp length while the projection error grows only linearly in that length.
use_when: A linear constraint survives the original vector but fails on every magnitude cutoff and large jumps have finite variance.
kind: multiscale
field: Probability and metric embeddings
status: proved
checked: CHECKED by Codex, cutoff identity on nonintegrable small jumps, geometric tail summation and Poisson conversion
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Subpolynomial-dimension-reduction-in-Lp-September-23-2026/paper.pdf §§5 and 7, truncation ramp through bounded random gradient, Appendix B
found: 2026-12-26
---

## Statement

**PROVED** Let \(p>2\) and take a finite nonempty set \(E\), a subspace \(V\subseteq\mathbb R^E\), and vectors \(g(t)\in V,\ 1\le t\le m\), satisfying \(\sum_t|g_e(t)|^p=1\) for all \(e\). Set \(v=rg(t)\) on the \(m\) copies of \(r>0\) with measure \(d\nu=p r^{-p-1}dr\) on each. For a positive probability \(\sigma\) let \(P\) project orthogonally onto \(V\) in \(\ell^2(\sigma)\), with absolute row sums bounded by \(H\ge1\). Write \(v_{\le a}\) for coordinatewise deletion of magnitudes above \(a\). For integer \(\ell\ge1\) put
\[
 u=\sum_{k=0}^{\ell-1}(v_{\le2^{k+\ell}}-v_{\le2^k}),\qquad Z=Pu,\qquad \rho=\sigma\otimes\nu .
\]
Then
\[
 b=\int|u_e|^p\,d\nu=p\log2\left(\ell^p+2\sum_{j=1}^{\ell-1}j^p\right)\asymp_p\ell^{p+1},\quad
 \|Z-u\|_{L^p(\rho)}^p\le C_p H^{p-2}(\ell+1).
\]
In particular its relative norm error is at most \(C_p H^{1-2/p}/\ell\). Also \(\|Z\|_\infty\le H2^{2\ell}\) and for \(a_e=\int|Z_e|^2d\nu\) one has \(\sum\sigma_e a_e\le C_p,\ \max a_e\le C_pH^2\).

## Why it works

**CHECKED** Every nonzero marginal magnitude has intensity \(p x^{-p-1}dx\). Each dyadic bin contributes \(p\log2\) before multiplying by the triangular number of overlapping intervals raised to power \(p\). The unprojected \(L^2\) bounds follow by summing the square-root tail energies \((p/(p-2))^{1/2}2^{(1-p/2)k}\), then use contraction for the average and the row bound for each coordinate.

Write \(A_k=(P-I)v_{\le2^k}=-(P-I)v_{>2^k}\) pointwise. The small part gives \(\|A_k\|_\infty\le2H2^k\), the large part gives \(\|A_k\|_2\lesssim_p2^{(1-p/2)k}\). Each cutoff occurs just once with sign in the sum for \(Z-u\). For level \(\tau\ge16H\), terms with \(2^k\le\tau/(16H)\) together cost at most \(\tau/2\) in sup norm. The rest cost \(O_p((\tau/H)^{1-p/2})\) in quadratic norm. Chebyshev bounds the tail by \(C_pH^{p-2}\tau^{-p}\) up to \(O(H2^{2\ell})\), and \(C_p\tau^{-2}\) suffices below \(16H\). Integration gives the claimed linear loss. Hölder bounds the average absolute energy error divided by \(b\) by \(p r(1+r)^{p-1}\) for relative norm error \(r\).

**PROVED** To get a random vector use a signed Poisson sum \(W\) of \(Z\) on \(\max_e|v_e|>1\), of mass at most \(|E|\). The [Poisson estimate](poisson-leading.md) costs at most \(\epsilon\sum_e\sigma_e\int|Z_e|^p+C_{p,\epsilon}\sum_e\sigma_e a_e^{p/2}\) in average error. The latter sum is \(O_p(H^{p-2})\) by the two quadratic bounds. Take \(\ell=\lceil L H^{1-2/p}\rceil\) with large fixed \(L\) and small \(\epsilon\). For \(|E|\le n^2,\ H=4\log(2n)\), take \(J=C'_p H2^{2\ell}\) dominating jumps and standard deviations. The signed Poisson formula gives \(E e^{\pm W_e/J}\le e^{C_0}\). Set the **whole** vector to zero if any coordinate exceeds \(8J\log(2n)\) in magnitude. This preserves \(V\) and loses at most \(O_p(J^pn^{-3})=o(1)\) per coordinate by the union bound and Cauchy with the \(2p\)-moment.

## Limits

**CHECKED** Below or at two the tail variance used here is infinite. Although \(Pv=v\), \(v_{\le a}\) need not be in \(L^2(\rho)\). Only the projected difference has the stated quadratic estimate. The last uniform truncation loss uses \(\log J=o(\log n)\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. Try averaging nested spectral cuts of a boundary observable before restoring a linear constraint. First check if the two complementary cutoff errors have opposed geometric estimates with constants independent of lattice spacing. Orthogonality alone gives no such decay and the critical power law is unproved.
- **PROVED** Dimension reduction (2026-12-26) · With [row-reweighting](row-reweighting.md) and [weighted-gradients](weighted-gradients.md), the vector yields \(d\le\exp(C_{p,D}(\log n)^{1-2/p})\) at fixed \(D>1\). **ARGUED** For polylogarithmic dimension, test if one can replace \(H\) by an iterated logarithm for these particular cutoff errors.
