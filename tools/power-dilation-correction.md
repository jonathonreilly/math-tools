---
name: Cancelling a marginal prime-square term with a dilated reading
does: Use one extra quadratic-extension count to remove a logarithmic bias without a second-moment theorem.
use_when: Weighting a local log by scale gives the wrong weight to its second power while higher powers are summable.
kind: comparison
field: Analytic number theory
status: proved
checked: Codex checked the signs, residual strip, random cutoff and constant-term separation. The arithmetic input and the cited disk criterion are not fully verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L9617-L9743 (Artin twists, §18, two count products, and §19 lines 10292–10364)
found: 2026-12-27
---

## Statement

**PROVED**, analytic core. Take \(q_v\ge2\), \(\sum q_v^{-1-\delta}<\infty\) for each \(\delta>0\), and at most \(d\) local roots of absolute value \(\le\sqrt{q_v}\) per place. Put \(a_{v,j}=\sum_i\lambda_{vi}^j\), \(\ell_v(k)=-\sum_{j\ge1}a_{v,kj}/(j q_v^{kj})\), and
\(\mathcal L(z)=\sum_{v,j\ge1}a_{v,j}q_v^{-j(1+z)}/j\) where absolutely convergent. Then
\[
 \mathcal L(z)+\sum_v\left[\ell_v(1)q_v^{-z}
 +\tfrac12\ell_v(2)(q_v^{-2z}-q_v^{-z})\right]
\]
extends holomorphically to \(\Re z>-1/6\) and vanishes at zero. This asserts continuation of the **sum**. In the paper \(\mathcal L=\log L(A/K,1+z)\) and \(\ell_v(k)\) is the log of the identity-component point count over the degree \(k\) residue extension divided by \(q_v^{k\dim A}\).

## Why it works

**CHECKED.** First powers match already. At \(j=2\) the mismatch is \(a_{v,2}(q_v^{-2z}-q_v^{-z})/(2q_v^2)\), canceled by \(\ell_v(2)=-a_{v,2}/q_v^2+O_d(q_v^{-2})\). The worst remaining full Euler terms cost \(q_v^{-3(1/2+\Re z)}\) for negative real part. All differences vanish term by term at zero in this convergent remainder.

**PROVED** take \(W(u)=1_{au\le8n} e^{-au}\sum_{j=0}^n(au)^j/j!\) for \(u\ge0,\ a\ge1\). For a fixed abelian variety over a number field the sum of the two readings with \(q_v^{-kz}\) replaced by \(W(k\log q_v)\) equals \(r(H_n-\log a)-\log L^*+O(e^{-\delta n})\), with \(H_n=\sum_{j=1}^n1/j\), \(r\) its rational rank over that field, \(L^*\) the positive central coefficient, \(\delta>0\) depending on the problem and \(a\). Equivalently average log products at a gamma-distributed log cutoff of shape \(n+1\), rate \(a\), capped at \(8n/a\). Subtract half the second log on \(\sqrt X<q_v\le X\).

## Limits

**CITED** elliptic BSD §23 supplies the disk criterion and general BSD the central unit. Omitting the correction adds \(\frac12\log 2\) times the trace of the Rosati involution, using general BSD's prime-square input. Smoothing does not settle every sharp cutoff. §19 reduces that question to \(x^{-1}\sum_{q_v\le x}a_{v,1}\to0\).

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** For a convergent winding expansion test whether changing only the temporal period isolates double windings with exactly half weight on a log range. First compare the coefficients of a primitive winding and of two interacting windings. A doubled spatial cross-section changes the spectrum, so the correction cannot be applied directly to two cubes.
- **ARGUED · Sharp BSD point-count asymptotic, open in the paper.** This removes the square bias and locates the remaining first-power obstruction.
