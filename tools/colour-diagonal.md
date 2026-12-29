---
name: Recovering a reciprocal symbol from the highest colour degrees
does: Extract a diagonal of formal coefficients by finite differences and reconstruct an auxiliary Laurent polynomial under a support bound.
use_when: Order n in a formal expansion has polynomial dependence of degree at most n on an integer label.
kind: algebraic
field: Coloured Jones polynomials
status: proved
checked: CHECKED by Codex. Derived an explicit finite-colour recovery formula and verified the injectivity and support requirements.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-unknot-conjecture.html — §3, HX 2.2, §5, HX 2.6 and §7, HX 3.3 for the distinct conditional implication
found: 2026-12-28
---

## Statement

PROVED (HX 2.2) with CITED single-braid computation. For a knot $K\subset S^3$, take the normalized coloured Jones polynomials $J_N$, unknot value one, positive integer dimension $N$, with $q=e^h$ (so $q^{1/4}=e^{h/4}$). Then
$$a_n(N)=[h^n]J_N(e^h)=\sum_{j=0}^n b_{nj}N^j,\qquad
\left(\sum_{n\ge0} b_{nn}x^n\right)\Delta_K(e^x)=1,$$
where $\Delta$ is symmetric with $\Delta(1)=1$.

CHECKED finite version. For any such triangular rational array with a reciprocal Laurent polynomial supported on known distinct integers $k_1,\dots,k_s$, orders $0,\dots,s-1$ at labels $1,\dots,s$ determine the entire polynomial. Compute
$$b_{nn}=\frac1{n!}\sum_{j=0}^n(-1)^{n-j}\binom nj a_n(1+j).$$
Invert the diagonal series modulo $x^s$ to obtain coefficients $d_m$. Solve $\sum_i u_i k_i^m=m!d_m$ for $0\le m<s$. Return $\sum_i u_it^{k_i}$.

## Why it works

CITED. The braid R-matrix expansion bounds colour degree. Summing the extremal part by MacMahon's master theorem yields an inverse Burau determinant, and Markov invariance transports it between words. CHECKED. Successive differences kill lower powers and send $N^n$ to $n!$. The derivative equations follow from $t^{k_i}=e^{k_i x}$ and the matrix determinant is the nonzero Vandermonde product. Without a support bound, equality of all orders still forces equality by applying this to the finite union of the two supports.

## Limits

I did not reconstruct the R-matrix argument. Finite jets cannot recover unrestricted degree. Adding $t^{-m}(t-1)^{2m}$ preserves symmetry and every jet below $2m$. Formal diagonal summation supplies no analytic remainder.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, untested. Apply the degree test to a proposed large-representation expansion of Wilson observables. Reject this grading if even the first coefficient grows quadratically in dimension (as a quadratic Casimir does). A new grading still needs uniform control of lower degrees and multiplicities.
- Coloured Jones unknot detection (2026-12-28) · PROVED necessary consequence. Matching the unknot forces $\Delta=1$. The separate surgery argument assumes both a nontrivial SU(2) representation after surgery and sharp normalized growth that precludes decay. An upper growth bound alone is compatible with the sphere values tending to zero.
