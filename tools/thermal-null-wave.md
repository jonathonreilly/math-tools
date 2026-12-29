---
name: A strip kernel hiding a late response
does: Build positive spectra with doubly exponentially close thermal curves and opposite late responses while matching fixed readouts exactly.
use_when: The data are a Laplace-type curve with a first-moment budget and the target oscillates far along an edge of its analytic strip.
kind: counterexample
field: Analytic continuation
status: proved
checked: CHECKED by Codex by contour bounds, moment matching and the limiting response calculation
source: https://doi.org/10.5281/zenodo.25655908 §2.1 Theorem 2.1 pp. 3–5
found: 2026-12-26
---

## Statement

PROVED (deterministic part). Fix A,M>0, σ≥0, and any finite list of times h∈[0,1] and positive odd integers j. For a positive measure μ on [0,∞) write
\[
 F(h)=\int\frac{\cosh((1/2-h)x)}{\cosh(x/2)}dμ,\quad
 J(T)=\int\tanh(x/2)e^{-\sigma^2x^2/2}\sin(Tx)dμ .
\]
For every sufficiently large T there are two such measures of mass ≤A with ∫x tanh(x/2)dμ≤M. They agree at the selected times and on the selected ∫x^j tanh(x/2)dμ, and can agree on mass and the first such moment. Yet sup_h |F₊−F₋|≤exp(−c exp(πT)), while J₊(T)>c′ and J₋(T)<−c′ for constants c,c′>0 independent of T. The common table is chosen in the construction.

## Why it works

CHECKED. Take L=T−s for fixed s>0 to be chosen, n=⌈exp(πL)⌉ and
\[
 k_n(z)=e^{-z^2}(1+\cosh(\pi z)/n)^{-n}
       =\int_{\mathbb R} H_n(x)e^{izx}dx .
\]
In |Im z|≤1/2 the denominator base has modulus ≥1. Differentiating a fixed number of times costs at most a polynomial times an exponential linear in |Re z| against Gaussian decay. Shift to either edge and integrate by parts to get |H_n(x)|≤C_p exp(−|x|/2)(1+|x|)^{-p} for every fixed p. At Re z=L the squared modulus of the base is ≥1+sinh²(πL)/n², bounded away from one. Thus k_n and fixed derivatives there are doubly exponentially small.

Fold cosh(x/2)H_n(x)cos(Lx)dx by |x|. Its thermal transform is Re k_n(L+i(1/2−h)). Endpoint derivatives control the odd rows. Product-to-sum and weighted dominated convergence leave the response limit
\[
 \tfrac12\int_{\mathbb R}\sinh(x/2)H_\infty(x)e^{-\sigma^2x^2/2}\sin(sx)dx,
\]
where H∞ transforms to exp(−z²−cosh(πz)) on the real line. The high-frequency term vanishes by Riemann–Lebesgue and some s gives a nonzero limit by Fourier uniqueness. Correct finite rows on a compact interior interval by the inverse Gram matrix of an independent row basis, at the same tiny error cost. Add and subtract a small fixed multiple of this wave from a common integrable majorant with a positive background there. Rescale for the budgets. The common density's late sine transform vanishes.

## Limits

The construction permits unbounded support. A hard band changes the approximation rate. Agreement on weighted odd moments should not be read as agreement on arbitrary unweighted moments. The sampling lower bound needs the paper's observation models separately. No field-theory realization is implied.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A test against recovering late real-time signs by analytic continuation with cutoff-dependent errors. A direct Euclidean trace proof avoids this issue. The wave does not give two Wilson theories or refute a Euclidean gap.
