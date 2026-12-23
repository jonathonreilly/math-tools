---
name: Localization from exponential state overlaps
does: Construct an explicit location measurement using only a translation-invariant Gram kernel.
use_when: Normalized pure states have exponential overlap in an unknown change time.
kind: construction
field: Quantum estimation
status: proved
checked: Codex checked the isometry, Fourier variance, clipping and Poisson exceptional-event cost.
source: https://hexagonmath.org/2612.05783v1 §2 one change point, §§3–4 comparison and receiver construction
found: 2026-12-22
---

## Statement

PROVED. Let normalized vectors $\psi_t$ in a complex Hilbert space be indexed by $t$ in a bounded closed interval $I$ with $\langle\psi_s,\psi_t\rangle=e^{-q|s-t|/2}$, $q>0$. There exists a positive operator valued measurement giving a real estimate with centered, translation-invariant error and variance $1/(2q^2)$ before clipping. Projection of the estimate onto $I$ has mean-square error at most this large for every $t\in I$. As $q\,\mathrm{dist}(t,\partial I)\to\infty$ the clipping bias is $o(1/q)$ uniformly at that distance.

## Why it works

Put $a=q/2$, $g(p)=\sqrt{a/\pi}/\sqrt{p^2+a^2}$. Send $\psi_t$ to $g(p)e^{-ipt}$ in $L^2(\mathbb R)$. Equality of Gram kernels makes this well defined and isometric on the closed span. Fourier transform with sign giving center $t$, compress the position measurement to the span, and assign an arbitrary report on its orthogonal complement. CHECKED by Plancherel,
$$\|g'\|^2=\frac a\pi\int_{\mathbb R}\frac{p^2}{(p^2+a^2)^3}\,dp=\frac1{8a^2}.$$
Evenness centers the error. Clipping is distance decreasing and the rescaled error distribution is fixed with finite first absolute moment.

In the Poisson application a vanishing pilot fraction locates disjoint windows of width of order $w=\kappa^{-3/4}\log(\kappa T)$ at fixed duration and rate. Conditional on $n$ jumps, close pairs or endpoint jumps cost probability $O((n+n^2)w/T)$. With correct clean-bin signs, squared integral error is $O(n^2w^2)$ even on these paths. Thus the exceptional contribution is $O(w^3)=o(\kappa^{-2})$.

## Limits

The complex inner products must match, not only their absolute values. This gives an allowed measurement, without a hardware implementation or a proof of quantum optimality. The exact homodyne comparison uses a CITED Brownian likelihood moment which I did not verify.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no gap application. Assuming the exponential overlap for Euclidean time translates would put a decay scale into the hypothesis.
- ARGUED — suggests a test for quantum change-point estimation with other stationary overlap kernels. Check whether the square root of the spectral density has a square-integrable derivative.
