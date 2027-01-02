---
name: A shifted drift test for diagonal occupation
does: Controls cumulative mass near a moving line when errors are paid against gradients of the tests.
use_when: The relative displacement has one sign but its step size may jump, and a pointwise derivative estimate loses a tail.
kind: bound
field: Kinetic theory
status: proved
checked: Codex verified the convolution, the common offset and absorption in a reduced measure formulation
source: https://arxiv.org/pdf/2612.37304 Theorem 7.1(ii) proof, pp. 65–66, (7.12)–(7.14)
found: 2026-12-29
---

## Statement

PROVED in the kinetic argument. CHECKED in the following one-coordinate formulation. Fix \(R\ge1,\ 0<d\le1,\ D>0,\ x_{n+1}\ge x_n+d\) for \(0\le n<N\). Let \(G\) convolve with \(N(0,2D)\), and let \(\mu_n\) be finite positive measures on the line. Assume every sequence of nonnegative bounded Lipschitz tests with bounded continuous derivatives satisfies
\[
\sum_{n<N}\int(\chi_n-G\chi_{n+1})\,d\mu_n
\le A\max_{n\le N}\|\chi_n\|_\infty+\epsilon\sum_{n<N}\int|\chi'_{n+1}|\,d\mu_n
\]
with \(A,\epsilon\ge0\). Put \(c=e^{-2}\Pr(|N(0,2D)|\le1)\). If \(\epsilon\le cd/2\), then
\(O=\sup_r\sum_{n<N}\int e^{-|y+x_n-r|/R}\,d\mu_n(y)\le4RA/(cd)\).
This formulation absorbs the paper's history-to-current comparison into the input.

## Why it works

CHECKED. With \(w(s)=e^{-|s|/R}\), take \(-\Psi'(s)=D^{-1}\int_0^\infty e^{-dt/D}w(s-t)\,dt\), \(\Psi(+\infty)=0\). Integration gives \(\|\Psi\|_\infty=2R/d\) and \(D\Psi''+d\Psi'=-w\). Integrate the drifted heat semigroup to time one. On Gaussian displacements of size at most one the loss is at least \(c w\) after expectation.

Set \(\chi_0(y)=\Psi(y+x_0-r)\) and \(\chi_{n+1}(y)=\Psi(y+x_n-r+d)\). Monotonicity makes \(\chi_n\ge\Psi(y+x_n-r)\). Each derivative samples the same offset \(r-d+t\) across all times. Its total integral is at most \(O/d\). Thus \(cO\le2RA/d+\epsilon O/d\).

## Limits

ARGUED. A pointwise bound by a constant times \(w\) for the derivative can fail when \(Rd\le D\). The common shift is essential here. I did not rederive the sampled-array comparison of §6.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. Equal-speed replica channels have zero relative drift. The price diverges before any cutoff estimate.
