---
name: Balance inverse likelihood factors before Hölder
does: Discount a total information cost by averaging its exponential at each input before taking logs.
use_when: Separate inverse likelihoods cancel different marginals and their fluctuations remain after conditioning.
kind: bound
field: Information theory
status: proved
checked: Codex checked the auxiliary weights, exponents, support losses and the row bound by hand.
source: https://arxiv.org/pdf/2612.41194v1, Appendix A, pp. 49–53, Theorem 3 and Lemmas 24–25
found: 2026-12-26
---

## Statement

PROVED. For finite \(C,D,X=(X_1,\ldots,X_m)\), \(m\ge2\), use natural logs and probabilities on the observed support. Write \(S=(C,D)\), \(q=P_S\), \(\theta=m/(m+1)\), and
\[
\Lambda_0=P(X)/\prod_iP(X_i),\quad
\Lambda_i=P(C,D|X_i)/(P(C|X_i)P(D|X_i)),\quad
\ell=\sum_{j=0}^m\log\Lambda_j .
\]
For nonnegative \(u(C),v(D)\),
\[
\mathbb E[e^{-\ell/(m+1)}(uv)^\theta]\le(\mathbb Eu\,\mathbb Ev)^\theta .
\]
Set \(\kappa=-(m+1)\log\mathbb E[e^{-\ell/(m+1)}|S]\) and \(g(r)=mI_r(C;D)-H_r(S)\). Every finite probability mixture \(q=\sum_t\lambda_t r_t\) satisfies \(g(q)-\sum_t\lambda_t g(r_t)\le\mathbb E\kappa\le\mathbb E\ell\). The second inequality is strict if \(\ell\) varies in any positive row.

## Why it works

Take positive weights first. Put \(a_i=\sqrt{\mathbb E[u|X_i]\mathbb E[v|X_i]}\). Apply Hölder to the geometric mean of \(Z_i=uv/(\Lambda_i a_i)\) and \(Z_0=\prod a_i/\Lambda_0\). CHECKED cancellation on the supported pairs gives \(\mathbb E Z_i\le\mathbb E a_i\), and cancellation on supported outputs gives \(\mathbb E Z_0\le\prod\mathbb E a_i\). Each mean occurs twice so Cauchy–Schwarz gives exactly \(\theta\). Pass to zero weights by continuity.

For each row \(r\) take \(u=r_C/q_C,\ v=r_D/q_D\). The measure \(b=q(uv)^\theta e^{-\kappa/(m+1)}\) has mass at most one. Expand \(\sum r\log(r/b)\ge0\) to get \(m[D(r_C\Vert q_C)+D(r_D\Vert q_D)]-(m+1)D(r\Vert q)\le E_r\kappa\). Average, then apply conditional Jensen.

## Limits

A missing tuple can only decrease the positive sums. The improvement can vanish identically for constant likelihoods on cosets. No continuous-density or cutoff-uniform version checked.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, untested. Compare a finite partition of the two separating slabs with a flux label and keep the conditional exponential remainder. If the log ratios are constant within flux sectors the gain vanishes. The displayed inequality alone has no group discrimination.
- Four-variable entropy region (2026-12-26) — ARGUED, open. Check whether the retained remainder can minorize further linear entropy terms.
