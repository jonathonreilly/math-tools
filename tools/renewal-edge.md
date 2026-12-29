---
name: A bounded-variation detector for a spectral endpoint
does: Turns finite moments into absolutely summable increments detecting an integrable resolvent versus a top atom.
use_when: A parameter separates two spectral regimes and only logarithmic endpoint losses are integrable.
kind: decay-and-gaps
field: Percolation and spectral theory
status: proved
checked: CHECKED by Codex from the kernel variation and an independent two-atom example. Percolation inputs and Lean files not replayed.
source: https://doi.org/10.5281/zenodo.25653159 Theorem 1 and §§2–4 pp. 1–5
found: 2026-12-26
---

## Statement

PROVED. Let \(k_j=\int_{[0,1]}x^j\,d\mu\) for a probability measure, \(K(z)=\sum_{j\ge0}k_jz^j\), \(a=\mu\{1\}\), \(R(z)=\sum_{j\ge1}(k_{j-1}-k_j)z^j\). Compute
\[
d_n=-n[z^n]\log(1-R(z)),\quad n\ge1.
\]
Then \(0\le d_n\le1\). If \(K(1)<\infty\), \(d_n\to1\) with variation from \(n=1\) at most \(2\log K(1)\). If \(a>0\), \(d_n\to0\) with variation at most \(-2\log a\). In a measurable family on \(0<p<1\) with the first regime below \(c\), second above, and the corresponding log bounds integrable there, \(A_n=\int_0^1 d_n(p)\,dp\), \(A_0=0\), give \(c=\sum_{n\ge1}(A_n-A_{n-1})\) absolutely. Rational polynomial moments give rational terms.

## Why it works

CITED in §2. The Hausdorff moment representation gives \(\log K(z)=\int_0^1 z\xi(x)/(1-xz)\,dx\), \(0\le\xi\le1\). Since \(1-R=(1-z)K\), integrate \(nx^{n-1}\) against \(\xi\) for \(1-d_n\), against \(1-\xi\) for \(d_n\).

CHECKED. Successive ratios \((1+1/n)x\) decrease, and \(nx^{n-1}\le\sum_{j<n}x^j\). Variation costs at most \(2/(1-x)\). The corresponding weighted integrals are \(\log K(1)\) and \(-\log a\) by monotone convergence and \((1-z)K(z)\to a\). Integrate the variation bound before telescoping. For \(\mu=a\delta_1+(1-a)\delta_b\), \(0\le b<1\), direct expansion gives \(d_n=(1-a+ab)^n-b^n\).

PROVED application. With probability one half stay, otherwise propose a uniform lattice neighbor and move only across an open edge. Average horizontal squared displacement \(M_j\) over the walk and independent site occupation of density \(p\), including closed starts. Reversal makes lagged increments a negative current correlation, giving \(k_{j-1}-k_j=4(2M_j-M_{j-1}-M_{j+1})/p^2\). Below threshold a cluster centroid is an exact gradient corrector. Above it, thinning a small cut would make a dual crossing too likely, forcing many disjoint paths and a positive harmonic component.

## Limits

No rate follows near the transition. Neither regime need hold at a continuous spectral edge. Group by order before taking absolute values. A top atom does not imply a gap above the vacuum.

## Tried on

- Yang–Mills (2026-12-26), CHECKED algebra, open estimate. Use the trace-weighted spectrum of a normalized transfer power. The exact cost \(-\log a=\sum_{n\ge1}d_n/n\) is positive term by term. See the rectangular transfer test in coverage. A two-level model with many weak modes tests any uniform tail bound immediately.
