---
name: Two independent boxes for a positive local limit
does: Turn uniform block fluctuations into a strictly positive lattice atom bound even with arbitrary exteriors.
use_when: Conditioning on an exact sum requires lower bounds at every target in a bounded scaling window.
kind: local-to-global
field: Critical Ising probability
status: proved
checked: Codex checked the frequency selection and the subsequence contradiction by hand.
source: https://doi.org/10.5281/zenodo.25646436 §§9–11, pp. 11–14, especially (9.3) and (11.1)
found: 2026-12-26
---

## Statement

PROVED, isolating sufficient hypotheses. Consider sums of \(\pm1\) spins in regular three-dimensional boxes of side comparable to \(L\). Given the complement, mutually separated subboxes are independent. Assume a uniform positive lower bound for either sign given all other sites. In every subcube of side \(r\), uniformly in its exterior, let the sum \(T\) satisfy
\[
 \operatorname{Var}T\ge c s_r^2,\qquad E(T-ET)^4\le C s_r^4 .
\]
Take \(s_1>0,\ s_L\to\infty\), and \(s_L/s_r\le C(L/r)^a\) for \(1\le r\le L\), with \(0<a<3\) and bounded adjacent dyadic ratios. The bounds apply also to the two chosen macroscopic cubes. Then for the sum \(S\) of one box,
\[
 |E(e^{iuS}\mid{\rm ext})|\le C'e^{-c'|u s_L|^{3/a}},\qquad |u|\le\pi/2 .
\]
For two separated macroscopic cubes, conditional on the common exterior, let \(m_i=ET_i\). For each finite \(K\), all large \(L\) and every parity-compatible \(j\) within \(Ks_L\) of \(m_1+m_2\),
\(P(T_1+T_2=j)\ge c_K/s_L\).

## Why it works

CHECKED. Symmetrize with an independent copy. The cosine expansion bounds \(1-|\phi_T|^2\) below by \(c(us_r)^2-C'(us_r)^4\). Descend dyadically to a fixed small nonzero band of \(|u|s_r\). At least \(c(L/r)^3\) separated blocks then contract. Fixed larger frequencies use isolated sites. Bounded \(|u|s_L\) is absorbed in the prefactor.

For a violating sequence, extract weak limits of both centered scaled sums by the moment bound, and a limit of the scaled targets. The Fourier bound gives entire densities. Each has isolated real zeros, so their convolution is everywhere positive. Span-two Fourier inversion and domination force \(s_L P/2\) to converge to that positive value.

## Limits

One analytic density can vanish. The exponent above one and the high-frequency bound on a full fundamental interval matter. The critical Ising boundary estimates rely on CITED comparison results, not independently verified here.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use for the gap. A continuous-action conditioning variant would first need a high-frequency estimate and uniform block variance after pinning. Lattice parity gives neither.
