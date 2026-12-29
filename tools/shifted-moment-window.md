---
name: Finite moment window for comparing two partition functions
does: Control a log ratio by shifted moments over a finite range with a relative error independent of the partition functions' sizes.
use_when: Both energies have the same hard upper bound and the required error is order one after cancellation of a bulk free energy.
kind: comparison
field: Statistical mechanics
status: conditional
checked: CHECKED by Codex by a Poisson mixture, convexity and the rational windowGate in work/Checks.lean.
source: https://github.com/DelicateNorman/dicke-pair-onset/blob/f1d53528e6ae74069430aa1a82288b7762e493ba/proof.pdf §7, p. 8 for the finite-rate idea only. Derived here in the coverage report.
found: 2026-12-28
---

## Statement

CHECKED by hand, conditional extension. For two probability laws $S,B$ let their respective observables $X$ lie in $[0,2M]$ with $E_S X\ge M>0$. Set $Z_i(\beta)=E_i e^{\beta(X-2M)}$, $m_i(j)=E_i X^j$, $\beta>0$, $L=\beta M\ge64$. If
\[
 125m_S(j)\le126m_B(j)\quad\text{for every integer }L/2\le j\le2L+64\sqrt L,
\]
then $\log(Z_S/Z_B)\le\log(101/100)<1/100$. A weighted sum of these moment inequalities with weights $\beta^j/j!$ suffices. The paper proves a terminating elimination for finite spectra. This window is a separate argument for continuous rates.

## Why it works

Expand $e^{2M\beta}Z_S$. Dividing each nonnegative term by the total gives the law of $J$ obtained by tilting $S$ by $e^{\beta X}$ and then sampling $\operatorname{Poisson}(\beta X)$. Thus $E2^{-J}=E_S e^{\beta X/2}/E_S e^{\beta X}\le e^{-L/2}$ by Cauchy–Schwarz and Jensen. The lower tail costs at most $\exp(-(1-\log2)L/2)<1/2000$. For the upper tail condition on $X$. The mean and variance are at most $2L$ so Chebyshev costs $2/64^2<1/2000$. The retained numerator is at least $999/1000$ of the full one. Its ratio to the full denominator is at most $126/125$. Divide through to get the claim.

## Limits

The relative tail is controlled on the numerator law. An absolute truncation of an exponentially small partition integral would not suffice. The range grows with $L$, the moment comparison is open for Wilson measures, and no uniform bootstrap follows. A single failed coefficient rejects only the termwise version. Lean checks the final rational implication, not the analytic tail argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED take the sixteen independent small boxes and the doubled box, $M=96D^4$ plaquettes each, $X=\sum_p(1+\Re\operatorname{tr} U_p/2)$ on SU(2). Test the last retained moment first and check how Haar contractions distinguish U(1). The application is open. See [the detailed test](../coverage.md#the-shifted-moment-test).
- Finite spin models (2026-12-28) — ARGUED compare different boundary identifications using moments under the product reference law, with deterministic rounding only after the common exponential is removed.
