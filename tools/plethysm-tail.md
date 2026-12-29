---
name: Seven shifted coefficient rows for a plethysm difference
does: Compute a whole two-row family with bounded tail by seven Laurent series independent of the varying degree.
use_when: The first two parts grow while the total size of the remaining parts stays small.
kind: computation-to-proof
field: Symmetric functions
status: proved
checked: Codex checked the two boundary zeros, cycle signs, support and extraction by hand. No program replay.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Foulkes-Conjecture-for-the-Sixth-Symmetric-Power-September-25-2026/main.pdf §6, coefficient extraction through Laurent window
found: 2026-12-28
---

## Statement

**PROVED** in §6 for \(26\le b\le149\), **CHECKED** by algebra for all integers \(b\ge26\) with a correspondingly extended series window. Let \(\eta\) be a decreasing nonnegative four-tuple with \(|\eta|\le27\), and \(\eta_1\le B\le(6b-|\eta|)/2\). Set \(\lambda=(6b-B-|\eta|,B,\eta)\). The Schur coefficient
\([s_\lambda]\bigl(h_b[h_6]-h_6[h_b]\bigr)\)
is
\[
 \sum_{j=0}^6 [q^{B-jb}y^\eta u^j]\ A(q,y)\,(T-S).
\]
Here \(h_i,e_i\) are complete and elementary symmetric functions, brackets inside the character denote plethysm, and \(y\) has four coordinates. Use
\[
 A=(1-q)\prod_l(1-y_l)(1-y_l/q)\prod_{l<h}(1-y_h/y_l),
\quad D=\prod_{i=1}^6(1-q^i),
\]
\[
 T=D^{-1}\sum_{j=0}^6(-u)^j e_j(q,\ldots,q^6)
 \prod_{1\le|\tau|\le6}\prod_{v=0}^{6-|\tau|}(1-y^\tau q^{v-j})^{-1},
\]
where \(\tau\) ranges over nonnegative four-tuples. For \(\pi\in S_6\), let \(c\) range over its cycles and \(i=|c|\) in the factor for \(c\). Set
\[
 S=\frac1{720}\sum_\pi\prod_c
 \frac{\prod_l(1-y_l^i)^{-1}-(uq)^i\prod_l(1-y_l^i q^{-i})^{-1}}{1-q^i}.
\]
Expand in \(y\) first through total degree 27, then at \(q=0\). Cache the seven coefficients of \(u^j\) after alternation and extraction of \(y^\eta\).

## Why it works

**CHECKED.** Substitution \(u=q^b\) restores the degree. For \(T\), choosing \(k\) inner monomials with positive tail leaves the binary rectangle enumerator \(\prod_{i=1}^6(1-q^{b-k+i})/D\). Expanding its numerator charges each choice \(q^{-j}\). Even \(k=b+1\) is handled because the first factor vanishes after summing all seven terms. For \(S\), cycle averaging substitutes \(i\)-th powers into the inner binary sum. At tail size \(t\) that sum is \((1-q^{i(b+1-t)})/(1-q^i)\), also zero for \(t=b+1\). Multiplying the normalized Schur alternant at \((1,q,y)\) extracts the desired weight, since homogeneity fixes the first exponent.

## Limits

The tail alternant has total degree zero but can lower individual coordinates. Coordinatewise premature truncation can change the answer. At total degree \(t\) the numerator after multiplying by \(720D\) is supported in \([-6t,5t+22]\) by counting the \(q\)-shifts per tail unit and the degree-21 elementary factors. Divide by \(D\) upward through \(3b\). The polynomial denominator clearing uses that at most \(\lfloor6/d\rfloor\) cycles have length divisible by \(d\). The printed finite search is not a kernel check here.

## Tried on

- **Foulkes conjecture (2026-12-28), open for wider comparisons.** Replace six by the new outer degree and rederive the tail cutoff. Check the first forbidden binary length before trusting a cache. For \(t>b+1\) the source geometric difference can become spurious.
- **Yang–Mills (2026-12-28), no direct use.** The saving needs a fixed finite collection of slopes and bounded tails. A spin expansion without a uniform tail bound has neither guarantee.
