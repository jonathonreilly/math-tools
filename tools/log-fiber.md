---
name: An approximate log value controls every finite exponential mean
does: Upgrades convergence in area density at one point to averaged convergence even after exponentiation of arbitrary fixed strength.
use_when: A pointwise determinant may be singular on rare sets but its logarithm has a locally finite measure as Laplacian.
kind: local-to-global
field: Potential theory
status: proved
checked: CHECKED by hand here, including the exponent two threshold and the use of vanishing local total variation.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L39248-L39304 (§65, approximate limits and determinant values)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(W\) be real and locally integrable near \(p\in\mathbb C\), with \(\Delta W/(2\pi)\) a signed Radon measure. If \(W\) has finite approximate limit \(L\) at \(p\), meaning \(\{|W-L|>\epsilon\}\) has area density zero there for each \(\epsilon>0\), then for every fixed \(q>0\)
\[
 \lim_{r\downarrow0}\frac{1}{\pi r^2}\int_{|z-p|<r}\exp(q|W(z)-L|)\,dA=1 .
\]
In particular the mean of \(e^{aW}\) tends to \(e^{aL}\) for every real \(a\).

## Why it works

**CHECKED.** Locally write \(W=h+\int\log|z-y|\,d\nu(y)\) with \(h\) harmonic and \(\nu\) the curvature restricted to a compact neighborhood. Subtract \(h(p)+\int\log\max(r,|p-y|)\,d\nu(y)\). At \(z=p+rw\) the kernel is \(k_b(w)=\log(|w-b|/\max(1,|b|))\), \(b=(y-p)/r\). On the unit disk these have uniformly bounded \(L^1\) norms tending to zero as \(|b|\to\infty\). The residual tends in \(L^1\) to \(\nu\{p\}\log|w|\). The approximate limit forces this coefficient to vanish and the subtracted constants to tend to \(L\).

Shrink the neighborhood so \(m=|\nu|(\mathbb C)<2/q\). For \(m>0\), Jensen bounds the target mean above by \(1+o(1)\) times the average, against \(|\nu|/m\), of the disk means of \(e^{qm|k_b|}\). Those means are bounded uniformly for bounded \(b\) by integrability of \(|w-b|^{-qm}\) and tend to one as \(|b|\to\infty\). Dominated convergence finishes, with the lower bound one immediate. For \(m=0\) use continuity.

**CITED.** The Jensen estimate follows the Brezis–Merle argument. The paper derives the approximate limit for suitable exact folds using approximate fillings. The analytic implication above needs no arithmetic comparison.

## Limits

The disk may depend on \(q,W\). For a family, absence of an atom at each index gives no uniform radius. An assigned value at a single point need not equal the approximate limit.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), test before using exponentials.** A complex pressure comparison in density could give a ratio in mean at one mesh. To pass to meshes test uniform absence of concentrating curvature. Even \(W_n(z)=\log|1-nz|\) has value zero at the origin for each \(n\), yet every fixed neighborhood eventually contains a zero and \(e^{2|W_n|}\) is then nonintegrable. Failed without a uniform near-zero estimate.
