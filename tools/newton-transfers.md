---
name: Repair negative exponential Newton coefficients with neighboring terms
does: Certifies positivity of a signed exponential sum even when individual Newton coefficients have the wrong sign.
use_when: Rates lie in arithmetic stretches, possibly after an irregular prefix, and two nearby positive terms can absorb each negative one.
kind: computation-to-proof
field: Matrix inequalities
status: proved
checked: CHECKED by Codex for the factorial constant, common-prefix Cauchy–Schwarz and exact charge inequality. Large certificate streams not checked.
source: https://doi.org/10.5281/zenodo.25652680 §§6.1–6.3 pp. 10–11 equations (6.2)–(6.9), Lemma 6.1
found: 2026-12-26
---

## Statement

PROVED. Let \(S(t,u)=\sum_z c_z e^{a_zt+b_zu}\) be a finite real sum on \(t,u\ge0\). Choose ordered lists \(x,y\) containing all respective rates. Define \(J_r f(t)=\int_0^t e^{r(t-v)}f(v)\,dv\), \(\phi_i(x;t)=J_{x_0}\cdots J_{x_{i-1}}e^{x_i t}\). Then
\[
 S=\sum_{i,j}P_{ij}\phi_i(x;t)\phi_j(y;u),\qquad
 P_{ij}=\sum_z c_z\prod_{p<i}(a_z-x_p)\prod_{q<j}(b_z-y_q).
\]
All basis functions are nonnegative. For three basis products \(L,Z,R\) with \(Z^2\le KLR\), the combination \(aL+bR-cZ\) is nonnegative when \(a,b,c\ge0,\ Kc^2\le4ab\). Subtract any collection of such combinations from the coefficient table. If the residual coefficients are nonnegative, \(S\ge0\). The same test applies with extra nonnegative monomial factors whose left and right exponent vectors sum to twice the middle one.

## Why it works

CHECKED. Iterate \(e^{at}=e^{rt}+(a-r)J_re^{at}\). The remainder terminates on hitting \(a\). For initial rates \(r+id\), \(d>0\),
\[
\phi_i=e^{rt}[(e^{dt}-1)/d]^i/i!,\qquad
\phi_{k+1}^2=\frac{k+2}{k+1}\phi_k\phi_{k+2}.
\]
Thus one neighboring triple costs at most \(K=2\). A common prefix of any real rates preserves this bound because \((J_rg)^2\le K(J_rf)(J_rh)\) whenever \(g^2\le Kfh\) for nonnegative functions. For two varying axes multiply the constants. Finally \(aL+bR\ge2\sqrt{abLR}\). Every transfer must deduct the full amounts from both positive coefficients, including repeated use of a cell.

## Limits

A diagonal step does not automatically cost only 2. Verify the product of constants. Failure of a particular list order is inconclusive. Vanishing to order \(h\) on an axis, identically in the other parameter, zeroes the first \(h\) corresponding Newton rows by triangularity. This can be critical before estimating coefficients.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open. For a common finite transfer spectrum first expand a **signed** difference of traces, combine equal rates, and test neighboring deficits against the exact factorial constants. If the useful terms come from incompatible spectra or the pivot costs grow with cutoff, stop. No transfer-spectrum spacing is assumed for Wilson theory.
- Higher refined BMV inequalities (2026-12-26), ARGUED, untested. Inspect the first negative pivot after factoring axis zeros. Two neighbors with insufficient product rule out that individual transfer.
