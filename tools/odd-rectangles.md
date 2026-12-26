---
name: Excluding rank-one Fourier support by damping rectangles
does: Force a Fourier mode of binary rank at least two from compatible large first moments along rows and columns.
use_when: A sign-matrix observable must contain two independent bilinear factors but its expansion may have cancellations.
kind: rigidity
field: Boolean Fourier analysis
status: proved
checked: Codex checked the parity reduction, tail estimate and mixed derivative contradiction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-cotype-cotype-conjecture-under-the-approximation-property-September-23-2026/paper.pdf §3, §4.1 steps 4–5
found: 2026-12-22
---

## Statement

**PROVED.** Let \(4\le d=\lceil2\log_2m\rceil<m\), \(a,b>0\) and \(\min(A,B)\ge80d(d+1)^2\) where \(A=ma,\ B=mb\). Suppose real functions \(f,g\) on sign \(m\)-vectors and \(\Psi\) on sign \(m\times m\) matrices are odd under total negation and bounded in absolute value by 4. Use uniform product measure. Require
\[
 \mathbb E_s s_i f(s)=a,\quad \mathbb E_s s_j g(s)=b,\quad
 \mathbb E_\sigma\sigma_i\Psi(\sigma S)=a g(S_{i,:}),\quad
 \mathbb E_\tau\tau_j\Psi(S\tau)=b f(S_{:,j})
\]
for every \(i,j,S\), where signs on the left scale rows and on the right scale columns. Then for some binary matrix \(P\) of rank at least two over \(\mathbb F_2\),
\[
 \left|\mathbb E_S\Psi(S)\prod_{ij} S_{ij}^{P_{ij}}\right|\ge c_*(m,a,b)>0 .
\]

## Why it works

**CHECKED** by hand. If all modes have rank at most one, oddness forces rectangles with odd side sizes \(k,l\). Let \(C_{kl}\) sum those coefficients. Evaluate at \(S_{ij}=D_iE_jR_{ij}\) with all signs independent of respective means \(s,u,1/2\). The expectation \(H=\sum C_{kl}s^ku^l2^{-kl}\) has sup norm at most 4 on the square. Delete terms with both degrees \(>d\). Parseval bounds \(|C_{kl}|\le4m^{(k+l)/2}\), so their total damped weight is at most \(4\sum_{k,l>d}2^{-k-l}\le4\). The retained \(H_0\) has mixed derivative \(AB/2\) at zero by the singleton projections. The two axial first derivatives \(\partial_s H_0(0,u),\partial_u H_0(s,0)\) have sup bounds \(4A,4B\) by evaluating \(g,f\) on biased signs.

Project \(H_0\) onto Chebyshev modes of \(s\)-degree at most \(d\). This part has sup norm at most \(16(d+1)\), the remainder at most \(24(d+1)\) and **the remainder has \(u\)-degree at most \(d\)**. Let \(D=d(d+1)\). Chebyshev coefficients give \(|P'(0)|\le D\sup |P|\) for degree at most \(d\). Bound each part first in its short variable, subtract from the appropriate axial derivative, then differentiate in the other part's short variable. This gives
\[
 AB/2\le4D(A+B+10d(d+1)^2),
\]
impossible since \(AB/(A+B)\ge\min(A,B)/2\). Compactness of the bounded admissible triples supplies \(c_*\).

## Limits

The bound is for fixed \(m,a,b\), with no useful size of \(c_*\) supplied. Having large individual entries in a moment matrix does not give the two projection identities. I did not optimize the Chebyshev estimates.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), untested as a diagnostic.** For an array of independent central sign insertions first check whether gauge changes remove an entire row sign. If so its first projection vanishes. A rank-two sign mode alone would also be compatible with abelian signs and supplies no mass estimate.
- **ARGUED — Fourier sparsity versus communication complexity (2026-12-22), untested.** Check for the two projection identities before using this to rule out rectangle-only spectra. Binary rank here differs from real communication matrix rank.
