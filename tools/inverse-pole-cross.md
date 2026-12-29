---
name: Tracking a spectral atom by reciprocal continuation
does: Promotes analytic dependence of short-distance data to analyticity of an isolated lowest energy.
use_when: Positive Laplace moments extend in the parameter but their bilateral series stops at the desired pole.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: CHECKED here, residue, uniform atom weight and coefficient interpolation
source: https://mathpreprints.org/LXLMB.XRCJJ/v1.pdf §4, Lemmas 4.1–4.2 and proof of Theorem 1.1, pp. 18–20
found: 2026-12-26
---

## Statement

PROVED (abstracted hypotheses). For real \(u\) near \(u_0\) suppose
\(k_u(n)=\int e^{-|n|E}\,d\sigma_u(E)\), \(n\in\mathbf Z\), with finite positive measures supported on \(\{m(u)\}\cup[m(u)+3\kappa,\infty)\), \(\kappa>0\) fixed. Assume \(m\) continuous at \(u_0\), \(m(u_0)>0\), and the mass of the atom there positive. Each moment is holomorphic on a common complex disc about \(u_0\) with \(|k_u(n)|\le Ce^{-\nu|n|}\), \(\nu>0\). Then \(m\) is real analytic in a neighborhood of \(u_0\).

## Why it works

CHECKED. Push to \(e^{-E}\in[0,1]\). Moment convergence including order zero gives weak convergence, so a fixed continuous cutoff in the empty interval bounds the moving weight \(Z_u\) below. Sum the bilateral series \(g_u(z)=\sum_n k_u(n)e^{nz}\) to integrate \(\sinh E/(\cosh E-\cosh z)\). The atom contributes \(Z_u/(m(u)-z)\) plus a uniformly bounded analytic part near the pole. The tail is uniformly bounded there by separation. Thus \(1/g_u\) has derivative \(-1/Z_u\) at its zero and is uniformly holomorphic there for real parameters. Along the remaining real segment positivity of the atom and uniform derivative bounds on a narrower strip keep \(g_u\) away from zero.

Near \(z=0\) the reciprocal is jointly analytic. Continue its Taylor coefficients along a chain of discs. On a parameter disc the coefficient of order \(j\) is bounded by \(M(2/\rho)^j\), on its real diameter by \(M(2/(5\rho))^j\) if the real slices extend boundedly to radius \(3\rho\). The two-constants theorem on a slit parameter disc gives \(M(2/(5^\omega\rho))^j\). Shrink around the interior slit point until \(\omega>\log4/\log5\), reaching radius \(2\rho\). Finitely many steps suffice, with uniqueness on overlaps. Apply the implicit function theorem.

## Limits

The extension radius can shrink at each step. The paper's uniform isolation and its CITED model inputs were not independently established here. No exclusion of a continuous spectral edge follows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a first gap estimate. The needed complex exponential bound already gives decay for the chosen observable. Even a real pole could disappear in the limit through loss of its weight. Test that weight first before using this to track a candidate glueball.
