---
name: Eliminating the unknown prefactor in a cusp expansion
does: Exclude all exponential shifts of a series from a class of finite-spread cusp expansions with one resultant.
use_when: The leading exponential and weight are compatible with modularity but higher logarithmic coefficients are accessible.
kind: rigidity
field: Modular forms and knot invariants
status: proved
checked: CHECKED by the reader, the elimination independently by a derivative recurrence and the first obstruction.
source: https://arxiv.org/pdf/2612.40125 §6.4, Theorems 6.8–6.9, p. 75, using §6.1, pp. 70–73
found: 2026-12-26
---

## Statement

**PROVED** (criterion extracted from the proof). Suppose $p$ is a nonnegative integer and as $h\downarrow0$ a positive function satisfies
\[
\log F(h)=V/h+\kappa\log h+a+\sum_{j=1}^{p+2}d_jh^j+o(h^{p+2}).
\]
Suppose for some complex $c$, real $\lambda$, $\delta>0$ and finite $K$,
\[
e^{-ch}F(h)=e^{-\lambda/h}\left(\sum_i b_i h^{\mu_i}+O(h^{-K}e^{-\delta/h})\right)
\]
with a finite nonzero combined sum of real powers spanning at most $p$. Put $e_0=1$ and $n e_n=t e_{n-1}+\sum_{j=2}^n j d_j e_{n-j}$ through degree $p+2$. Then $\operatorname{Res}_t(e_{p+1},e_{p+2})=0$.

## Why it works

**CHECKED** Match rates and lowest powers, giving $\lambda=-V$ and lowest exponent $\kappa$. After removing $e^a h^\kappa$, any fractional exponent up to $p$ would be the first unmatched term against the integer expansion. Logarithmic differentiation of the formal exponential with $t=d_1-c$ gives the recurrence. Both missing orders must vanish for the same $t$. For $p=0$ this says $t=0,d_2=0$. For $p=1$, $t^2=-2d_2$ and $3d_3=-2d_2t$, hence $9d_3^2+8d_2^3=0$.

**PROVED** The paper groups transformed cusp series by real exponential rate before applying this test, allowing cancellations among equal rates. It obtains the logarithmic coefficients by localizing a positive lattice sum at a nondegenerate saddle, expanding against a Gaussian, and taking a formal logarithm.

## Limits

A zero resultant is inconclusive. Period integrals or infinitely many algebraic powers can evade the test. I did not replay the interval resultants for the knot examples.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use. Neither finite spread nor a cusp transformation is established for the Wilson partition function. **CHECKED** The related theta and eta inversion laws give an [exact scale-invariant counterexample](../work/2026-12-25/b22/wilson.md) to a proposed inference from rectangular transfer alone.
- **ARGUED** Classification of modular Nahm sums (2026-12-26) — compute $d_2$ before attempting to recognize the leading dilogarithm. A degenerate or multiple saddle requires a fresh expansion.
