---
name: A two-sided closure defect from one Laplace filter
does: Certify proximity of a correlation matrix to a semigroup by a positive resolvent energy.
use_when: Only integrated correlations, response and a first-energy budget are available.
kind: comparison
field: Finite Markov chains
status: proved
checked: CHECKED by Codex by expansion and integration by parts. No empirical enclosure or physical response calibration tested.
source: https://hexagonmath.org/2612.07509v1 — Filtered certificates section, observable energy and uniform certificate theorems, filtered appendix · [TeX 15](../work/15.txt) lines 904, 937, 408
found: 2026-12-27
---

## Statement

PROVED. In stationary real \(L^2\) of a finite irreducible chain with generator \(L\), write \(S=(L+L^\dagger)/2\). Let \(F\) have centered orthonormal columns. Set \(C(t)=(e^{tL}F)^*F,\ R(t)=(e^{tL}F)^*(-S)F\). For reference \(B\) with \(-\mathrm{sym} B\ge\kappa I,\ \kappa>0\), \(s>0\), hats denoting Laplace transforms at \(s\), set
\[
 W=\mathrm{sym}\{[I-(sI+B)\hat C^T-2\hat R^T](sI-B^T)+B\}+R(0).
\]
Then \(W=Y_\pm^*(sI-S)Y_\pm\), where \(E=LF-FB^T,\ Y_+=(sI-L)^{-1}E,\ Y_-=(sI-L^\dagger)^{-1}E\). In particular \(W=0\) iff \(E=0\), and
\[
 \sup_{t\ge0}\|C(t)-e^{tB}\|\le\sqrt{\|W\|/s}\,[1+(s+\|B\|)/\kappa].
\]

## Why it works

CHECKED. For \(U=(sI-L)^{-1}\), \(F^*UF=\hat C^T\) and \(F^*L^\dagger UF=I-s\hat C^T-2\hat R^T\). Expand \(\mathrm{sym}(E^*UE)\) without commuting the measured matrices. Substitute \(E=(sI-L)Y_+\), or take the adjoint first. In Duhamel's formula the error forcing is \(sZ-Z'\) for \(Z=(e^{tL}Y_+)^*F\). Its primitive terms cost \(1+e^{-\kappa t}\) times \(\sup\|Z\|\), the integral costs \((s+\|B\|)(1-e^{-\kappa t})/\kappa\) times that norm.

## Limits

An upper bound for \(R(0)\) adds its slack directly. Exact forward closure leaves hidden modes unconstrained.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, open as a diagnostic. Use \(L=-H\) in a finite spectral compression, with \(R=-C'\), to test leakage of a proposed observable space at fixed physical \(s\). A slow orthogonal direct summand survives even \(W=0\). Require density or separate trace control.
