---
name: Local flip ratios without expanding the partition function
does: Control conditional spin weights and off-diagonal coherences at high temperature uniformly in volume.
use_when: Expanding a whole Gibbs matrix loses the volume but the conjugated flip remains local to low orders.
kind: comparison
field: Quantum statistical mechanics
status: proved
checked: Codex derived the sandwich identity and uniform remainder for the stated class
source: https://hexagonmath.org/2612.08388v1 §6.1, Lemma 12, equations (25)–(26), p. 17
found: 2026-12-26
---

## Statement

PROVED for the paper's transverse-field chain. CHECKED extension by the same argument. Let $K$ be a sum of Hermitian one- and two-qubit terms, each of norm at most $J$, at most $d$ meeting each site. Fix $j$ such that $\Delta=X_j KX_j-K$ is diagonal in the computational basis ($X_j$ flips bit $j$). Write $\rho=e^{-\beta K}/\operatorname{Tr}e^{-\beta K}$ and $p_x=\rho_{xx}$. For $0\le\beta\le\beta_0(J,d)$,
\[
 p_{x^j}/p_x=1-\beta\Delta_{xx}+O_{J,d}(\beta^2),\qquad
 |\rho_{x,x^j}|\le C_{J,d}\beta\sqrt{p_xp_{x^j}} .
\]
Here $x^j$ is the flipped string. The coherence bound needs no diagonal assumption.

## Why it works

CHECKED. A commutator with a term grows support by at most one site. Starting on $s$ sites, the order-$k$ sum is bounded by $\|A\|(2Jd)^k s(s+1)\cdots(s+k-1)$. Thus for single-site Pauli $U$, $R=\rho^{1/2}U\rho^{-1/2}$ satisfies $R^*R=I-\beta(UKU-K)+O(\beta^2)$. For $U=X_j$ evaluate in $v=\rho^{1/2}|x\rangle/\sqrt{p_x}$. The left side gives the exact ratio. Conjugating the bounded-support $\Delta$ by $\rho^{1/2}$ changes it by $O(\beta)$ and makes $v$ its exact eigenvector. For $U=Z_j$ the off-diagonal entry of $U\rho U-\rho$ is $-2\rho_{x,x^j}$. Sandwich $R^*R-I$ between the corresponding columns of $\rho^{1/2}$.

## Limits

Small inverse temperature relative to the local interaction norm is essential to this argument. The prediction sample bounds and learning algorithm were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for a direct weak-coupling application. A volume-free Taylor bound is useful only while its commutator series is summable. The bare Wilson coupling grows, and a continuum electric generator need not be bounded.
