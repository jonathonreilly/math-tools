---
name: Adjacent-level cancellation for an asymmetric operator test
does: Build a vector on which an adjoint is small by cancelling all interior ladder levels before estimating norms.
use_when: A forward matrix element must survive while the reverse action is suppressed.
kind: construction
field: Quantum information and operator theory
status: proved
checked: Codex checked the symmetric-word counts, telescoping identity, centering and strict numerical margin. No full oscillator or coding proof replay.
source: https://hexagonmath.org/2612.05787v1 §§3–5 strict test and excitation grouping, §§7–9 shift identity and gain iteration
found: 2026-12-22
---

## Statement

PROVED construction, stated as a Hilbert space lemma. Take bounded operators $T$ on $\mathcal K$, $L,B$ on $\mathcal H$, real $\lambda>0$, orthonormal $Z_0,\ldots,Z_J\in\mathcal K$, $Z_{-1}=0$, and $A_i\in\mathcal H$ satisfying $\sqrt i\,BA_i=\lambda L^*A_{i-1}$ for $1\le i\le J$. Put $r_i=TZ_i-\sqrt i Z_{i-1}$, $\Xi=\sum_{i=0}^J A_i\otimes Z_i$, $O=L\otimes I-\lambda^{-1} B^*\otimes T^*$. Then
$$\|O^*\Xi\|\le\|L^* A_J\|+\lambda^{-1}\sum_{i=0}^J\|BA_i\|\|r_i\|.$$
If a unit vector $Y$ has $|\langle Y,O\Xi\rangle|\ge9/10$, $\|O\Xi\|\le11/10$ and the right side is at most $1/10$, then $\|O\Xi\|^2+\|O^*\Xi\|^2<2|\langle Y,O\Xi\rangle|^2$.

## Why it works

Substitute $TZ_i$ into $O^*\Xi$. The lowering term at $i$ cancels precisely the positive term at $i-1$. To produce an approximate ladder take orthonormal letters $u,w$ and a bounded $J_0$ with $\langle u,J_0u\rangle=0$, $\langle u,J_0w\rangle=1$. Use the normalized equal sum $Z_i$ of words with $i$ copies of $w$ among $M$ places, and $T=M^{-1/2}\sum_j(J_0)_j$. Each output with $i-1$ excitations has $M-i+1$ predecessors. CHECKED that the lowering coefficient is $\sqrt{i(1-(i-1)/M)}$, and leakage from applying $J_0$ to an excited site is suppressed for fixed $i$ as $M$ grows. The limiting squared residual is at most $(i+1)\|J_0u\|^2$.

For iteration normalize $\Xi$ by $s=\|\Xi\|$, center $O^*$ on $\Xi/s$ and project the target off $\Xi/s$. Centering costs at most $\|O^*\Xi\|/s$ in the normalized transition. Dividing by that transition cancels the norm factor $1/s$ in both estimates. The paper constructs the exact coefficient recurrence using displaced oscillator states and repeats this trade to improve the ratio of exponents.

## Limits

The upper boundary and the forward overlap are independent obligations. An approximate recurrence introduces another sum of errors. The paper uses a CITED finite-channel variance criterion. I did not check the full dilation, energy-constrained coding argument or accompanying Lean project.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth testing on a graded boundary observable before estimating a norm. Compute the first two nontrivial representation transitions and test the exact intertwining equality and the final boundary cost. CHECKED that taking $O$ itself to be the self-adjoint Wilson transfer fails the strict test by Cauchy–Schwarz. An auxiliary nonsymmetric operator would still need a proven relation to the pressure.
- ARGUED — relevant to activation and zero-capacity questions for non-Gaussian quantum channels admitting a displacement ladder.
