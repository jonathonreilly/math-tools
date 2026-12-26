---
name: Density with a finite-dimensional quotient
does: Certify completeness of coupled trial spaces by removing a finite obstruction inside the trial family.
use_when: Separate projections of the trial spaces are dense but a common lift or shared coefficients tie them together.
kind: local-to-global
field: Hilbert complexes and PDE approximation
status: proved
checked: Codex derived the distance formula and both directions and verified the persistent error example.
source: https://arxiv.org/pdf/2612.41104v1 §3, pp. 6–9, Theorems 3.1–3.2, Corollary 3.3, Example 3.4
found: 2026-12-26
---

## Statement

PROVED. Let $Z=B\oplus^\perp H$ be Hilbert, $B$ closed and $H$ finite dimensional. Take nested finite-dimensional linear subspaces $L_N\subset Z$ and a fixed translate $u$. Put $K_N=L_N\cap B$ and $S_N=P_H L_N$. Then $\bigcup_N(u+L_N)$ is dense in $u+Z$ iff $\bigcup_N K_N$ is dense in $B$ and $S_N=H$ eventually. In a closed-range Hilbert complex take $Z$ the closed fields with homogeneous trace, $B$ the relative exact range and $H$ its harmonic complement.

For $s\in S_N$, take any $v\in L_N$ projecting to $s$, and set $Q_Ns=(I-P_{K_N})P_Bv$. Then
\[
\operatorname{dist}(b+h,L_N)^2=\min_{s\in S_N}\big(\|(I-P_{K_N})b-Q_Ns\|^2+\|h-s\|^2\big).
\]
Under density, $\|Q_N\|\to0$.

## Why it works

CHECKED. Changing $v$ adds an element of $K_N$, so minimization over that kernel gives the formula. Under density the nested images fill $H$. Choose a right inverse $R$ of $P_H$ in one fixed $L_{N_0}$. If $v_j$ approximates $b$, then $v_j-RP_Hv_j$ approximates it inside the kernel, using nestedness. Conversely approximate $b-P_BRh$ by kernel vectors and add $Rh$. Finally $Q_N=(I-P_{K_N})P_BR$ converges uniformly on the unit ball because $P_BR$ has finite rank.

## Limits

CHECKED. For orthonormal $e_i$ spanning $B$ and unit $h$ spanning $H$, take $L_N=\operatorname{span}(e_1+h,e_2,\ldots,e_N)$. The two projections look complete while $h$ remains at distance $1/\sqrt2$ since $\min_t[t^2+(1-t)^2]=1/2$. This is a density criterion, with no approximation rate. Random feature convergence and PDE experiments were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open as a diagnostic for S3(b). For nested spans of reconstructed field words, isolate a proposed finite missing sector and test exact cancellation of its coordinates in the remaining span. A fixed residual like the example kills a density claim based on projections. The actual missing field sector has no established finite dimension. Even a successful density test needs the same gap bound on the combined span.
