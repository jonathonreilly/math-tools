---
name: Counting oscillatory zeros by endpoint tests and crossings
does: Convert single-point small-ball bounds for a random slow envelope into a deterministic root count for a fast carrier.
use_when: Root clustering defeats a direct estimate of the measure of the small-value set.
kind: counting
field: Random trigonometric polynomials
status: proved
checked: Codex checked the anti-concentration constant, derivative dominance and cell count by hand and reduced the crossing charge. No replay of the paper's formalization.
source: https://doi.org/10.5281/zenodo.25653640 (pp. 6–10, Lemmas 4.5–4.11)
found: 2026-12-26
---

## Statement

PROVED. For integers \(N\ge2^{60},\ m\ge3,\ 4(m+1)\le N,\ 192(m+1)^5\le N^4\), there is a set \(A\subset\mathbb Z_{\ge0}\) of size \(N\) with at most
\[
 10\left(128N/m+16m+12+4096N\log N/\sqrt m\right)
\]
distinct zeros of \(\sum_{k\in A}\cos(kx)\) on \([0,2\pi)\). CHECKED. The middle \(16m+12\) can be replaced by \(8m+8\). The construction takes \(m\) near \((N\log N)^{2/3}\).

## Why it works

CITED construction of Konyagin and Juškevičius–Sahasrabudhe as credited by the paper. Delete each \(k=0,\ldots,m\) independently with probability \(1/2\), obtaining \(S\). Set \(n=N-1+|S|,\ A=[0,n]\cap\mathbb Z\setminus S,\ \omega=n+1/2\). Multiplication by \(2\sin(x/2)\) gives \(\sin(\omega x)-E(x)\) with
\[
 E(x)=2\sin(x/2)\Big(\sum_{k\in S}\cos(kx)-1/2\Big).
\]

CHECKED. Cover \([0,\pi]\) by cells of length \(1/(8N)\) with left endpoints in that interval. For \(r=4,5\), product-to-sum gives \(|E^{(r)}|\le3(m+1)^{r+1}\le\omega^r/4\). The phase changes by at most \(1/4\). At the left endpoint either the absolute sine is at least \(3/5\) or the absolute cosine is at least \(4/5\). The fourth or fifth derivative thus has strict sign on the cell. Rolle gives at most five roots.

For \(8/m\le x\le\pi-8/m\), write the bracket as \(a+\sum c_k\sigma_k\), with fair signs, \(c_k=\cos(kx)/2\), and \(R=1/(2\sin(x/2))\). Summing the geometric series for \(\cos(2kx)\) gives \(\sum c_k^2\ge(m+1-1/\sin x)/8\ge m/16\). Majorize the indicator of \([-1,1]\) by \(4(1-\cos u)/u^2\), with its continuous value at zero, and integrate the triangular Fourier kernel. Since \(|tc_k/R|\le1\) for \(0\le t\le1\),
\[
 \Pr(|E(x)|\le1)\le4\int_0^1\prod_k|\cos(tc_k/R)|\,dt
 \le4\int_0^\infty e^{-mt^2/(32R^2)}dt
 \le256/(x\sqrt m).
\]
The grid harmonic sum gives some choice with at most \(4096N\log N/\sqrt m\) bad interior left endpoints. The collars contribute at most \(128N/m+4\).

If a remaining cell has a root, the envelope must hit \(1\) or \(-1\) strictly after its left endpoint and no later than its right endpoint. These portions of the cells are disjoint. In \(e^{ix/2}\), clearing negative powers in either level equation gives a nonzero polynomial of degree at most \(4m+2\) since \(E(0)=0\). Thus only \(8m+4\) such cells are needed. Multiply by five and reflect.

## Limits

ARGUED. No independence between the random carrier and the envelope is needed. Every deterministic derivative bound must hold for all carrier choices. Expected counts give existence, not efficient sampling with a prescribed success probability. Counting distinct roots avoids assumptions on multiplicity.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Real zeros of a signed oscillatory sum do not bound the small positive surplus of a transfer trace. A constant positive term can remove all such zeros while leaving the surplus large.
- Littlewood's minimum-zero problem for cosine sums (2026-12-26). PROVED use in the paper. A smaller general upper bound via this argument would need to reduce the harmonic sum or the crossing cost while preserving the cell bound.
