---
name: Local heat comparison after solenoidal projection
does: Compare a projected heat response on a dilated manifold with a cut-off Euclidean response at the same short-time exponent.
use_when: Leading coefficients vary, the pressure is nonlocal and a direct second derivative estimate is not time integrable.
kind: comparison
field: Geometric fluid equations
status: proved
checked: CHECKED by Codex by rescaling the volume chart and both time integrals
source: https://mathpreprints.org/TPTCP.CPJPF/ v2 §§2–3 Lemma 3.1 pp. 3–5
found: 2026-12-26
---

## Statement

**PROVED** independently of the blowup hypothesis. On a smooth closed Riemannian three-manifold take \(h=\epsilon^{-2}g\), \(Z_\epsilon(v)=\|\nabla_hv\|_2+\epsilon\|v\|_2\). Write \(S_h\) for Hodge heat and \(P_h\) for the orthogonal divergence-free projection including harmonics. Use Euclidean versions \(S,P\). In normal coordinates \(z\) of density \(m\), replace \(z_3\) by \(\int_0^{z_3}m(z_1,z_2,r)\,dr\), then divide all coordinates by \(\epsilon\). Let \(T\) insert vector components in this chart and extend by zero. Use a fixed rescaled smooth cutoff \(\chi_R=1\) on \(B_{2R}\), supported in \(B_{3R}\). For \(R\ge1\), sufficiently small \(\epsilon\) depending on \(R\), \(f\in L^{3/2}\) supported in \(B_R\), \(0<t\le1\),
\[
 Z_\epsilon(S_h(t)P_hTf-T(\chi_RS(t)Pf))
 \le(CR^{-1/2}+C_R\epsilon^2)t^{-3/4}\|f\|_{3/2}.
\]

## Why it works

**CHECKED.** The coordinate Jacobian removes the density, preserving the first jet since \(m-1=O(|z|^2)\). Thus no coefficient error enters divergence. Subtract the cutoff pressure gradient before projecting. The Newton potential tail of order \(r^{-2}\) times the cutoff derivative costs \(O(R^{-3/2})\|f\|_1\) in \(L^2\), with \(\|f\|_1\lesssim R\|f\|_{3/2}\). For the metric error integrate by parts once in the early half only. The integrals of \(s^{-3/4}(t-s)^{-1}\) on the first half and \(s^{-5/4}(t-s)^{-1/2}\) on the second both scale as \(t^{-3/4}\).

## Limits

Choose \(R\) before \(\epsilon\). This is a linear comparison. The singular profile needs a separate direct differential error estimate. I did not verify the nonlinear inverse or profile assumptions.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** The target is already flat and the Leray projection lacks a variable gauge connection.
- Navier–Stokes regularity (2026-12-26) — **ARGUED, conditional.** A candidate Euclidean singular solution must first meet Hypothesis 1.1, including the twisted time periodicity and spatial decay. This estimate supplies no such solution.
