---
name: Removing time averages by a subadditive commutator
does: Promotes integrated convergence to fixed-time convergence using an averaged short-time defect of a single reference probe.
use_when: Laplace averages converge and pointwise oscillations are bounded only through a translation-invariant trace.
kind: comparison
field: Quantum transport
status: proved
checked: CHECKED by the reader for the integrated modulus and the factor four.
source: https://github.com/shok-ing/anderson-3d-lean/blob/c9325291dd4e1bba1dffe10f2d530322be3e88a5/diffusion/paper/main.pdf §11 Proposition 11.1 pp. 44–45, equations (46)–(48)
found: 2026-12-26
---

## Statement

PROVED (abstract step). Let $Z_T(u)$ be uniformly bounded measurable random functions on $u\ge0$ with integrals against each $L^1$ weight converging in mean to those of a bounded $Z$, continuous in mean at $u_0\ge0$. Suppose
\[
\mathbb E|Z_T(u+h)-Z_T(u)|\le C r_T(h)
\]
for all permitted times, where $r_T$ is even, nonnegative, measurable, subadditive, and
$\lim_{\delta\downarrow0}\limsup_{T\to\infty}\delta^{-1}\int_0^{2\delta}r_T^2=0$.
Then $Z_T(u_0)\to Z(u_0)$ in mean. Testing just $e^{-ku}$, $k=1,2,\ldots$, suffices by density.

## Why it works

CHECKED. For $0\le h\le\delta$ average $r_T(h)^2\le2r_T(v)^2+2r_T(v-h)^2$ over $[\delta,2\delta]$. The supremum costs at most $4\delta^{-1}\int_0^{2\delta}r_T^2$. Compare with a right-hand average at $u_0$, first taking $T$ large, then $\delta$ small. For density substitute $x=e^{-u}$ and approximate the transformed integrable function divided by $x$ with polynomials in $L^1(dx)$.

PROVED in the model. Use the mean-square commutator norm of a spatial phase with time evolution on a filtered point mass. The product rule and trace invariance give subadditivity. Expand its square to recover a reference packet's correlation deficit plus a small phase error. Thus the same integrated convergence near zero supplies the needed modulus.

## Limits

Weak averages by themselves allow narrow spikes. The proof needs a common reference controlling increments uniformly in the starting time. The companion finite-volume estimates and the authors' Lean build were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct gap test. An energy distribution accumulating at zero can have excellent time continuity. This could recover real-time correlations from estimates on averages.
- Three-dimensional Anderson transport for other single-site laws (2026-12-26) — ARGUED, untested. Check covariance of the squared commutator and the filtered origin error.
