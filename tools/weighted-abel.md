---
name: Euler integration by logarithmic collision weights
does: Reduce a weighted divisor integral on a general punctured linear system to a coefficient of a single series.
use_when: Local multiplicities have a generating function and ordering distinct support points creates diagonal corrections.
kind: counting
field: Enumerative geometry
status: proved
checked: CHECKED by Codex by deriving the three generating factors and specialization at zero
source: https://hexagonmath.org/2612.08298v1 §4, weighted Abel fibres, and §6 for the parity comparison
found: 2026-12-26
---

## Statement

PROVED for the displayed recurrence. Let \(C\) be a smooth connected projective complex curve of genus \(g\ge2\), \(\ell\ge2g-1\), \(L\) general in \(\mathrm{Pic}^{\ell}(C)\) and \(U=|L^2|\) minus a general hyperplane. Put \(P_0=P_1=1,\ P_m=P_{m-1}-TP_{m-2}\). Integrating by constructible Euler characteristic,
\[
 \int_U\prod_{p\in\operatorname{supp}D}P_{\operatorname{mult}_pD}(T)\,d\chi
 =[z^{2\ell-g}]\frac{(1-4Tz+Tz^2)^g}{(1-z+Tz^2)(1-Tz^2)}.
\]

## Why it works

Write \(A_0=\log\sum_{m\ge0}P_m z^m,\ A_i=(z\partial_z)^i A_0\). On ordered tuples allow collisions, giving each positive weight \(w\) the coefficient \([z^w]A_0\), with \(1/r!\) for \(r\) labels. At each point exponentiation recovers the original multiplicity weight. On the fibre of \((p_i)\mapsto\mathcal O(\sum w_i p_i)\) over \(L^2\), the hyperplane pulls back to \(\sum w_i\eta_i\) with \(\eta_i\) the point class. The normal bundle of a regular fibre is trivial. By adjunction and Gauss–Bonnet integrate the Picard point pullback times \(\prod(1+(2-2g)\eta_i)/(1+\sum w_i\eta_i)\).

## Limits

CHECKED. The \(g\) factors pairing with the Picard point give degree \(g!\prod w_i^2\), hence \(A_2^g\) after factorial cancellation. The remaining numerator gives \(\exp((2-2g)A_0)\), the reciprocal gives \(1/(1+A_1)\). Extract degree \(2\ell\). At \(T=0\) the result is one, as for a projective space minus a hyperplane. Special or singular fibres need corrections. I did not verify the vanishing-cycle comparison.

## Tried on

- Gopakumar–Vafa theory (2026-12-26) — Try higher covers when local contributions factor over collisions. A dependence on relative positions would break the product rule.
- Yang–Mills — No Euler-characteristic representation for the positive Wilson integral identified.
