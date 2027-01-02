---
name: Logarithmic growth as loss of conditional Fourier energy
does: Express a phase growth integral as a nonnegative Markov dissipation and identify its zero case.
use_when: A projective recursion is a rotation in angle followed by an additive shear in slope.
kind: decay-and-gaps
field: Random Schrödinger operators
status: proved
checked: CHECKED by hand, Abel cutoff, factor one half and equality case
source: https://arxiv.org/pdf/2612.35773v1 §§3–5, Eqs. 3.4 and 4.14–34, Proposition 4.1 and Lemma 5.1
found: 2026-12-26
---

## Statement

PROVED ([§4](https://arxiv.org/pdf/2612.35773v1#page=19), abstracted at the phase recursion). Let \(P\) be a Markov kernel with stationary probability \(F\), \(0<b<\pi\), \(c\) real measurable. Suppose probability kernels \(\mu_v\) on angles modulo \(\pi\) are atomless almost everywhere, integrate both \(|\log|\cos(\phi+x)||,\ x=0,b\) under \(F(dv)\mu_v(d\phi)\), and satisfy
\[
 \mu_v=\int P(v,dw)(T_w)_*\mu_w,\qquad
 \tan T_w\phi=\tan(\phi+b)+c(w).
\]
Define \(g_x(t,v)=\int e^{it\tan(\phi+x)}d\mu_v,\ h=e^{itc(v)}g_b\). Then
\[
 \int\log\left|\frac{\cos(\phi+b)}{\cos\phi}\right|\,d\mu_v\,dF
 =\tfrac12\int_0^\infty(\|h\|_2^2-\|Ph\|_2^2)\frac{dt}{t}.
\]
With \(\|P\|_{L^2_0(F)}\le\rho<1\), nonconstant \(c\) modulo null sets makes this strictly positive. For the paper's stationary phase selection in the bounded Markov potential model, \(c=(V-\lambda+2\cos b)/\sin b\) and the left side is the Lyapunov exponent.

## Why it works

CHECKED. \(g_0=Ph\) and the squared moduli use two independent angles conditional on the **same** state. Write \(\Delta_x=\tan(\phi+x)-\tan(\psi+x)\). With damping \(e^{-\tau t}\) the cosine difference integrates against \(dt/t\) to \(\tfrac12\log[(\tau^2+\Delta_0^2)/(\tau^2+\Delta_b^2)]\). Absolute integrability for fixed \(\tau\) follows by subtracting 1 in each cosine. The absolute value after integration is dominated by \(|\log|\Delta_0/\Delta_b||\), bounded by the four integrable log cosines as the sine numerator cancels. Let \(\tau\downarrow0\), using monotonicity on the nonnegative norm side. Each angle contributes the same log ratio.

Zero forces \(h\) and \(g_0\) constant in state on a dense countable set of frequencies. Continuity and Fourier uniqueness identify all conditional laws a.e. Divide by their common \(g_b\) near zero to identify \(c\).

## Limits

CITED projective regularity in the paper gives atomlessness and log integrability. I did not rebuild that input or the uniformity argument. A finite frequency band provides a lower bound but strict positivity alone gives no quantitative uniform lower bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED open only for an auxiliary transition with independently known contraction, e.g. averaging independent gauge rotations. Kill if the transition is the physical transfer chain itself or if the observable is gauge invariant under that average. In the latter case \(Ph=h\) and the gain is exactly zero. A scalar random shear alone also lacks a nonabelian discriminator.
