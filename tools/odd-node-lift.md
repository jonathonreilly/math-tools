---
name: Interpolating odd spectral nodes before prime-power truncation
does: Compute odd bilinear moments to any prescribed precision using an integral polynomial table and a short Bernoulli expansion.
use_when: Squared spectral nodes coincide modulo the prime so numerical divided differences would lose digits.
kind: algebraic
field: Arithmetic special functions
status: proved
checked: Codex derived the interpolation directly in x and checked the half-integer truncation including three
source: https://hexagonmath.org/pdf/2612.08013v1 §13.4, Theorem 13.10, pp. 86–88
found: 2026-12-26
---

## Statement

PROVED. For odd prime \(p,\ x,y\in\mathbb Z_p,\ m\ge0,\ e\ge1\) integral in degree and precision, set
\[
 \pi_j(Y)=\prod_{a=1}^j(Y-(2a-1)^2),\quad
 V(Y,x)=\sum_{j=0}^{p-1}\frac{\pi_j(Y)\pi_j(2x-1)}{16^j(j!)^4},\qquad
 c_d=[Y^d]V(Y,x)V(Y,y).
\]
Define \(v_n(x)=\sum_{j=0}^n\binom nj\binom{n+j}j
 \prod_{a=1}^j((x-1)/2-(a-1)a)/(j!)^2\). With \(s=m+d\) the sum
\(\sum_{n=0}^{p-1}(2n+1)^{2m+1}v_n(x)v_n(y)\)
is congruent modulo \(p^e\) to
\[
 \sum_{d=0}^{2p-2}c_d
 \sum_{\substack{1\le j\le s+1\\ 2j-1-v_p(2j)<e}}
 \frac{2^{2s+1}p^{2j}}{2j}\binom{2s+1}{2j-1}
 B_{2s+2-2j}(1/2).
\]
Here \(B_k(t)\) has exponential generating function \(u e^{tu}/(e^u-1)\).

## Why it works

CHECKED. At \(\lambda_n=(2n+1)^2\), \(\pi_j(\lambda_n)=4^j(j!)^2\binom nj\binom{n+j}j\), including zero for \(j>n\). Each factor of \(\pi_j(2x-1)\) is four times the corresponding Newton factor in \(v_n\). Thus \(V(\lambda_n,x)=v_n(x)\) without extracting square roots. Expand the product and use the Bernoulli difference between \(p+1/2\) and \(1/2\) at degree \(2s+2\). Symmetry makes all odd midpoint Bernoulli values vanish. Removing the denominator \(2s+2\) via the binomial coefficient leaves only \(2j\).

PROVED denominator bound. The multiplication formula gives \(pB_n=\sum_{b=0}^{p-1}p^nB_n(b/p)\). Isolate \(p(1-p^n)B_n\) for \(n>0\) and induct to get \(pB_n\) integral. Use \(B_n(1/2)=(2^{1-n}-1)B_n\). The displayed valuation test now discards whole terms safely.

## Limits

At precision \(p^5\), retain \(j=1,2\) and also \(j=3\) when \(p=3\), subject to \(j\le s+1\). CHECKED. For \(p=3,\ s=8,\ x=y=1,\ m=8\), only \(c_0=1\) survives. The \(j=3\) term has valuation exactly four. Indeed \(\binom{17}{5}=6188\) is a unit and \(B_{12}(1/2)=(2^{-11}-1)(-691/2730)\) costs a digit on top of the denominator six. Thus dropping this term gives the wrong residue. A short sum still requires high-index Bernoulli data. The paper's exact period analysis was not audited.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. This controls divisibility on a finite table, with no positive trace comparison.
