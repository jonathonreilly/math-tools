---
name: Bounded recovery on shrinking modular bands
does: Turn a persistent averaged signal on narrow spectral vectors into a signal on uniformly bounded algebra elements.
use_when: Clipping controls amplitude but spreads frequency, and the modular action has scalar fixed points.
kind: construction
field: Modular theory
status: proved
checked: Codex checked the varying predual test, phase expansion and second filter by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-recovery-for-modular-spectral-averages-September-23-2026/Bounded-recovery-for-modular-spectral-averages-September-23-2026.pdf §§3–4, norm ergodic limits and bounded recovery theorem
found: 2026-12-22
---

## Statement

PROVED. Let $M$ have faithful normal state $\phi$ with centralizer $M_\phi=\mathbb C1$. In its standard Hilbert space let $\xi$ implement $\phi$, $D=\log\Delta_\phi$, $U_t=e^{itD}$. Let $m$ be the ultralimit along a fixed free ultrafilter of uniform averages on $[-k,k]$, $k\in\mathbb N$. Fix bounded $T$, real $s$ and unit vectors $h_n$ with $D$ support in $[s-\delta_n,s+\delta_n]$, $\delta_n>0$ tending to zero. If $\limsup_n m_t\|TU_th_n\|^2>0$, on a subsequence there exist $v_n\in M$ with uniformly bounded operator norm, $\inf_n\|Tv_n\xi\|>0$ and $v_n\xi$ supported within $4\delta_n$ of $s$.

## Why it works

Take a smooth multiplier $0\le f\le1$ equal to one on $[-1,1]$ and supported on $[-2,2]$. Translation and dilation keep its Fourier kernel's $L^1$ norm $C_1$ fixed. Filter approximants in $M\xi$ at width $\delta_n$, using modular automorphisms, and normalize to $y\xi$ within $2\delta_n\le1$ of $s$ spectrally. Retain averaged signal $\ge2\gamma>0$. Then $\phi(y^*y)=1$, $\phi(yy^*)\le e^{s+1}$.

For **fixed** $y$, average $z_t=\sigma_t(y)$. Denote averages of $z_t^*z_t,z_tz_t^*$ by $A,B$ and of $\phi(z_t^*\,\cdot\,z_t)$ by $\psi$. Hilbert ergodicity gives $A\xi\to\xi$. Predual norm convergence $\psi\to\phi$ follows because the annihilator of all translated differences is scalar. CHECKED. Choose the interval large enough that $\|\psi-\phi\|\le\|y\|^{-2}$ before testing on the moving $B$. This costs at most one, even if $\|y\|$ diverges with $n$. Choose also for signal, then discretize all three integrals together with weights $p_i$ and samples $z_i$.

For independent uniform phases let $z=\sum\sqrt{p_i}\epsilon_i z_i$. The expected squared signal is $\ge\gamma$. The two phase pairings give $A^2+\sum p_i z_i^*Bz_i-\sum p_i^2(z_i^*z_i)^2$ for the operator fourth moment. Thus $\mathbb E\phi(|z|^4)\le C=4+e^{s+1}$. Clip singular values at $K\ge2\|T\|\sqrt{C/\gamma}$ and filter again at width $2\delta_n$. CHECKED. The filter fixes $z\xi$, so the root mean squared vector error is at most $\sqrt C/K$. Some realization has signal norm at least $\sqrt\gamma/2$ and norm at most $C_1K$.

## Limits

No uniform averaging time or constant uniform in $s$ is obtained. One positive instantaneous value is insufficient. The external bicentralizer reduction was not checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed as a literal substitution of physical time. Finite thermal matrix states have nontrivial centralizers. Test a nonconstant spectral projection of the density operator. It is fixed, preventing the predual convergence above. The two-filter step could still be used after a separate fourth-moment estimate.
