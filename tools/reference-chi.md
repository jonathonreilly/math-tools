---
name: Weighted operator basis for reference-system mixing
does: Turn a sum of Heisenberg observable bounds into a trace-distance bound uniform in an entangled reference.
use_when: A channel has sector estimates but the input may be entangled with an auxiliary system.
kind: decay-and-gaps
field: Quantum information
status: proved
checked: CHECKED by Codex — verified the dual basis and cancellation of small Schmidt weights.
source: https://hexagonmath.org/2612.05725v1 — §3, chi-squared bound with a reference
found: 2026-12-22
---

## Statement

PROVED. For a quantum channel $T$ on $D$-dimensional matrices and full-rank state $\sigma$, take a Hermitian basis $F_0=I,F_1,\ldots$ orthonormal under $\operatorname{Tr}(A\sigma^{1/2}B\sigma^{1/2})$. Let $\psi$ be a unit vector on system and finite reference, $\rho$ its reference marginal, $\omega=(T\otimes id)(|\psi\rangle\langle\psi|)$ and $\tau=\sigma\otimes\rho$. With inverses on support,
$$\|\omega-\tau\|_1^2\le\operatorname{Tr}[(\omega-\tau)\tau^{-1/2}(\omega-\tau)\tau^{-1/2}]\le\sum_{\alpha>0}\|T^\dagger F_\alpha\|_{\rm op}^2.$$
The first inequality is CITED by the paper.

## Why it works

CHECKED. Expand in $\sigma^{1/2}F_\alpha\sigma^{1/2}$, dual for the trace pairing. The identity term is $\tau$, and cross terms disappear. In Schmidt coordinates each term for $Y=T^\dagger F_\alpha$ is $\sum_{ij}\sqrt{\lambda_i\lambda_j}|Y_{ij}|^2$ on the Schmidt subspace. Replace the square root by the arithmetic mean and bound both row and column squared norms by $\|Y\|_{\rm op}^2$. Positivity and preservation of the marginal justify the support restriction.

## Limits

An exponentially large basis can nullify the gain. No verification of the paper's tensor-power asymptotics here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No immediate transfer. A pressure trace needs control of multiplicities, but the Wilson transfer operator is not given as this finite channel. Check any proposed normalization for a dimension-dependent sum before using it.
