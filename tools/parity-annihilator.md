---
name: Parity cancellation by paired Laurent series
does: Make the even and odd coefficient convolutions identical using a terminating Gaussian-binomial identity.
use_when: A common subspace shifts a nullity moment and the two parity classes use translated copies of one recurrence.
kind: algebraic
field: Asymptotic enumeration
status: proved
checked: CHECKED by Codex by hand for the paired product and two-step recurrence.
source: https://doi.org/10.5281/zenodo.25657015 §5, pp. 9–10, Lemma 5.2, Thm 5.3 and (15)
found: 2026-12-26
---

## Statement

PROVED algebraic core. Let m be a positive odd integer, \(q=1/2,\ \lambda\ne0,\ z=\lambda^2 q^{m-1}Y^{-2}\). For Laurent series absolutely convergent on a common symmetric annulus let \(T_j(Y)=(1+\lambda q^j/Y)T_{j+1}(Y)\) for \(0\le j<m\). Let \(E_j,O_j\) be their even and odd parts. With \(f_j(z)=\prod_{i=0}^{j-1}(z-2^i)\) and Gaussian binomials counting j-planes in binary m-space,
\[
 \sum_{j=0}^m {m\brack j}_2 f_j(z) E_j^2
 =\sum_{j=0}^m {m\brack j}_2 f_j(z) O_j^2 .
\]

## Why it works

CHECKED. \(E_j^2-O_j^2=T_j(Y)T_j(-Y)\). Factor out the last product and reverse the remaining factors to obtain \(g_{m-j}(2^{1-m}z)\), \(g_b(a)=\prod_{i<b,\ i\ge0}(1-a4^i)\). Call the weighted sum of these g terms \(H_m\). The Gaussian recursion \({m\brack j}_2=2^j{m-1\brack j}_2+{m-1\brack j-1}_2\) leaves multiplier \(z(1-2^{m-1-j})\). Absorb it into the binomial and remove the first g factor. Thus \(H_m=z(1-2^{m-1})(1-2^{1-m}z)H_{m-2}\), \(H_0=1,H_1=0\). No division by a vanishing factor.

PROVED use. For nullity D of a uniform binary \(\ell\times m\) matrix, \(\mathbb E z^D=\sum_j{m\brack j}_2 2^{-j\ell} f_j(z)\) by counting subspaces in its kernel. This produces the weights that allow the paired identity in the limiting moments.

## Limits

An even m has a residual product. This requires an exact factor recurrence. Passing from limit moments to laws also needs a summability bound, which I did not audit. The finite sum is a version of Andrews’ summation. Its application to parity projections is the useful part.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Even and odd center charges alone do not give the Gaussian weights or recurrence required here.
