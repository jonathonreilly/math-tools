---
name: Signed Fourier tests for two distinct norms in a residue class
does: Forces divisibility of short-word translations by balancing a disk minorant against complete conic sums.
use_when: Counting vectors alone is insufficient because one integer may have many representations.
kind: bound
field: Analytic number theory
status: proved
checked: Codex checked the Fourier error scale and the need for distinct norms.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675.pdf pp. 2–3, Theorem 3
found: 2026-12-26
---

## Statement

**PROVED** Let \(E\) be the nonnegative integral sums of two squares. Assume \(a\in E,\ 1\le a\le n\Rightarrow a+t\in E\) for a positive integer \(t\). For fixed real Schwartz \(f\) on \(\mathbb R^2\) with \(f\le0\) outside the unit disk and \(\widehat f(0)>0\), Fourier convention \(e^{-2\pi i v\cdot\xi}\), put \(C=(\widehat f(0)/(2\|\widehat f\|_1))^{2/3}\). For every fixed \(0<\epsilon<1\) and all sufficiently large \(n\), every prime \(p\equiv3\bmod4\) up to \((1-\epsilon)Cn^{2/3}\) divides \(t\).

## Why it works

**CHECKED** If \(p\nmid t\), two distinct represented positive norms up to \(\min(n,p^2)\) congruent to \(-t\bmod p\) would both shift to multiples of \(p^2\), impossible. For \(p\le\sqrt n\) represent the residue by \(u^2+v^2\) with \(0\le v\le u\le(p-1)/2\), then replace \(u>0\) by \(p-u\).

**PROVED** Otherwise sum \(f(v/\sqrt n)\) over that norm class. Poisson summation gives main term \(n(p+1)\widehat f(0)/p^2\) and, apart from rapidly decaying terms, error bounded by \(2\sqrt p\,\delta^2\sum_h|\widehat f(\delta h)|,\ \delta=\sqrt n/p\), by Weil's bound (CITED). For \(p\le n^{3/5}\) the bounded Riemann sum suffices. For larger \(p\) it tends uniformly to the integral. **CHECKED** Dividing the error by the main term gives at most \((1-\epsilon)^{3/2}+o(1)\) there. Negative exterior weights cannot create the resulting positive mass of order at least \(n^{1/3}\). Each single norm contributes \(n^{o(1)}\) by the divisor bound (CITED).

## Limits

A test is \(f(v)=(1-|v|^2)(1+3|v|^2)e^{-3|v|^2}\). The supremum over tests need not be attained. I did not check the explicit optimized constant or reprove Weil's bound.

## Tried on

- Erdős 675(i) (2026-12-26) — PROVED lower bound on translation size, no nonexistence conclusion.
- Yang–Mills (2026-12-26) — ARGUED no use without a comparable nonabelian transform estimate. The argument needs a pointwise sign outside the accepted region.
