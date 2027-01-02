---
name: Diagonal divergence with finite time grids
does: Assemble arbitrarily small finite-time witnesses into one almost-everywhere divergent orbit in countably many norms.
use_when: Each new example may need arbitrarily many times and must not spoil earlier observations.
kind: counterexample
field: Harmonic analysis
status: proved
checked: CHECKED summability and the density argument by hand.
source: https://arxiv.org/pdf/2612.37186v1 §3.2, Lemma 3.9, p. 27
found: 2026-12-28
---

## Statement

PROVED. Let $U_t$ on $\mathbb R$ be the multiplier $e^{it|\xi|^\alpha}$, $0<\alpha<1$, and $X_i$ a sequence of Bessel potential spaces (norm $\|(1-\partial_x^2)^{s_i/2}f\|_{p_i}$, $1\le p_i\le\infty$). Suppose for every $k\ge1,\delta>0$ there is real Schwartz $P$ with $\|P\|_2+\max_{i\le k}\|P\|_{X_i}<\delta$, and a finite nonempty rational grid $T\subset[4^{-k-1},2\cdot4^{-k-1}]$ with $\max_{t\in T}|U_tP|\ge1$ on $E\subset[-k,k]$. Assume $|E\cap I|\ge c|I|-2^{-k}$ for every subinterval, with fixed $c>0$. Then a real $f\in L^2\cap\bigcap_i X_i$ has infinite absolute limsup along rational times decreasing to zero almost everywhere. Real parts may replace absolute values throughout.

## Why it works

CHECKED. Start at zero. Add $A_kP_k$ to the partial sum $f_{k-1}$ with $A_k=k+2+\sup_{x,t}|U_tf_{k-1}|$ finite by Fourier integrability. Choose $\delta=2^{-k}/(A_k\sqrt{1+\sum_{i<k}|T_i|})$. This ensures convergence in every indicated norm. Unitarity bounds the squared $L^2$ norm of the maximum of the later tail on grid $k$ by $|T_k|(\sum_{j>k}A_j\|P_j\|_2)^2\le4^{-k}$. These errors tend to zero almost everywhere. Reverse Fatou on each interval gives density at least $c$ there for $\limsup E_k$, hence full measure by differentiation.

## Limits

A single positive measure lower bound on the whole box cannot replace the interval condition in this proof. Constructing the witnesses is separate.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. The premise is a supply of arbitrarily small norm counterexamples, and it does not construct a uniform positive estimate.
- Endpoint Carleson problem for Schrödinger evolution (2026-12-28) — ARGUED. The assembly argument also works on cubes for a unitary group with bounded Schwartz orbits in the observation norm $L^\infty_x$. Test whether candidate higher-dimensional examples cover a fixed fraction of every subcube up to vanishing error. This step supplies no such examples.
