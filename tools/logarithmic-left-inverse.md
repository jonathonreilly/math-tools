---
name: A polynomial left inverse across a logarithmic cut
does: Transfers a one-sided lower singular-value estimate to the other side of a logarithmic threshold without conjugating the spectral variable.
use_when: Finite-dimensional elimination leaves more equations than unknowns and logarithmic coefficients on a slit.
kind: algebraic
field: Scattering theory
status: proved
checked: Codex checked domination of the lowest power, projection error and Neumann correction. The physical threshold reduction was not rebuilt.
source: https://doi.org/10.5281/zenodo.25646277 §6, pp. 9–10, after (6.3)
found: 2026-12-27
---

## Statement

**PROVED** (the source uses \(k=2,N=9\)). Let \(D(t):\mathbb C^n\to\mathcal H\) have on both rays \(t=-r\) and \(t=r+i0\), \(r\downarrow0\), a common expansion
\[
 D(t)=\sum_{j=0}^{N-1}t^jD_j(\ell)+O(r^N(1+|\ell|)^p),\quad \ell=\log(-t)
\]
in operator norm with polynomial coefficients, \(\ell=\log r\) or \(\log r-i\pi\). Assume \(\|D(-r)v\|\ge cr^k\|v\|\) for some integers \(0\le k<N\) and \(c>0\). Then on both rays for small \(r\) a left inverse exists with norm \(O(r^{-k}(1+|\ell|)^q)\) for some fixed \(q\). A common rational approximation in \(t,\ell\) differs from this particular left inverse by \(O(r^{N-2k}(1+|\ell|)^{q'})\) in absolute operator norm.

## Why it works

**CHECKED** Project onto the finite span of the ranges of all coefficient matrices, writing \(P\) for projection in orthonormal coordinates. Let \(A\) be the resulting rectangular polynomial truncation. It still has least singular value at least \(cr^k/2\) on the negative ray. Form
\(B=(A^\sharp A)^{-1}A^\sharp\), where the sharp transposes and conjugates coefficients only. On the negative ray both variables are real and \(\|B\|\le 2r^{-k}/c\). The denominator determinant is a nonzero polynomial. Every nonzero polynomial in these two variables is dominated along either ray by its first power of \(t\) with nonzero polynomial coefficient in \(\ell\). No power of a logarithm compensates an extra power of \(r^{-1}\). Thus the lowest power in each rational entry of \(B\) is at least \(-k\) on both rays.

Now \(BPD=I+O(r^{N-k}(1+|\ell|)^{q''})\). Correct \(BP\) on the left by the inverse of \(BPD\). The first correction costs the stated power \(N-2k\).

## Limits

**CHECKED** The two expansions must use the same polynomial coefficients. Conjugating the variables would destroy that argument. A small absolute inverse error needs \(N>2k\). **CITED** The source uses compactness and smooth pair maps before obtaining this finite system.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. This is a threshold continuation after a finite reduction. Neither a positive threshold nor a finite defect space is supplied by the Wilson action.
