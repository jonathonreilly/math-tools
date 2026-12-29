---
name: A reflected transport resolvent for Hermite covariances
does: Solve a parity-damped infinite covariance equation by a positive mixture of rank-one coherent states.
use_when: Streaming has square-root ladder coefficients and the additional noise flips parity.
kind: algebraic
field: Kinetic plasma theory
status: proved
checked: CHECKED by Codex by differentiating each coordinate, solving the jump and computing the trace
source: https://hexagonmath.org/2612.07017v1 §3, third theorem part 3 and its generating-function proof
found: 2026-12-26
---

## Statement

PROVED for the reduced white-noise model at zero collision frequency. Let \(\omega,\gamma,Q>0,\ D\ge0\), indices \(m\ge0\), \((Sz)_m=\omega(\sqrt{m+1}z_{m+1}-\sqrt m z_{m-1})\) with missing term zero, and \(P_{mm}=(-1)^m\). The entrywise equation
\[
 SC+CS^T+2\gamma C+2D(C-PCP)=2Q e_0e_0^T
\]
has a positive trace-class solution
\[
 C=2Q\int \rho(x)v(x)v(x)^Tdx,\quad v_m(x)=e^{-x^2/2}x^m/\sqrt{m!}.
\]
Write \(h=\sqrt{\gamma(\gamma+2D)},\,r=D/(\gamma+D+h)\). Then \(\rho(x)= e^{-2h|x|/\omega}(\mathbf1_{x>0}+r\mathbf1_{x<0})/[\omega(1-r)]\).

## Why it works

CHECKED. \(Sv=-\omega v'\), \(Pv(x)=v(-x)\). Integration by parts reduces the equation to \(\omega\rho'+2\gamma\rho+2D(\rho-\rho(-x))=\delta_0\). The decaying modes give ratio \(r\), and the jump has size \(1/\omega\). Since \(\|v(x)\|=1\), integration gives \(\operatorname{Tr}C=Q/\gamma\). Moreover \(\sum_m m^p v_m(x)^2\) is the \(p\)-th raw Poisson moment at \(x^2\), integrable here for any nonnegative integer \(p\).

## Limits

ARGUED. The damping \(\gamma>0\) is essential for finite trace. The projected two-mode closure cannot establish a full turbulence law. I did not check the finite-collision interchange of limits or simulation fits.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No gap use identified. The damping needed for integrability is an input. Gauge representation couplings do not have this single ladder recurrence.
