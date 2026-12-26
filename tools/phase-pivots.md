---
name: Schur elimination for an indefinite phase integral
does: Bound a quadratic exponential of independent circle variables by a determinant and locate the sharp permanent extremizers.
use_when: A positive quadratic form can be shifted by a diagonal because every phase has fixed modulus.
kind: bound
field: Random matrices
status: proved
checked: Codex checked the Schur recursion, equality conditions and the transposition cancellation
source: https://hexagonmath.org/2612.08380v1 Part I.1–I.4, pp. 2–4, equation (2) and Theorem 2
found: 2026-12-26
---

## Statement

PROVED. For independent uniform complex unit phases $\xi_i$, Hermitian $C$ of size $t$, $I-2C>0$ and $C_{ii}\ge-1/2$,
\[
 \mathbb E e^{\xi^*C\xi}\le\det(I-2C)^{-1/2}
\]
with equality only for $C=0$. Consequently every complex $t\times t$ contraction $Z$ satisfies $|\operatorname{per}Z|^2\det(I-Z^*Z)\le4^{-t}$, with equality exactly for a permutation matrix multiplied by a diagonal unitary and $1/\sqrt2$.

## Why it works

CHECKED. Pivot $C=\left(\begin{smallmatrix}b&u^*\\u&A\end{smallmatrix}\right)$. The first phase integral contributes $e^b\sum_{\ell\ge0}|u^*\eta|^{2\ell}/(\ell!)^2$ for remaining phases $\eta$. Bound by $(1-2b)^{-1/2}\exp(2|u^*\eta|^2/(1-2b))$ because $2/(1-2b)\ge1$. The updated $A+2uu^*/(1-2b)$ preserves the diagonal floor and its shifted matrix is exactly the Schur complement. Strictness follows unless $b=u=0$ at every step.

Extract the permanent by averaging $\prod_i\bar\xi_i(Z\xi)_i$. Use $r\le(2e)^{-1/2}e^{r^2}$ and $C=Z^*Z-I/2$. Equality forces $Z^*Z=I/2$ and constant row moduli on the torus. Cross Fourier coefficients then force at most one entry per row. PROVED. This isolates the permutation tori in a fixed-dimensional Laplace integral after CITED moment-size duality. CHECKED. In the local log expansion the permanent's paired transpositions cancel the off-diagonal terms from $\operatorname{Re}\operatorname{Tr}W^2$.

## Limits

Strict positive definiteness is required for elimination. Fixed moment order in the application cannot be allowed to grow without new estimates. I did not verify the cited duality or the full moment asymptotics.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, a related sphere bound is possible for a conditioned SU(2) layer but its determinant test fails at large coupling. See the derivation in the batch coverage. Even perfect control of a layer would need a bulk cancellation argument.
- Gaussian permanent anti-concentration (2026-12-26) — ARGUED, no direct lower tail follows. Test whether a proposed moment comparison stays uniform in block aspect ratio before using it in the dilute regime.
